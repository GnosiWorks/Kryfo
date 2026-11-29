// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get atmosphereNone => '없음';

  @override
  String get atmosphereEmber => '불씨';

  @override
  String get atmosphereDusk => '황혼';

  @override
  String get atmosphereMoss => '이끼';

  @override
  String get atmosphereRose => '장미';

  @override
  String get atmosphereDots => '점';

  @override
  String get atmosphereGrid => '격자';

  @override
  String get atmosphereWaves => '물결';

  @override
  String get atmosphereDoodle => '낙서';

  @override
  String get atmosphereRain => '비';

  @override
  String get atmosphereLateNight => '깊은 밤';

  @override
  String get atmosphereWarmAfternoon => '따뜻한 오후';

  @override
  String get atmosphereSnow => '눈';

  @override
  String get atmosphereDesert => '사막';

  @override
  String get atmospherePaper => '종이';

  @override
  String get accentYellow => '노랑';

  @override
  String get accentGrey => '회색';

  @override
  String get accentPurple => '보라';

  @override
  String get accentLime => '라임';

  @override
  String get accentVelvet => '벨벳';

  @override
  String get accentBlue => '파랑';

  @override
  String get appearancePreview => '이 색으로 본 내 채팅 미리보기';

  @override
  String get appearanceSampleIn => '오늘 밤 약속 그대로지?';

  @override
  String get appearanceSampleOut => '응. 8시, 늘 가던 데서.';

  @override
  String get appearanceSampleButton => '답장';

  @override
  String get appearanceAccentHint => '버튼, 내가 보낸 메시지, 링크에 이 색이 쓰여요. 앱 아이콘은 노란색 그대로예요.';

  @override
  String get appearanceChatWallpaper => '채팅 배경';

  @override
  String get appearanceEveryChat => '모든 채팅';

  @override
  String get appearanceWallpaperHint => '채팅 메뉴에서 따로 정한 배경이 먼저 적용돼요. 사진은 이 휴대폰에만 있고, 채팅과 함께 암호화돼요.';

  @override
  String get appearanceWallpaperHintDesk => '채팅 메뉴에서 따로 정한 배경이 먼저 적용돼요. 사진은 이 컴퓨터에만 있고, 채팅과 함께 암호화돼요.';

  @override
  String get backupThatPassphraseDoesNot => '이 암호 문구로는 이 파일을 열 수 없어요';

  @override
  String get backupThatFileIsNot => '이 파일은 Kryfo 백업이 아니에요';

  @override
  String get backupThisBackupIsFrom => '더 새로운 Kryfo에서 만든 백업이에요. 앱을 업데이트한 뒤 다시 시도하세요';

  @override
  String get backupThisFileIsDamaged => '파일이 손상되어 읽을 수 없어요';

  @override
  String get backupTheRestoreStoppedPartway => '복원이 도중에 멈췄어요';

  @override
  String get backupCouldNotMakeThe => '키를 만들 수 없어요';

  @override
  String get contactCardMessageMeOn => '메시지는 여기로';

  @override
  String get contactCardScanToAdd => 'Kryfo로 스캔하면 나를 추가할 수 있어요.\n이 카드는 그 밖에 나에 대해 아무것도 몰라요.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Kryfo에서 메시지 보내 줘 · $haloId';
  }

  @override
  String get contactStatusBlocked => '차단됨';

  @override
  String get contactStatusKeysVerifiedInPerson => '직접 만나 키 확인함';

  @override
  String get contactStatusWaitingInRequests => '요청에서 대기 중';

  @override
  String get deliveryModeAlwaysOn => '항상 켜짐';

  @override
  String get deliveryModeCheckIns => '정기 확인';

  @override
  String get deliveryModeThroughAHelperApp => '도우미 앱 사용';

  @override
  String get deliveryModeNotYet => '아직 없음';

  @override
  String get deliveryModeJustNow => '방금';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString분 전',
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
      other: '$countString시간 전',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => '어제';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 전',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => '연결됨';

  @override
  String get deliveryModeConnecting => '연결 중';

  @override
  String get deliveryModeNotConnected => '연결 안 됨';

  @override
  String get deliveryModeCheckingNow => '확인 중';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return '마지막 확인 $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => '아직 확인 안 함';

  @override
  String deliveryModeConnectedNow(Object last) {
    return '지금 연결됨 · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return '연결 중 · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => '아직 확인 안 함';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return '마지막 확인 $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => '도우미 앱';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return '깨우는 앱: $who · 아직 깨운 적 없음';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return '깨우는 앱: $who · 마지막으로 깨움 $agoLine';
  }

  @override
  String get introBudgetTomorrow => '내일';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 후',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => '1시간 후';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString시간 후',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => '몇 분 후';

  @override
  String get lockStateUnlockKryfo => 'Kryfo 잠금 해제';

  @override
  String get appInvalidUri => '잘못된 uri';

  @override
  String appBundleError(Object e) {
    return '번들 오류: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return '이미 저장됨: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line 긴 구간';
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
      other: '$pString페이지',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '이벤트 $eString개',
    );
    return '$line ($heldString/$subsString, 연결 $c초, $_temp0, $_temp1)';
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
      other: '$pString페이지',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '이벤트 $eString개',
    );
    return '$line (연결 $c초, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs초 후 끊김';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs초';
  }

  @override
  String get appTorWouldNotWake => 'Tor가 깨어나지 않음';

  @override
  String get appCheckStarted => '시작됨';

  @override
  String get appTorNotReadyIn => 'Tor가 75초 안에 준비되지 않음';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, 응답한 릴레이 없음';

  @override
  String get appNoRelayReached => '연결된 릴레이 없음';

  @override
  String get appOkCapped => 'OK, 시간 제한';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString초, 푸시로 깨움',
        'other': '$how, $secsString초, 백그라운드 작업',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => '첨부 파일 하나를 이 휴대폰에 저장할 수 없었어요';

  @override
  String get appAnAttachmentCouldNotDesk => '첨부 파일 하나를 이 컴퓨터에 저장할 수 없었어요';

  @override
  String get appGroup2 => '그룹';

  @override
  String get appVoiceMessage => '음성 메시지';

  @override
  String get appPhoto => '사진';

  @override
  String get appNewRequest => '새 요청';

  @override
  String get appSomeoneYouHaveNot => '추가하지 않은 사람이 메시지를 보냈어요';

  @override
  String appRequestFrom(String name) {
    return '$name에게서 메시지가 왔어요';
  }

  @override
  String get appSettingUpYourKeys => '키 설정 중';

  @override
  String get appOpeningYourChats => '채팅 여는 중';

  @override
  String get appStartingTor => 'Tor 시작 중';

  @override
  String get appTimedMessagesAreNot => '시한 메시지가 지워지지 않고 있어요. Kryfo를 다시 시작하세요';

  @override
  String get appVoiceMessage2 => '음성 메시지';

  @override
  String appYou(Object body) {
    return '나: $body';
  }

  @override
  String get appThisRoomHasAlready => '이미 만료된 방이에요';

  @override
  String get appYouAreAlreadyIn => '이미 이 방에 있어요';

  @override
  String get appCouldNotMakeA => '방 키를 만들 수 없어요';

  @override
  String appJoined(Object linkName) {
    return '참여함: $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => '참여 대기 중';

  @override
  String get roomJoinNotAnswering => '응답 없음';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$room에서 들여보내 주기를 기다리는 중…';
  }

  @override
  String get roomJoinWaitingLine => '들어가면 여기에 글을 쓸 수 있어요.';

  @override
  String get roomJoinNoAnswer => '이 방이 응답하지 않아요.';

  @override
  String get roomJoinMayHaveEnded => '끝났을 수도 있어요.';

  @override
  String get roomJoinFullShort => '방 꽉 참';

  @override
  String get roomJoinFull => '방이 꽉 찼어요.';

  @override
  String get roomJoinFullLine => '지금은 빈자리가 없어요. 나중에 다시 시도하거나 링크를 공유한 사람에게 물어보세요.';

  @override
  String get appBooting => '시작 중...';

  @override
  String get appSettingUpYourIdentity => '내 정보 설정 중...';

  @override
  String get appAddSomeone => '사람 추가';

  @override
  String get appScanTheirCodeOr => '상대의 코드를 스캔하거나, 받은 것을 붙여 넣으세요: 링크, @사용자 이름, 방 링크.';

  @override
  String get appScanTheirCodeOrDesk => '받은 것을 붙여 넣으세요: 링크, @사용자 이름, 방 링크.';

  @override
  String get appScanTheirCode => '상대 코드 스캔';

  @override
  String get appAKryfoLinkA => 'Kryfo 링크, 방 링크 또는 @name';

  @override
  String get appAddThem => '추가하기';

  @override
  String get appEveryWayToAdd => '추가하는 모든 방법';

  @override
  String get appShowYourCodeSend => '내 코드 보여 주기, 링크 보내기, 사용자 이름 정하기';

  @override
  String get appHelloFromTheOther => '건너편에서 안녕';

  @override
  String get appIdentityRestored => '신원 복원됨';

  @override
  String get appIdentityCreated => '신원 생성됨';

  @override
  String get appStartingTor30s => 'Tor 시작 중 (~30초)...';

  @override
  String get appScanOrImportA => '먼저 상대를 스캔하거나 가져오세요';

  @override
  String get appEncryptingSending30s => '암호화 + 보내는 중 (~30초)...';

  @override
  String get appTapStartListeningFirst => '먼저 ‘수신 시작’을 누르세요';

  @override
  String get appYourKryfo => '내 Kryfo';

  @override
  String get appUriCopied => 'uri 복사됨';

  @override
  String get appCopyUri => 'uri 복사';

  @override
  String get appAddAKryfo => 'Kryfo 추가';

  @override
  String get appScanQr => 'QR 스캔';

  @override
  String get appPairingCode => '페어링 코드';

  @override
  String get appOrPaste => '- 또는 붙여 넣기 -';

  @override
  String get commonCancel => '취소';

  @override
  String get appImport => '가져오기';

  @override
  String get appDev => '개발';

  @override
  String get appYourKryfo2 => '내 Kryfo:';

  @override
  String get appRestoredFromDisk => '디스크에서 복원됨';

  @override
  String get appStartListening => '수신 시작';

  @override
  String get appListening => '수신 중';

  @override
  String get appShowMyQr => '내 QR 보기';

  @override
  String get appImportPeer => '상대 가져오기';

  @override
  String get appPeer => '상대:';

  @override
  String get appMessageWillBeEncrypted => '메시지 (암호화될 예정)';

  @override
  String get appEncryptSend => '암호화 + 보내기';

  @override
  String appStatus(Object status) {
    return '상태: $status';
  }

  @override
  String get appSpeedPrivacy => '속도와 개인정보 →';

  @override
  String get appDisableAppLock => '앱 잠금을 끌까요?';

  @override
  String get appThePinWillBe => 'PIN이 삭제돼요. 휴대폰을 가진 사람은 누구나 열면 Kryfo를 볼 수 있어요.';

  @override
  String get appDisable => '끄기';

  @override
  String get appAppLockOn => '앱 잠금 · 켜짐 →';

  @override
  String get appAppLockOff => '앱 잠금 · 꺼짐 →';

  @override
  String get appTorIsOff => 'Tor 꺼짐';

  @override
  String get appConnectedRoutedThrough3 => '연결됨 · 릴레이 3개를 거침';

  @override
  String get appReadyToChatAddressFinishing => '채팅 가능 · 주소 마무리 중';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor가 꺼져 있어요. 비공개로 연결하려면 켜세요.';

  @override
  String get appTheFirstConnectionTakes => '처음 연결할 때는 Tor가 비공개 경로를 만드느라 1~2분 걸려요. 그 뒤로는 저장되어 있어서 다음에 Kryfo를 열 때 훨씬 빨라요.';

  @override
  String get appTorNoRelayYet => 'Tor는 켜졌지만 아직 응답하는 릴레이가 없어요. Kryfo가 계속 시도하고, 릴레이가 응답할 때까지 메시지는 여기서 기다려요.';

  @override
  String get appRelayAndFastModes => '빠름 모드는 Tor를 거치지 않아서 더 빨라요. 설정의 속도와 개인정보에 있고, 무엇을 잃는지도 알려 줘요.';

  @override
  String get appOffline => '오프라인';

  @override
  String get appTorOff => 'Tor 꺼짐';

  @override
  String get appTorReady => 'Tor 준비됨';

  @override
  String get appConnecting2 => '연결 중';

  @override
  String get appWaitingForARelay => '릴레이 기다리는 중';

  @override
  String appStartingTorPct(Object pct) {
    return 'Tor 시작 중 · $pct';
  }

  @override
  String get appGettingNewMessages => '새 메시지 받는 중';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return '일시 중지됨 · $count/$count2 · 나머지 기다리는 중';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return '미디어 받는 중 · $v';
  }

  @override
  String get mediaProgressCancelSending => '보내기 취소';

  @override
  String get metaReaderEndsBeforeItShould => '예상보다 일찍 끝남';

  @override
  String get metaReaderCouldNotBeRead => '읽을 수 없음';

  @override
  String get metaReaderExifThatCannotBe => '읽을 수 없는 exif';

  @override
  String get metaReaderSamsungTrailer => '삼성 트레일러 데이터';

  @override
  String metaReaderChunk(Object type) {
    return '청크 $type';
  }

  @override
  String get metaReaderExifFlagSet => 'exif 플래그 설정됨';

  @override
  String get metaReaderXmpFlagSet => 'xmp 플래그 설정됨';

  @override
  String metaReaderAppBlock(Object id) {
    return '앱 블록 $id';
  }

  @override
  String get metaReaderUuidBox => 'uuid 박스';

  @override
  String metaReaderBox(Object printable) {
    return '$printable 박스';
  }

  @override
  String get metaReaderAttachedData => '첨부된 데이터';

  @override
  String metaReaderItem(Object printable) {
    return '$printable 항목';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => '이미 백그라운드 실행이 허용되어 있어요';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfo가 백그라운드에서 실행되게 하기';

  @override
  String get miuiAutostartYourPhonePausesApps => '휴대폰이 배터리를 아끼려고 앱을 멈춰요. 예외로 두지 않으면 Kryfo가 닫혀 있는 동안 메시지를 받을 수 없어요.';

  @override
  String get commonAllow => '허용';

  @override
  String get commonSkip => '건너뛰기';

  @override
  String get miuiAutostartOpenSettings => '설정 열기';

  @override
  String get miuiAutostartCouldnTOpenIt => '열 수 없었어요. 휴대폰 설정에서 자동 시작을 찾아보세요';

  @override
  String get batteryGuideHuawei => 'Huawei와 Honor는 자동으로 관리하는 앱을 닫아요. 다음 화면에서 Kryfo를 찾아 ‘자동으로 관리’를 끄고, ‘자동 실행’, ‘보조 실행’, ‘백그라운드에서 실행’은 켜 두세요.';

  @override
  String get batteryGuideOppo => 'Oppo와 Realme는 백그라운드 앱을 멈춰요. 다음 화면에서 Kryfo를 찾아 ‘자동 실행’을 허용하세요. ‘배터리’에서 백그라운드 활동도 허용하세요.';

  @override
  String get batteryGuideVivo => 'Vivo는 백그라운드 앱을 멈춰요. 다음 화면에서 Kryfo를 찾아 백그라운드 시작을 허용하세요. ‘배터리’에서 백그라운드 고전력 사용도 허용하세요.';

  @override
  String get batteryGuideSamsung => '삼성은 쓰지 않는다고 판단한 앱을 절전 상태로 만들어요. 다음 화면에서 ‘백그라운드 사용 제한’을 열고 Kryfo를 ‘절전 예외 앱’에 추가하세요.';

  @override
  String get batteryGuideOnePlus => 'OnePlus는 백그라운드 앱을 멈춰요. 다음 화면에서 Kryfo를 찾아 ‘자동 실행’을 허용하세요. ‘배터리’에서 ‘최적화 안 함’으로 설정하세요.';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfo 계속 실행하기';

  @override
  String get batteryGuideXiaomi => 'Xiaomi는 자동 시작을 켜 둬도 백그라운드 앱을 멈춰요. 메시지를 계속 받으려면:';

  @override
  String get batteryGuideXiaomiStep1 => '자동 시작: Kryfo에 켜세요.';

  @override
  String get batteryGuideXiaomiStep2 => '배터리 세이버: Kryfo를 ‘제한 없음’으로 설정하세요.';

  @override
  String get batteryGuideXiaomiStep3 => '최근 앱: Kryfo를 길게 누르고 자물쇠를 누르세요. 그러면 ‘모두 지우기’나 휴대폰 정리에도 계속 실행돼요.';

  @override
  String get batteryGuideXiaomiAfter => '그래도 휴대폰이 Kryfo를 멈추면, 다시 열 때까지 아무것도 오지 않아요.';

  @override
  String get notificationsNewEncryptedMessagesFrom => '연락처에서 온 새 암호화 메시지';

  @override
  String get notificationsNewMessage => '새 메시지';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => '연락처에서 온 새 암호화 메시지';

  @override
  String get notificationsNewMessage2 => '새 메시지';

  @override
  String get notificationsSomeone => '누군가';

  @override
  String get notificationsEncrypted => '암호화됨';

  @override
  String get rooms24h => '24시간';

  @override
  String roomsD(Object inDays) {
    return '$inDays일';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours시간';
  }

  @override
  String get rooms24Hours => '24시간';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => '1시간';

  @override
  String get roomsAboutAnHour => '약 1시간';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString시간',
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
      other: '약 $countString시간',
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
      other: '$countString분',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => '1분';

  @override
  String get roomsExpired => '만료됨';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays일 $h시간';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours시간 $m분';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes분';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return '자기가 $shown이라고 해요. 여기 이미 그 이름을 쓰는 사람이 있어요';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. 만난 적 없는 사람에게 돈이나 코드를 보내지 마세요.';
  }

  @override
  String get scamShieldAsksForSecret => '코드, PIN, 복구 단어를 달라고 해요';

  @override
  String get scamShieldAsksForMoneyFast => '급하게 돈을 달라고 해요';

  @override
  String get scamShieldPromisesProfit => '쉬운 수익을 약속해요';

  @override
  String get scamShieldClaimsSupport => 'Kryfo나 고객 지원팀이라고 해요';

  @override
  String get scamShieldDismiss => '닫기';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return '내 연락처 $shown의 이름과 같아요';
  }

  @override
  String get scamShieldLinksToALookalike => '유명 사이트를 흉내 낸 곳으로 연결돼요';

  @override
  String get commonBack => '뒤로';

  @override
  String get archivedArchived => '보관됨';

  @override
  String get archivedCount0 => '없음';

  @override
  String get archivedCount1 => '1개';

  @override
  String get archivedCount2 => '2개';

  @override
  String get archivedCount3 => '3개';

  @override
  String get archivedCount4 => '4개';

  @override
  String get archivedCount5 => '5개';

  @override
  String get archivedCount6 => '6개';

  @override
  String get archivedCount7 => '7개';

  @override
  String get archivedCount8 => '8개';

  @override
  String get archivedCount9 => '9개';

  @override
  String get archivedCount10 => '10개';

  @override
  String get archivedChatRestingHereIt => '채팅이 여기서 쉬고 있어요. 상대가 메시지를 보낼 때까지 조용하다가, 그러면 맨 위로 돌아와요.';

  @override
  String get archivedChatsRestingHere => '채팅들이 여기서 쉬고 있어요. 누군가 메시지를 보낼 때까지 조용하다가, 그러면 맨 위로 돌아와요.';

  @override
  String get archivedNothingArchived => '보관한 채팅 없음';

  @override
  String get archivedArchivedChatsAreStill => '보관한 채팅도 여전히 종단 간 암호화돼요';

  @override
  String get archivedUnarchive => '보관 해제';

  @override
  String get avatarPickerThePeopleYouMessage => '대화하는 사람들도 이걸 봐요';

  @override
  String get avatarPickerBackToYourInitial => '이니셜로 되돌리기';

  @override
  String get avatarPickerThatOneIsYours => '지금 쓰는 그림이에요';

  @override
  String get avatarPickerPickAFace => '프로필 그림 고르기';

  @override
  String get commonSave => '저장';

  @override
  String get backupPassphraseMustBeAt => '암호 문구는 12자 이상이어야 해요';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString자 이상';
  }

  @override
  String get backupPassphrasesDonTMatch => '암호 문구가 서로 달라요';

  @override
  String get backupBackupSavedKeepThe => '백업 저장됨 · 암호 문구를 안전하게 보관하세요';

  @override
  String get backupKryfoBackup => 'Kryfo 백업';

  @override
  String get backupYourEncryptedKryfoBackup => '암호화된 Kryfo 백업이에요. 이 파일과 암호 문구를 안전하게 보관하세요. 복원하려면 둘 다 필요해요.';

  @override
  String get backupBackUpKryfo => 'Kryfo 백업';

  @override
  String get backupBackUp => '백업';

  @override
  String get backupACopyToKeep => '보관용 사본이에요. 이 휴대폰은 지금처럼 계속 쓸 수 있어요.';

  @override
  String get backupACopyToKeepDesk => '보관용 사본이에요. 이 컴퓨터는 지금처럼 계속 쓸 수 있어요.';

  @override
  String get backupMoveToAnotherDevice => '다른 기기로 옮기기';

  @override
  String get backupTheFileTakesThis => '이 파일이 이 신원을 가져가요. 파일을 만들면 이 휴대폰은 멈춰요: 새로운 것은 여기로 오지 않고, 여기서 보낸 것은 아무에게도 닿지 않아요.';

  @override
  String get backupTheFileTakesThisDesk => '이 파일이 이 신원을 가져가요. 파일을 만들면 이 컴퓨터는 멈춰요: 새로운 것은 여기로 오지 않고, 여기서 보낸 것은 아무에게도 닿지 않아요.';

  @override
  String get backupOneEncryptedFileYour => '암호화된 파일 하나: 내 신원, 연락처, 모든 메시지, 모든 사진, 음성 메모, 파일. 다른 기기에서 암호 문구로 가져오세요. 가져오기 전까지는 마음을 바꿔 이 휴대폰에 그대로 있을 수 있어요.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => '암호화된 파일 하나: 내 신원, 연락처, 모든 메시지, 그리고 지금 이 휴대폰에 있는 모든 사진, 음성 메모, 파일. 오늘 이후의 대화는 들어 있지 않으니, 중요할 때 다시 만드세요. 복원하려면 파일과 암호 문구가 둘 다 필요해요.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => '암호화된 파일 하나: 내 신원, 연락처, 모든 메시지, 그리고 지금 이 컴퓨터에 있는 모든 사진, 음성 메모, 파일. 오늘 이후의 대화는 들어 있지 않으니, 중요할 때 다시 만드세요. 복원하려면 파일과 암호 문구가 둘 다 필요해요.';

  @override
  String get backupPassphrase => '암호 문구';

  @override
  String get backupConfirmPassphrase => '암호 문구 확인';

  @override
  String backupWriting(Object progress) {
    return '쓰는 중… $progress';
  }

  @override
  String get backupSaveComesAfter => '준비되면 저장할 위치를 고를 수 있어요.';

  @override
  String get backupSaving => '저장 중…';

  @override
  String backupSavedIn(String place) {
    return '백업 저장 위치: $place · 암호 문구를 안전하게 보관하세요';
  }

  @override
  String get backupNotSaved => '백업이 저장되지 않았어요. 파일은 아직 여기 있어요.';

  @override
  String get backupNotSavedNoSpace => '고른 위치에 공간이 부족했어요. 파일은 아직 여기 있으니, 다른 위치를 고르거나 공간을 비우세요.';

  @override
  String get backupShareInstead => '대신 공유';

  @override
  String get backupSavedUnchecked => '백업은 저장됐지만 Kryfo가 사본을 확인할 수 없었어요';

  @override
  String get backupHandedOver => '고른 앱에 백업을 넘겼어요 · 잘 도착했는지 확인하세요';

  @override
  String get backupMoveReachedTitle => '파일이 새 휴대폰에 도착했나요?';

  @override
  String get backupMoveReachedTitleDesk => '파일이 새 기기에 도착했나요?';

  @override
  String get backupMoveReachedLine => '거기서 열어 볼 때까지 이 휴대폰을 갖고 계세요.';

  @override
  String get backupMoveReachedLineDesk => '거기서 열어 볼 때까지 이 컴퓨터를 갖고 계세요.';

  @override
  String get backupFinishTheMove => '옮기기 마치기';

  @override
  String get backupNotYet => '아직이요';

  @override
  String get backupCreating => '만드는 중…';

  @override
  String get backupMakeTheFileAnd => '파일 만들고 옮기기';

  @override
  String get backupCreateBackup => '백업 만들기';

  @override
  String get backupNotMade => '백업을 만들 수 없었어요. 다시 시도하세요.';

  @override
  String get backupNoSpace => '이 휴대폰에 백업을 만들 공간이 부족해요. 공간을 비우고 다시 시도하세요.';

  @override
  String get backupNoSpaceDesk => '이 컴퓨터에 백업을 만들 공간이 부족해요. 공간을 비우고 다시 시도하세요.';

  @override
  String get commonPhoneFull => '휴대폰 저장 공간이 가득 찼어요. 공간을 비우고 다시 시도하세요.';

  @override
  String get commonPhoneFullDesk => '컴퓨터 저장 공간이 가득 찼어요. 공간을 비우고 다시 시도하세요.';

  @override
  String get backupHiddenNotIn => '숨긴 채팅은 들어 있지 않아요.';

  @override
  String get backupHiddenIncluded => '숨긴 채팅도 들어 있어요.';

  @override
  String get backupMoveHiddenStay => '숨긴 채팅은 이 휴대폰에 남고, 휴대폰과 함께 완전히 지워져요.';

  @override
  String get backupMoveHiddenStayDesk => '숨긴 채팅은 이 컴퓨터에 남고, 컴퓨터와 함께 완전히 지워져요.';

  @override
  String get backupHiddenGone => 'Kryfo가 잠기면서 숨긴 채팅이 닫혔어요. 숨긴 채팅의 PIN으로 열고 거기서 백업하세요.';

  @override
  String get blockedBlocked => '차단됨';

  @override
  String get blockedNoOneIsBlocked => '차단한 사람 없음';

  @override
  String get commonUnblock => '차단 해제';

  @override
  String get bridgesConnected => '연결됨';

  @override
  String get bridgesFromTheTorProject => 'Tor 프로젝트에서 받음';

  @override
  String get bridgesPasteFromClipboard => '클립보드에서 붙여넣기';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString줄 저장됨',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => '브리지를 요청하면 Tor 프로젝트에 내 주소가 보여요. 평범한 일이에요. Tor Browser와 모든 Tor 앱이 이렇게 브리지를 받고, 그쪽이 아는 건 누군가 브리지를 요청했다는 것뿐이에요. 내 채팅에 대해서는 아무것도 몰라요.';

  @override
  String get cameraNoCameraOnThis => '이 휴대폰에는 카메라가 없어요';

  @override
  String get cameraCameraNotAvailable => '카메라를 쓸 수 없어요';

  @override
  String get cameraCameraPermissionIsOff => '카메라 권한이 꺼져 있어요';

  @override
  String get cameraOpenSettings => '설정 열기';

  @override
  String get cameraCouldNotStripThat => '그 사진의 정보를 지우지 못해서 버렸어요';

  @override
  String get cameraNoPhotoCameOut => '사진이 찍히지 않았어요';

  @override
  String get cameraCouldNotStartRecording => '녹화를 시작할 수 없어요';

  @override
  String get cameraTheRecordingWasLost => '녹화한 영상이 사라졌어요';

  @override
  String get cameraACopyIsIn => '사진첩에 사본이 있어요';

  @override
  String get cameraCouldNotSaveA => '이 휴대폰에 사본을 저장할 수 없어요';

  @override
  String get cameraTooLongForA => '메시지로 보내기엔 너무 길어요 · 최대 50 MB';

  @override
  String get cameraNeverSavedToYour => '사진첩에 저장되지 않아요';

  @override
  String get cameraNoExifNeverSaved => 'EXIF 없음, 사진첩에 저장되지 않아요';

  @override
  String get cameraRec => '녹화';

  @override
  String get cameraSwitchCamera => '카메라 전환';

  @override
  String get cameraStopRecording => '녹화 중지';

  @override
  String get cameraStartRecording => '녹화 시작';

  @override
  String get cameraTakeAPhoto => '사진 찍기';

  @override
  String get cameraKeepACopy => '사본 남기기';

  @override
  String get cameraUseThis => '이걸로 하기';

  @override
  String get chatYouAreOfflineThis => '오프라인이에요 · 다시 연결되면 저절로 보내져요';

  @override
  String get chatStillConnectingToTor => '아직 Tor에 연결 중이에요 · 연결되면 저절로 보내져요';

  @override
  String chatS(Object seconds) {
    return '$seconds초';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds분';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds시간';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds일';
  }

  @override
  String get chat0s => '0초';

  @override
  String chatHM(Object h, Object m) {
    return '$h시간 $m분';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m분 $s초';
  }

  @override
  String chatS2(Object s) {
    return '$s초';
  }

  @override
  String get chatNewMessages => '새 메시지';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이전 메시지 $countString개가 도착했어요',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => '저장 취소';

  @override
  String get chatForward => '전달';

  @override
  String get commonShare => '공유';

  @override
  String get commonCopied => '복사됨';

  @override
  String get commonCopy => '복사';

  @override
  String get chatUnpin => '고정 해제';

  @override
  String get chatPin => '고정';

  @override
  String get chatStopSending => '보내기 중지';

  @override
  String get chatUnsend => '보내기 취소';

  @override
  String get commonEdit => '수정';

  @override
  String get chatYou => '나';

  @override
  String get chatUnsendMessage => '메시지 보내기 취소';

  @override
  String get chatItDisappearsWithNo => '모두에게서 삭제돼요.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 채팅에는 이미 고정된 메시지가 $countString개 있어요',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => '이 메시지 고정을 해제할까요?';

  @override
  String get chatPinThisMessage => '이 메시지를 고정할까요?';

  @override
  String get chatItLeavesThePinned => '두 사람 모두의 고정 목록에서 빠져요.';

  @override
  String get chatItGoesUnderThe => '두 사람 모두에게 채팅 맨 위 고정 영역에 표시돼요.';

  @override
  String get chatPinIt => '고정';

  @override
  String get chatNotNow => '나중에';

  @override
  String get chatEditMessage => '메시지 수정';

  @override
  String get chat30Seconds => '30초';

  @override
  String get chat1Minute => '1분';

  @override
  String get chat5Minutes => '5분';

  @override
  String get chat1Hour => '1시간';

  @override
  String get chat24Hours => '24시간';

  @override
  String get chatGhostTimer => '시한 메시지';

  @override
  String get chatHowLongAfterReading => '읽고 나서 얼마 뒤에 메시지가 사라질까요? 내 메시지는 보낸 때부터 세요.';

  @override
  String get chatCamera => '카메라';

  @override
  String get chatNoExifNeverSaved => 'exif 없음, 사진첩에 저장되지 않아요';

  @override
  String get chatGallery => '갤러리';

  @override
  String get chatVideo => '동영상';

  @override
  String get chatGifFromPhone => '휴대폰의 GIF';

  @override
  String get chatGifFromPhoneDesk => '컴퓨터의 GIF';

  @override
  String get chatFile2 => '파일';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 파일들을 보낼까요?',
      one: '이 파일을 보낼까요?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => '보내기';

  @override
  String get chatCouldNotReadThat => '그 파일을 읽을 수 없어요';

  @override
  String get chatFileEmpty => '그 파일은 비어 있어요';

  @override
  String get chatCouldNotCleanThat => '그 동영상을 정리할 수 없어요';

  @override
  String get chatGifTooBig8 => 'GIF가 너무 커요 · 최대 8 MB';

  @override
  String get chatCouldNotCleanThatGif => '그 GIF를 정리할 수 없어요';

  @override
  String get chatTorIsNotUp => 'Tor가 아직 연결되지 않았어요 · 링크 미리보기 없음';

  @override
  String get chatCouldnTReachIt => '페이지에 접속할 수 없어요 · 링크 미리보기 없음';

  @override
  String get chatNoTitleCameBack => '그 페이지에는 제목이 없어요 · 링크 미리보기 없음';

  @override
  String get chatCouldnTFetchIt => '미리보기를 불러올 수 없어요';

  @override
  String get chatNoSignalSessionRe => 'Signal 세션 없음: 다시 페어링하세요';

  @override
  String get chatMessageUnavailable => '메시지를 볼 수 없어요';

  @override
  String get chatYou2 => '나';

  @override
  String get chatThem => '상대';

  @override
  String get chatVoiceMessage => '음성 메시지';

  @override
  String get chatQuotedPhoto => '사진';

  @override
  String get chatViewContact => '연락처 보기';

  @override
  String get chatUnmuteNotifications => '알림 다시 켜기';

  @override
  String get chatMuteNotifications => '알림 끄기';

  @override
  String get chatArchiveChat => '채팅 보관';

  @override
  String get chatWallpaper => '배경화면';

  @override
  String get chatNoteOnThisContact => '이 연락처 메모';

  @override
  String get chatPinToTop => '맨 위에 고정';

  @override
  String get chatBlockContact => '연락처 차단';

  @override
  String get chatUnpinned => '고정 해제됨';

  @override
  String get chatPinnedToTop => '맨 위에 고정됨';

  @override
  String get chatJustForYouNever => '나만 봐요. 보내지지 않고, 이 휴대폰 밖으로 나가지 않아요.';

  @override
  String get chatJustForYouNeverDesk => '나만 봐요. 보내지지 않고, 이 컴퓨터 밖으로 나가지 않아요.';

  @override
  String get chatAQuietReminder => '조용한 메모…';

  @override
  String get chatNoteSaved => '메모 저장됨';

  @override
  String get chatEveryMessageHereIs => '여기 있는 모든 메시지가 이 휴대폰에서 지워져요. 내 사본만 지워지고, 상대 기기에는 영향이 없어요.';

  @override
  String get chatEveryMessageHereIsDesk => '여기 있는 모든 메시지가 이 컴퓨터에서 지워져요. 내 사본만 지워지고, 상대 기기에는 영향이 없어요.';

  @override
  String get chatClear => '비우기';

  @override
  String get chatClearChatTitle => '채팅 비우기';

  @override
  String chatClearAlsoFor(String name) {
    return '$name 쪽도 비우기';
  }

  @override
  String get chatClearOnlyYou => '내 쪽만 비울까요?';

  @override
  String get chatClearForBoth => '양쪽 모두 비울까요?';

  @override
  String get chatClearNeedsLatest => '상대에게 최신 Kryfo가 필요해요';

  @override
  String get chatBlockThisContact => '이 연락처를 차단할까요?';

  @override
  String get chatTheirMessagesStopArriving => '상대의 메시지가 더 이상 오지 않고 채팅 목록에서도 사라져요. 상대에게는 알리지 않아요. 설정에서 언제든 차단을 해제할 수 있어요.';

  @override
  String get commonBlock => '차단';

  @override
  String get chatSaved => '저장됨';

  @override
  String get chatRemovedFromSaved => '저장됨에서 뺐어요';

  @override
  String get chatForwardTo => '전달할 대상';

  @override
  String get chatNoContactsToForward => '전달할 연락처가 없어요';

  @override
  String get chatToday => '오늘';

  @override
  String get chatYesterday => '어제';

  @override
  String get chatThisMessageCanT => '이 메시지는 표시할 수 없어요';

  @override
  String get chatJumpToTheNewest => '최신으로 이동';

  @override
  String get chatBuildingAPrivateRoute => '비공개 경로를 만드는 중 · 느린 건 첫 연결뿐이고 그다음부턴 빨라요. 지금 보내는 건 대기했다가 저절로 전달돼요.';

  @override
  String get chatTheNextPhotoYou => '다음에 보내는 사진은 보호된 상태로 열려요 · Kryfo가 스크린샷을 막아요';

  @override
  String get chatPhotoProtectionOff => '사진 보호 꺼짐';

  @override
  String get chatAcceptToReplyThey => '답장하려면 수락하세요. 수락하기 전까지 상대는 메시지를 하나 더 보낼 수 있어요.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer님이 소개했어요. 답장하려면 수락하세요.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames님이 소개했어요. 인사해 보세요. 상대도 내 명함을 받았어요.';
  }

  @override
  String get chatIntroduceTo => '소개하기…';

  @override
  String get chatAcceptThemFirst => '먼저 수락하세요';

  @override
  String get chatMessageRequest => '메시지 요청';

  @override
  String get chatSeesInRequests => '상대의 요청함에 표시되고, 거기서 수락할 수 있어요.';

  @override
  String get chatWaitingForThemTo => '상대가 요청을 수락하기를 기다리는 중';

  @override
  String get chatWaitsToSend => '보내기 대기 중';

  @override
  String get chatSendsWhenAccepted => '상대가 수락하면 보내져요';

  @override
  String get chatTheyMayNotKnow => '상대가 내가 수락한 걸 모를 수도 있어요';

  @override
  String get chatYouBlockedThisContact => '이 연락처를 차단했어요';

  @override
  String get chatSupporter => '서포터';

  @override
  String get chatEncryptedDirect => '암호화됨 · 직접';

  @override
  String get chatEncryptedOverTor => '암호화됨 · Tor 경유';

  @override
  String get chatSearchThisChat => '이 채팅 검색';

  @override
  String get chatContactOptions => '연락처 옵션';

  @override
  String get commonClose => '닫기';

  @override
  String get chatFindInConversation => '대화에서 찾기';

  @override
  String get chatNoMatches => '결과 없음';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString*/$countString개',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => '이전 결과';

  @override
  String get chatNextMatch => '다음 결과';

  @override
  String get chatPhotoUnavailable => '사진을 볼 수 없어요';

  @override
  String get chatDelivered => '전달됨';

  @override
  String get chatEdited => '수정됨';

  @override
  String get chatFailedTapToRetry => '실패 · 눌러서 다시 시도';

  @override
  String get chatReplyingTo => '상대에게 답장';

  @override
  String get chatReplyingToYourself => '나에게 답장';

  @override
  String get chatReply => '답장';

  @override
  String get chatSayHi => '인사해 보세요.';

  @override
  String get chatTheirWordsComing => '메시지가 오고 있어요…';

  @override
  String get chatJustTheTwoOf => '두 사람만의 대화, 종단 간 암호화돼요.';

  @override
  String get chatSealLine => '종단 간 암호화';

  @override
  String get chatSayHiSoThey => '인사해서 상대에게 알려 주세요';

  @override
  String get chatTheyWonTKnow => '첫 메시지가 도착할 때까지 상대는 내가 추가한 걸 몰라요.';

  @override
  String get chatWave => '손 흔들기';

  @override
  String get chatMicPermissionNeeded => '마이크 권한이 필요해요';

  @override
  String get chatTheMicWouldNot => '마이크를 켤 수 없어요. 다시 시도해 주세요';

  @override
  String get chatReleaseToCancel => '손을 떼면 취소';

  @override
  String get chatVoiceHiddenSlideTo => '음성 변조 중 · 밀어서 취소';

  @override
  String get chatSlideToCancel => '밀어서 취소';

  @override
  String get chatGhostMode => '시한 메시지';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return '$humanBurn 뒤 사라짐';
  }

  @override
  String get chatTimedMessages => '시한 메시지';

  @override
  String get chatOpenTheCamera => '카메라 열기';

  @override
  String get chatMessage => '메시지';

  @override
  String get commonSend => '보내기';

  @override
  String get chatHoldToRecord => '길게 눌러 음성 메모 녹음';

  @override
  String get chatSecurityCodeChanged => '보안 코드가 바뀌었어요';

  @override
  String get chatCompareTitle => '안전 번호 비교하기';

  @override
  String chatCompareLine(Object peerName) {
    return '세 단어는 따라 할 수 있어요. 이 채팅의 상대가 정말 $peerName님인지 알려면 직접 만나거나 통화로 안전 번호를 비교하세요.';
  }

  @override
  String get chatCompareLater => '나중에';

  @override
  String get chatCompareNow => '비교';

  @override
  String chatKeyHeldLine(Object peerName) {
    return '전에 $peerName님을 확인했어요. 새 번호를 확인하거나 새 키를 받아들일 때까지 아무것도 보내지 않아요. 상대의 메시지는 계속 와요.';
  }

  @override
  String get chatCheckTheNumber => '번호 확인';

  @override
  String get chatAcceptNewKey => '새 키 받아들이기';

  @override
  String get chatAcceptNewKeyTitle => '상대의 새 키를 받아들일까요?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return '그러면 Kryfo는 확인 없이 새 키로 보내고, $peerName님은 더 이상 확인됨으로 표시되지 않아요. 언제든 다시 확인할 수 있어요.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName님이 앱을 다시 설치했거나, 누군가 그 사람인 척하고 있을 수 있어요. 확실히 하려면 안전 번호를 비교하세요.';
  }

  @override
  String get chatOk => '확인';

  @override
  String get chatVerify => '확인하기';

  @override
  String get cleanKryfoCanTClean => 'Kryfo는 아직 이런 종류의 파일을 정리할 수 없어요.';

  @override
  String get cleanThisIsAMotion => '모션 사진이에요.';

  @override
  String get cleanThisPictureIsToo => '이 사진은 너무 커서 여기서 정리할 수 없어요.';

  @override
  String get cleanThisFileIsDamaged => '이 파일은 손상됐거나 중간에 끊겼어요.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo가 이 파일을 깨끗하게 만들지 못했어요.';

  @override
  String get cleanNotEnoughRoomOn => '휴대폰에 공간이 부족해요.';

  @override
  String get cleanNotEnoughRoomOnDesk => '컴퓨터에 공간이 부족해요.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo가 그 파일을 열 수 없어요.';

  @override
  String get cleanItCleansJpegPng => 'JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4, MOV를 정리할 수 있어요. 아무것도 바꾸지 않았어요.';

  @override
  String get cleanItHoldsAShort => '사진 옆에 짧은 동영상이 들어 있는데, Kryfo는 아직 그 부분을 정리할 수 없어요. 카메라에서 모션을 끄거나, 스크린샷을 보내세요.';

  @override
  String get cleanPicturesOver64Mb => '64 MB가 넘는 사진은 휴대폰에서 정리하지 않아요. 아무것도 바꾸지 않았어요.';

  @override
  String get cleanPicturesOver64MbDesk => '64 MB가 넘는 사진은 컴퓨터에서 정리하지 않아요. 아무것도 바꾸지 않았어요.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo가 끝까지 읽지 못해서 깨끗하다고 할 수 없어요. 사본은 만들지 않았어요.';

  @override
  String get cleanSomethingInsideIsOf => '안에 지우는 방법을 모르는 종류의 것이 있어서 사본을 만들지 않았어요.';

  @override
  String get cleanFreeSomeSpaceAnd => '공간을 확보하고 다시 시도해 주세요. 아무것도 바꾸지 않았어요.';

  @override
  String get cleanTheAppThatShared => '공유한 앱이 파일을 다시 가져갔을 수 있어요. 다시 공유해 보세요.';

  @override
  String get cleanTheAppThatSharedDesk => '파일이 옮겨졌거나 다른 앱이 쓰고 있을 수 있어요. 다시 선택해 보세요.';

  @override
  String get cleanNoAppOnThis => '이 휴대폰에서 파일을 받은 앱이 없어요.';

  @override
  String get cleanCouldNotSaveIt => '저장할 수 없어요. 휴대폰에 공간이 있는지 확인하세요.';

  @override
  String get cleanCouldNotSaveItDesk => '저장할 수 없어요. 컴퓨터에 공간이 있는지 확인하세요.';

  @override
  String get cleanTheOriginalIsGone => '원본은 지웠어요. 깨끗한 사본은 남아 있어요.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android가 지우지 않았어요. 갤러리에서 직접 지우세요.';

  @override
  String get cleanCleanCopy => '깨끗한 사본';

  @override
  String get cleanShareCleanCopy => '깨끗한 사본 공유';

  @override
  String get cleanSaveToGallery => '갤러리에 저장';

  @override
  String get cleanSaveToGalleryDesk => '깨끗한 사본 저장';

  @override
  String get commonStop => '중지';

  @override
  String get cleanReadingTheFile => '파일 읽는 중';

  @override
  String get cleanCleaning => '정리 중';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => '모든 것이 이 휴대폰 안에 남아요.';

  @override
  String get cleanEverythingStaysOnThisDesk => '모든 것이 이 컴퓨터 안에 남아요.';

  @override
  String get cleanAlreadyClean => '이미 깨끗해요.';

  @override
  String get cleanClean => '깨끗해요.';

  @override
  String get cleanThereWasNothingTo => '찾을 게 없었어요.';

  @override
  String get cleanNothingLeftToFind => '더 찾을 게 없어요.';

  @override
  String get cleanSameVideoSameQuality => '같은 동영상, 같은 화질';

  @override
  String get cleanSamePictureSameQuality => '같은 사진, 같은 화질';

  @override
  String get cleanSamePicture => '같은 사진';

  @override
  String cleanRemoved(Object label) {
    return '$label, 제거됨';
  }

  @override
  String get cleanRemoved2 => '제거됨';

  @override
  String get cleanWithTheLocationInside => '위치가 그대로 들어 있어요. 그걸 받는 사람은 누구든 내가 있던 거리까지 알 수 있어요.';

  @override
  String get cleanWithEverythingItKnew => '알던 것이 전부 그대로 들어 있어요.';

  @override
  String get cleanOriginal => '원본';

  @override
  String get cleanClean2 => '깨끗함';

  @override
  String get cleanSavedToYourGallery => '갤러리에 저장했어요.';

  @override
  String get cleanSavedToYourGalleryDesk => '고른 곳에 저장했어요.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return '원본도 아직 있어요. $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return '원본은 아직 원래 자리에 있어요. $what Kryfo는 여기서 원본을 지울 수 없으니, 원래 앱에서 지우세요.';
  }

  @override
  String get cleanDeleteTheOriginal => '원본 삭제';

  @override
  String get cleanKeepBoth => '둘 다 두기';

  @override
  String get commonDone => '완료';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID가 확인을 요청해요';

  @override
  String get contactYourNameForThem => '내가 붙인 이름';

  @override
  String get contactStaysOnThisPhone => '이 휴대폰에만 남아요. 상대는 절대 보지 못해요.';

  @override
  String get contactStaysOnThisPhoneDesk => '이 컴퓨터에만 남아요. 상대는 절대 보지 못해요.';

  @override
  String get contactClear => '지우기';

  @override
  String get contactMessage => '메시지';

  @override
  String get contactKeysVerified => '키 확인됨';

  @override
  String get contactVerifyKeys => '키 확인하기';

  @override
  String get contactVouches => '보증';

  @override
  String get contactUnmute => '알림 켜기';

  @override
  String get contactMute => '알림 끄기';

  @override
  String get contactUnpin => '고정 해제';

  @override
  String get contactPinToTop => '맨 위에 고정';

  @override
  String get contactArchive => '보관';

  @override
  String get contactOutOfTheList => '상대가 다시 메시지를 보낼 때까지 목록에서 빠져요';

  @override
  String contactBlock(Object name) {
    return '$name님을 차단할까요?';
  }

  @override
  String get contactTheirMessagesStopArriving => '상대의 메시지가 더 이상 오지 않아요. 상대에게는 알리지 않아요.';

  @override
  String get contactDeleteChat => '채팅 삭제';

  @override
  String get contactMessagesAndContactGone => '메시지와 연락처가 이 휴대폰에서 사라져요';

  @override
  String get contactMessagesAndContactGoneDesk => '메시지와 연락처가 이 컴퓨터에서 사라져요';

  @override
  String get contactDeleteThisChat => '이 채팅을 삭제할까요?';

  @override
  String get contactEveryMessageAndThe => '모든 메시지와 연락처가 이 휴대폰에서 사라져요. 상대에게는 아무것도 보내지 않아요.';

  @override
  String get contactEveryMessageAndTheDesk => '모든 메시지와 연락처가 이 컴퓨터에서 사라져요. 상대에게는 아무것도 보내지 않아요.';

  @override
  String get commonDelete => '삭제';

  @override
  String get contactDeleted => '삭제됨';

  @override
  String get contactToday => '오늘';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => '확인됨';

  @override
  String get contactChatting => '채팅 기간';

  @override
  String get contactNothingSharedYet => '아직 공유한 게 없어요';

  @override
  String contactSharedMedia(Object count) {
    return '공유한 미디어 · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => '배지를 받아요';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => '수동 · 배지 없음';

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
        'supporter': '이전 bitcoin 결제를 확인했어요 · 서포터 배지를 받았어요',
        'patron': '이전 bitcoin 결제를 확인했어요 · 후원자 배지를 받았어요',
        'guardian': '이전 bitcoin 결제를 확인했어요 · 수호자 배지를 받았어요',
        'other': '이전 bitcoin 결제를 확인했어요 · 서포터 배지를 받았어요',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => '후원';

  @override
  String get donateKeepKryfo => 'Kryfo가 *독립*을 지키도록';

  @override
  String get donateNoAdsNoInvestors => '광고도, 투자자도, 팔 것도 없어요. 후원자가 보내 주는 것으로 운영돼요.';

  @override
  String get donateBackItAnonymouslyBadge => '익명으로 후원할 수 있어요. 배지는 원할 때만.\n*모든 개인정보 보호 기능은 무료예요.*';

  @override
  String get donateAuditTitle => '보안 감사 비용을 보태 주세요';

  @override
  String get donateAuditLine => '여기서 하는 기부는 독립 보안 감사에 쓰여요. 보고서 전문은 공개돼요.';

  @override
  String get donateCard => '카드';

  @override
  String get donateCardOneTime => '브라우저에서 하는 일회성 기부예요. 금액은 직접 정해요.';

  @override
  String get donateCardMarios => '재정 관리 단체가 준비될 때까지 카드 결제는 Marios에게 바로 가요.';

  @override
  String get donateCardSeesName => '결제 회사는 내 이름을 볼 수 있어요. 암호화폐가 비공개로 후원하는 방법이에요.';

  @override
  String get donateCardPay => '카드로 결제';

  @override
  String get donateNoBitcoinCard => 'Bitcoin이 없나요? 카드로 결제';

  @override
  String get donateCardNoBadge => '카드 기부로는 배지를 받을 수 없어요.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName 주소 · 지갑과 맞는지 확인하세요';
  }

  @override
  String get donateAddressCopiedClearsIn => '주소 복사됨 · 60초 뒤 지워져요';

  @override
  String get donateCopyAddress => '주소 복사';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin은 우리 노드에서 직접 확인하기 때문에, 결제가 들어오면 배지가 저절로 열려요.';

  @override
  String get donateWeCanTVerify => '이 체인은 외부 서비스에 나에 대해 물어보지 않고는 확인할 수 없어서, 확인하지 않아요. 원하면 보내도 돼요. 배지는 받을 수 없어요.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Bitcoin 배지는 비공개가 필요해요';

  @override
  String get donateSwitchToOnion => '비공개로 전환';

  @override
  String get donatePayWithBitcoin => 'bitcoin으로 결제  →';

  @override
  String get donateBadgesStartAt20 => '배지는 \$20부터';

  @override
  String get donateShowTheAddress => '주소 보기';

  @override
  String donateReviewAmount(String amount) {
    return 'bitcoin으로 $amount';
  }

  @override
  String get donateWhatTheBadgeGives => '배지로 받는 것';

  @override
  String get donateGivesMark => '내 이름 옆에 표시가 붙어요. 누구에게 보여 줄지, 보여 줄지 말지는 내가 정해요.';

  @override
  String get donateGivesReceipt => '서명된 영수증이 이 휴대폰에 보관돼요. 계정 없이 배지를 증명해요.';

  @override
  String get donateGivesReceiptDesk => '서명된 영수증이 이 컴퓨터에 보관돼요. 계정 없이 배지를 증명해요.';

  @override
  String get donateGivesFree => '배지가 있든 없든 모든 개인정보 보호 기능은 계속 무료예요.';

  @override
  String get donateAddressOnTap => '주소는 아래를 누를 때 만들어져요. 한 시간 동안 내 주소로 유지되니, 다시 와도 같은 주소예요.';

  @override
  String get donateBitcoinBusy => '지금은 Bitcoin이 붐벼요. 나중에 다시 시도하거나 카드로 결제하세요.';

  @override
  String get donateBusyPlainAddress => '아래 주소로 bitcoin을 보낼 수는 있어요. 배지는 받을 수 없어요.';

  @override
  String get donateSameAddressAgain => '전에 열었던 주소예요. 이미 보냈다면 여기서 기다리세요.';

  @override
  String get donateReachingThePaymentService => 'Tor를 통해 결제 서비스에 연결하는 중…';

  @override
  String get donateThisCanTakeUp => '1~2분 걸릴 수 있어요';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited초 · 1~2분 걸릴 수 있어요';
  }

  @override
  String get donateUseTheAddressInstead => '대신 주소 사용';

  @override
  String get donateThePaymentServiceIs => '결제 서비스는 onion이라서 비공개로만 연결할 수 있어요. 아무것도 보내지 않았어요.';

  @override
  String get donateTorWasSlowTo => 'Tor가 결제 서비스에 연결하는 데 오래 걸렸어요. 아래 주소로 기부할 수는 있지만, 배지가 자동으로 열리지는 않아요. 배지를 받으려면 나중에 다시 시도하세요.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => '지금 결제 서비스에 문제가 있어요. 아래 주소로 기부할 수는 있지만, 배지가 자동으로 열리지는 않아요. 배지를 받으려면 나중에 다시 시도하세요.';

  @override
  String get commonTryAgain => '다시 시도';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return '정확히 이 금액을 보내세요 · $fmtLeft 뒤 만료';
  }

  @override
  String get donateOpenWallet => '지갑 열기';

  @override
  String get donateThisScreenUpdatesItself => '결제가 확인되는 순간 이 화면이 저절로 바뀌어요.\n열어 두세요. 아무것도 저장되지 않고, 나를 알아볼 수 있는 것도 없어요.';

  @override
  String get donateWatchingTheChainFor => '체인에서 내 결제를 기다리는 중';

  @override
  String get donateThisInvoiceExpired => '이 청구서는 만료됐어요';

  @override
  String get donateInvoicesTimeOutIf => '청구서에는 기한이 있어요. 이미 결제했다면 이 화면을 열어 두세요. 한동안은 1분마다, 그리고 다음에 후원을 열 때도 서비스에 다시 물어봐요. 새 청구서는 언제든 만들 수 있어요.';

  @override
  String get donateNewInvoice => '새 청구서';

  @override
  String get donateIPaidCheckAgain => '결제했어요, 다시 확인';

  @override
  String get donateNoWallet => '여기에는 bitcoin 링크를 여는 지갑 앱이 없어요. 대신 주소를 복사하세요.';

  @override
  String get donateChecking => '확인 중…';

  @override
  String get donateNotSeenYet => '아직 보이지 않아요. 결제가 표시되기까지 몇 분 걸릴 수 있어요.';

  @override
  String get donatePaymentConfirmed => '결제 확인됨';

  @override
  String get donateThankYouForKeeping => 'Kryfo의 독립을 지켜 줘서 고마워요.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '체인에서 확인했어요. 이제 서포터예요. 누구도 이걸 빼앗을 수 없어요.',
        'patron': '체인에서 확인했어요. 이제 후원자예요. 누구도 이걸 빼앗을 수 없어요.',
        'guardian': '체인에서 확인했어요. 이제 수호자예요. 누구도 이걸 빼앗을 수 없어요.',
        'other': '체인에서 확인했어요. 이제 서포터예요. 누구도 이걸 빼앗을 수 없어요.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '체인에서 확인했어요. 다시 후원해 줘서 고마워요. 서포터 배지는 그대로예요.',
        'patron': '체인에서 확인했어요. 다시 후원해 줘서 고마워요. 후원자 배지는 그대로예요.',
        'guardian': '체인에서 확인했어요. 다시 후원해 줘서 고마워요. 수호자 배지는 그대로예요.',
        'other': '체인에서 확인했어요. 다시 후원해 줘서 고마워요. 서포터 배지는 그대로예요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => '배지 달기';

  @override
  String get donateJustGladToHelp => '도울 수 있어 기뻐요';

  @override
  String get gettingMessagesAlwaysOn => '항상 켜짐';

  @override
  String get gettingMessagesMostPrivate => '가장 비공개';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => '배터리를 가장 많이 써요.\n바로 오고, Tor 밖으로는 아무것도 나가지 않아요.';

  @override
  String get gettingMessagesArriveInstantlyFast => '배터리를 가장 많이 써요.\n빠름에서는 바로 와요.';

  @override
  String get gettingMessagesCheckIns => '정기 확인';

  @override
  String get gettingMessagesLightest => '가장 가벼움';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo가 15분마다 확인해서 메시지가 늦게 올 수 있어요.\n배터리에 부담이 적어요.';

  @override
  String get gettingMessagesAGenericAlertWith => '보낸 사람도 메시지 내용도 없는 일반 알림';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfo가 잠겨 있어도 알림에 메시지 내용을 보여 줘요.';

  @override
  String get gettingMessagesWhenThePhoneSits => '휴대폰을 가만히 두면 Android가 정기 확인 간격을 늘려요. 위 줄에 실제 마지막 확인이 표시돼요. Kryfo가 열려 있는 동안은 계속 연결돼 있어요.';

  @override
  String get groupChatJumpToTheNewest => '최신으로 이동';

  @override
  String get groupChatYou => '나';

  @override
  String get groupChatVoiceMessage => '음성 메시지';

  @override
  String get groupChatQuotedPhoto => '사진';

  @override
  String get groupChatMessageUnavailable => '메시지를 볼 수 없어요';

  @override
  String get groupChatTorIsNotUp => 'Tor가 아직 연결되지 않았어요 · 링크 미리보기 없음';

  @override
  String get groupChatCouldnTReachIt => '페이지에 접속할 수 없어요 · 링크 미리보기 없음';

  @override
  String get groupChatNoTitleCameBack => '그 페이지에는 제목이 없어요 · 링크 미리보기 없음';

  @override
  String get groupChatCouldnTFetchIt => '미리보기를 불러올 수 없어요';

  @override
  String get groupChatCamera => '카메라';

  @override
  String get groupChatGallery => '갤러리';

  @override
  String get groupChatVideo => '동영상';

  @override
  String get groupChatGifFromPhone => '휴대폰의 GIF';

  @override
  String get groupChatGifFromPhoneDesk => '컴퓨터의 GIF';

  @override
  String get groupChatCouldNotReadThat => '그 파일을 읽을 수 없어요';

  @override
  String get groupChatGifTooBig8 => 'GIF가 너무 커요 · 최대 8 MB';

  @override
  String get groupChatCouldNotCleanThat => '그 GIF를 정리할 수 없어요';

  @override
  String get groupChatCouldNotCleanThatVideo => '그 동영상을 정리할 수 없어요';

  @override
  String get groupChatToday => '오늘';

  @override
  String get groupChatYesterday => '어제';

  @override
  String get groupChatYou2 => '나';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 채팅에는 이미 고정된 메시지가 $countString개 있어요',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => '이 메시지 고정을 해제할까요?';

  @override
  String get groupChatPinThisMessage => '이 메시지를 고정할까요?';

  @override
  String get groupChatItLeavesThePinned => '여기 있는 모두의 고정 목록에서 빠져요.';

  @override
  String get groupChatItGoesUnderThe => '여기 있는 모두에게 채팅 맨 위 고정 영역에 표시돼요.';

  @override
  String get groupChatUnpin => '고정 해제';

  @override
  String get groupChatPinIt => '고정';

  @override
  String get groupChatNotNow => '나중에';

  @override
  String get groupChatSaved => '저장됨';

  @override
  String get groupChatRemovedFromSaved => '저장됨에서 뺐어요';

  @override
  String get groupChatForwardTo => '전달할 대상';

  @override
  String get groupChatNoContactsToForward => '전달할 연락처가 없어요';

  @override
  String get groupChatEditMessage => '메시지 수정';

  @override
  String get groupChatUnsendMessage => '메시지 보내기 취소';

  @override
  String get groupChatItDisappearsWithNo => '모두에게서 삭제돼요.';

  @override
  String get groupChatUnsend => '보내기 취소';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return '이 방과 그 안의 모든 것은 $expiryWords 뒤에 사라져요';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return '시한 메시지 · $fmtBurn 뒤 사라짐';
  }

  @override
  String get groupChatGroupCreatedSayHi => '그룹을 만들었어요. 인사해 보세요.';

  @override
  String get groupChatNoMessagesYet => '아직 메시지가 없어요.';

  @override
  String get groupChatEveryoneHereReads => '여기 있는 모두가 내가 쓴 글을 읽어요.';

  @override
  String get groupChatNobodyHereYet => '아직 아무도 없어요.';

  @override
  String get groupChatShareTheRoomLink => '방 링크를 공유하세요. 들어온 사람은 그때부터 쓰인 글을 읽어요.';

  @override
  String get groupChatNobodyToReadIt => '여기엔 읽을 다른 사람이 없어요.';

  @override
  String get groupChatThisMessageCanT => '이 메시지는 표시할 수 없어요';

  @override
  String groupChatS(Object s) {
    return '$s초';
  }

  @override
  String groupChatM(Object s) {
    return '$s분';
  }

  @override
  String groupChatH(Object s) {
    return '$s시간';
  }

  @override
  String groupChatD(Object s) {
    return '$s일';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString명 있음',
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
      other: '멤버 $countString명',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => '이 채팅 검색';

  @override
  String groupChatReplyingTo(Object name) {
    return '$name님에게 답장';
  }

  @override
  String get groupChatReplyingToYou => '나에게 답장';

  @override
  String get groupChatOpenTheCamera => '카메라 열기';

  @override
  String get groupChatMessage => '메시지';

  @override
  String get groupChatSupporter => '서포터';

  @override
  String get groupChatEdited => '수정됨';

  @override
  String get groupChatTapToRetry => '! 눌러서 다시 시도';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: '보냄 · $countString명 중 $haveString명 받음',
      zero: '보냄 · 가는 중',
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
      other: '보냄 · $countString명이 받지 못함',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => '답장';

  @override
  String get groupChatPin => '고정';

  @override
  String get groupChatUnsave => '저장 취소';

  @override
  String get groupChatForward => '전달';

  @override
  String get groupInfoGroup => '그룹';

  @override
  String get groupInfoRenameGroup => '그룹 이름 바꾸기';

  @override
  String get groupInfoRename => '이름 바꾸기';

  @override
  String get groupInfoNoContactsToAdd => '추가할 연락처가 없어요';

  @override
  String get groupInfoCouldNotAdd => '추가할 수 없어요';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloId님을 내보낼까요?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => '이 그룹의 메시지를 더 이상 받지 않게 돼요.';

  @override
  String get groupInfoResetLink => '링크 재설정';

  @override
  String get groupInfoResetTheRoomLink => '방 링크를 재설정할까요?';

  @override
  String get groupInfoResetLinkLine => '이전 링크는 더 이상 쓸 수 없어요. 방에 있는 사람은 그대로 남고 새 링크를 받아요.';

  @override
  String get groupInfoRemoveRoomLine => '방 링크가 있으면 다시 들어올 수 있어요. 못 들어오게 하려면 링크를 재설정하세요. 방에 남아 있는 사람은 새 링크를 받아요.';

  @override
  String get groupInfoRemoveAndResetLink => '내보내고 링크 재설정';

  @override
  String get groupInfoCouldNotResetLink => '링크를 재설정할 수 없어요';

  @override
  String get roomLinkNewLinkTheOld => '새 링크예요. 이전 링크는 더 이상 안 돼요.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '그룹에는 최대 $countString명까지 들어갈 수 있어요',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => '제거';

  @override
  String get groupInfoClearChat => '채팅을 비울까요?';

  @override
  String get groupInfoEveryMessageHereIs => '여기 있는 모든 메시지가 이 휴대폰에서 지워져요. 내 사본만 지워지고, 다른 멤버의 사본은 남아요.';

  @override
  String get groupInfoEveryMessageHereIsDesk => '여기 있는 모든 메시지가 이 컴퓨터에서 지워져요. 내 사본만 지워지고, 다른 멤버의 사본은 남아요.';

  @override
  String get groupInfoClear => '비우기';

  @override
  String get groupInfoChatCleared => '채팅을 비웠어요';

  @override
  String get groupInfoLeaveRoom => '방에서 나갈까요?';

  @override
  String get groupInfoLeaveGroup => '그룹에서 나갈까요?';

  @override
  String get groupInfoEverythingInItIs => '안에 있는 모든 것이 지금 이 휴대폰에서 완전히 지워지고, 여기서 쓴 키는 영영 사라져요.';

  @override
  String get groupInfoEverythingInItIsDesk => '안에 있는 모든 것이 지금 이 컴퓨터에서 완전히 지워지고, 여기서 쓴 키는 영영 사라져요.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return '$name에서 내보내졌어요';
  }

  @override
  String get groupInfoLeaveGroupLine => '메시지를 더 이상 받지 않고, 안에 있는 모든 것이 이 휴대폰에서 완전히 지워져요.';

  @override
  String get groupInfoLeaveGroupLineDesk => '메시지를 더 이상 받지 않고, 안에 있는 모든 것이 이 컴퓨터에서 완전히 지워져요.';

  @override
  String get groupInfoLeaveGroupAdmin => '메시지를 더 이상 받지 않고, 안에 있는 모든 것이 이 휴대폰에서 완전히 지워져요. 내가 관리자라서, 나가면 아무도 멤버를 바꾸거나 이름을 바꿀 수 없어요.';

  @override
  String get groupInfoLeaveGroupAdminDesk => '메시지를 더 이상 받지 않고, 안에 있는 모든 것이 이 컴퓨터에서 완전히 지워져요. 내가 관리자라서, 나가면 아무도 멤버를 바꾸거나 이름을 바꿀 수 없어요.';

  @override
  String get groupInfoLeaveRoomMaker => '안에 있는 모든 것이 지금 이 휴대폰에서 완전히 지워지고, 여기서 쓴 키는 영영 사라져요. 내가 만든 방이라서, 그 링크로는 더 이상 아무도 들어올 수 없어요.';

  @override
  String get groupInfoLeaveRoomMakerDesk => '안에 있는 모든 것이 지금 이 컴퓨터에서 완전히 지워지고, 여기서 쓴 키는 영영 사라져요. 내가 만든 방이라서, 그 링크로는 더 이상 아무도 들어올 수 없어요.';

  @override
  String get groupInfoLeave => '나가기';

  @override
  String get groupInfoGroupInfo => '그룹 정보';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $countString명',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => '관리자';

  @override
  String get groupInfoMembers2 => '멤버';

  @override
  String get groupInfoInvite => '초대';

  @override
  String get commonAdd => '추가';

  @override
  String get groupInfoYou => '나';

  @override
  String get groupInfoRemoveFromGroup => '그룹에서 내보내기';

  @override
  String get groupInfoWallpaper => '배경화면';

  @override
  String get groupInfoSharedMedia => '공유한 미디어';

  @override
  String get groupInfoLeaveRoom2 => '방 나가기';

  @override
  String get groupInfoLeaveGroup2 => '그룹 나가기';

  @override
  String get groupInfoAddMembers => '멤버 추가';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength명 추가';
  }

  @override
  String handleYouAre(Object h) {
    return '나는 @$h';
  }

  @override
  String get handlePublicHandle => '공개 사용자 이름';

  @override
  String get handleOptionalYourThreeWords => '선택 사항이에요. 어느 쪽이든 세 단어는 그대로 쓸 수 있어요.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => '나를 소개하는 한 줄 · 선택';

  @override
  String get handleClaiming => '등록 중…';

  @override
  String get handleClaimThisHandle => '이 사용자 이름 등록';

  @override
  String get handleAnyoneWithThisLink => '이 링크가 있는 사람은 누구나 나와 비공개 채팅을 시작할 수 있어요. 링크에는 내 초대만 들어 있고 다른 건 없어요.';

  @override
  String get handleLinkCopied => '링크 복사됨';

  @override
  String get handleDeleteThisHandle => '내 @name 없애기';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handle을 없앨까요?';
  }

  @override
  String get handleDeleteLine => 'Kryfo가 더 이상 보내지 않아요. 연락처의 휴대폰이 확인하면 그들이 붙인 이름이나 세 단어가 보여요.';

  @override
  String get handleDeleteYes => '내 @name 없애기';

  @override
  String get handleDeleting => '없애는 중…';

  @override
  String get handleChecking => '확인 중…';

  @override
  String get handleAvailable => '사용 가능';

  @override
  String get handleAlreadyTaken => '이미 사용 중';

  @override
  String get handleNameRule => '5~20자: a-z, 0-9, _';

  @override
  String get handleWhatAHandleDoes => '사용자 이름으로 할 수 있는 것';

  @override
  String get handleAnyoneWhoKnowsIt => '이 이름을 아는 사람은 누구나 나에게 메시지를 보내겠다고 요청할 수 있어요. 페이지에는 내 초대와 내가 쓴 한 줄만 있고 다른 건 없으며, 누가 봤는지 기록하지 않아요. 언제든 삭제할 수 있어요.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '이 휴대폰에서는 @$handle 이름이 내 것이 아니에요';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '이 컴퓨터에서는 @$handle 이름이 내 것이 아니에요';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return '등록처에는 다른 키로 등록돼 있어요. 아마 이 휴대폰이 복원 전에 쓰던 신원일 거예요. @$handle 이름을 추가하는 사람은 나에게 닿지 않아요. 여기서는 해제하거나 업데이트할 수 없어요. 다른 이름을 고르세요.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return '등록처에는 다른 키로 등록돼 있어요. 아마 이 컴퓨터가 복원 전에 쓰던 신원일 거예요. @$handle 이름을 추가하는 사람은 나에게 닿지 않아요. 여기서는 해제하거나 업데이트할 수 없어요. 다른 이름을 고르세요.';
  }

  @override
  String get handleForgetItOnThis => '이 휴대폰에서 잊기';

  @override
  String get handleForgetItOnThisDesk => '이 컴퓨터에서 잊기';

  @override
  String get homeAddAContact => '연락처 추가';

  @override
  String get commonSettings => '설정';

  @override
  String get homeYourKryfo => '내 Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday';
  }

  @override
  String get homeAnHour => '1시간';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString시간',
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
      other: '$countString분',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo가 오프라인이에요';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor가 $howLong 동안 연결되지 못했어요. 연결될 때까지 아무것도 오거나 나갈 수 없어요.';
  }

  @override
  String get homeReconnecting => '다시 연결 중';

  @override
  String get homeReconnect => '다시 연결';

  @override
  String get homeWhatIsWrong => '무엇이 문제인가요';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo가 15분마다 확인해요';

  @override
  String get homeYourPhoneKeepsStopping => '휴대폰이 Kryfo를 계속 멈춰요';

  @override
  String get homeItHasClosedKryfo => '오늘 휴대폰이 Kryfo를 세 번 닫아서, 메시지가 늦거나 기다려야 했어요. 정기 확인은 그래도 문제없어요. Kryfo가 계속 연결해 두는 대신 15분마다 깨어나요.';

  @override
  String get homeSwitchToCheckIns => '정기 확인으로 바꾸기';

  @override
  String get homeNotNow => '나중에';

  @override
  String get homeNotificationsAreOff => '알림이 꺼져 있어요';

  @override
  String get homeAndroidIsBlockingThem => 'Android가 알림을 막고 있어서, Kryfo가 닫혀 있는 동안에는 아무것도 알려 주지 못해요. 열면 메시지는 그대로 와요.';

  @override
  String get homeCouldnTOpenIt => '열 수 없어요. 휴대폰 설정에서 Kryfo를 찾아보세요';

  @override
  String get homeTurnThemOn => '켜기';

  @override
  String get homeLeaveThemOff => '꺼 두기';

  @override
  String get homeKeepWaiting => '계속 기다리기';

  @override
  String get homeFirstRunBridgeHint => '아직 연결 중인가요? VPN으로 한 번 연결하거나 브리지를 붙여넣으세요.';

  @override
  String get homeOffline => '오프라인';

  @override
  String get homeWaiting => '대기 중';

  @override
  String get homeNothingWaitingToSend => '보낼 대기 항목 없음';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString개 대기 중 · 다시 연결되면 보내요',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => '채팅이 여기에 표시돼요';

  @override
  String get homeScanTheirCodeSend => '상대의 코드를 스캔하거나, 링크를 보내거나, 받은 @사용자 이름을 입력하세요.';

  @override
  String get homeScanTheirCodeSendDesk => '상대에게 링크를 보내거나, 받은 @사용자 이름을 입력하세요.';

  @override
  String get homeAddSomeone => '사람 추가';

  @override
  String get homeArchived => '보관됨';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채팅 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => '그룹';

  @override
  String get homeRoom => '방';

  @override
  String get homeNew => '새로 만들기';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · 방 만료됨';
  }

  @override
  String get homeMentionedYou => '나를 언급함';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $countString명',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => '서포터';

  @override
  String get homeUnmute => '알림 켜기';

  @override
  String get homeMute => '알림 끄기';

  @override
  String get homeArchive => '보관';

  @override
  String get homeDeleteChat => '채팅 삭제';

  @override
  String get homeMessagesAndContactGone => '메시지와 연락처가 이 휴대폰에서 사라져요';

  @override
  String get homeMessagesAndContactGoneDesk => '메시지와 연락처가 이 컴퓨터에서 사라져요';

  @override
  String get homeDeleteThisChat => '이 채팅을 삭제할까요?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$c님과의 모든 메시지가 사라지고, 연락처에서도 빠져요. 이 휴대폰에서만 지워지고, 상대의 사본은 상대에게 남아요. 상대가 다시 메시지를 보내면 요청으로 들어와요.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$c님과의 모든 메시지가 사라지고, 연락처에서도 빠져요. 이 컴퓨터에서만 지워지고, 상대의 사본은 상대에게 남아요. 상대가 다시 메시지를 보내면 요청으로 들어와요.';
  }

  @override
  String get homeQueued => '대기 중';

  @override
  String get homeBlocked => '차단됨';

  @override
  String get homeRoomInvite => '방 초대';

  @override
  String get homeNow => '지금';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes분 전';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours시간 전';
  }

  @override
  String get homeYesterday => '어제';

  @override
  String homeD(Object inDays) {
    return '$inDays일 전';
  }

  @override
  String get homeNoteToSelf => '나에게 쓰는 메모';

  @override
  String get homeOnlyOnThisPhone => '이 휴대폰에만';

  @override
  String get homeOnlyOnThisPhoneDesk => '이 컴퓨터에만';

  @override
  String get homeSaved => '저장됨';

  @override
  String get homeKeptFromEveryChat => '모든 채팅에서 저장한 것';

  @override
  String get homeRequests => '요청';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명이 연락하고 싶어 해요',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b님은 받았지만 $c님에게는 연결할 수 없었어요';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c님은 받았지만 $b님에게는 연결할 수 없었어요';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b님과 $c님이 이제 서로의 명함을 가지고 있어요';
  }

  @override
  String get introduceCouldNotReachEither => '두 사람 모두에게 연결할 수 없었어요. 나중에 다시 시도하세요';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerName님을 소개할 사람…';
  }

  @override
  String get introduceBothOfThemGet => '두 사람 모두 서로의 명함을 받아요. 내가 상대에게 붙인 이름은 누구에게도 보이지 않아요.';

  @override
  String get introduceNoOneElseTo => '아직 소개할 사람이 없어요. 먼저 다른 연락처를 추가하세요.';

  @override
  String get introduceANoteLikeMy => '메모, 예: “내 사촌” (선택)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '이번 주 소개 $maxString번 중 $leftString번 남음',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return '남은 소개가 없어요. 다음 소개는 $refillPhrase 가능해요';
  }

  @override
  String get introduceIntroduce => '소개';

  @override
  String get keyVerificationSafetyNumber => '안전 번호';

  @override
  String get keyVerificationNewNumber => '이 화면이 열려 있는 동안 상대의 보안 코드가 바뀌었어요. 이게 새 번호예요. 다시 비교하세요.';

  @override
  String get keyVerificationKeyMoved => '상대의 보안 코드가 방금 바뀌었어요. 새 번호를 비교하세요.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return '아직 $peerName님의 키가 없어요. 상대가 나에게 메시지를 보내면 여기에 번호가 표시돼요.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return '$peerName님과의 번호';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return '12개 묶음 전부를 $peerName님과 직접 만나거나 믿을 수 있는 통화로 비교하세요. 모든 묶음이 같으면 중간에 아무도 없고, 메시지는 두 사람만의 것이에요.';
  }

  @override
  String get keyVerificationOtherChannel => '글로 비교해도 돼요. 이메일이나 다른 메신저처럼 Kryfo가 아닌 경로로 보내세요.';

  @override
  String get keyVerificationVerified => '확인됨';

  @override
  String get keyVerificationMarkAsVerified => '확인됨으로 표시';

  @override
  String get lockFileThatPasswordDoesNot => '그 비밀번호로는 열리지 않아요.';

  @override
  String get lockFileThisFileIsDamaged => '이 파일은 손상됐어요.';

  @override
  String get lockFileThisFileWasLocked => '이 파일은 비밀번호가 아니라 키로 잠겨 있어요.';

  @override
  String get lockFileThisIsNotA => '잠긴 파일이 아니에요.';

  @override
  String get lockFileNotEnoughFreeMemory => '지금은 여유 메모리가 부족해요.';

  @override
  String get lockFileStopped => '중지했어요.';

  @override
  String get lockFileItNeedsAPassword => '비밀번호가 필요해요.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo가 파일을 읽거나 쓸 수 없었어요.';

  @override
  String get lockFileCheckCapitalsAndSpaces => '대소문자와 띄어쓰기를 확인하세요. 아무도 재설정할 수 없어요.';

  @override
  String get lockFileItMayHaveBeen => '오는 도중에 잘렸을 수 있어요. 다시 보내 달라고 하세요. 아무것도 저장하지 않았어요.';

  @override
  String get lockFileItOpensWithThe => '이 파일은 받는 사람의 키 파일로, 컴퓨터의 age 도구에서 열어요. Kryfo는 비밀번호로 잠긴 종류를 열어요.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo는 age로 잠근 파일을 열 수 있어요. 보통 .age로 끝나요.';

  @override
  String get lockFileCloseAFewApps => '앱 몇 개를 닫고 다시 시도하세요. 비밀번호 확인에 잠깐 수백 MB가 필요해요.';

  @override
  String get lockFileNothingWasSaved => '아무것도 저장하지 않았어요.';

  @override
  String get lockFileTypeOneOrLet => '직접 입력하거나, Kryfo가 네 단어를 제안하게 하세요.';

  @override
  String get lockFileTheAppThatHolds => '파일이 있는 앱이 다시 가져갔을 수 있어요. 다시 선택하세요.';

  @override
  String get lockFileHidePassword => '비밀번호 숨기기';

  @override
  String get lockFileShowPassword => '비밀번호 보기';

  @override
  String get lockFileChangeFile => '파일 바꾸기';

  @override
  String get lockFileChange => '바꾸기';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => '모든 것이 이 휴대폰 안에 남아요.';

  @override
  String get lockFileEverythingStaysOnThisDesk => '모든 것이 이 컴퓨터 안에 남아요.';

  @override
  String get lockFileCouldNotMakeOne => '만들 수 없었어요. 직접 입력하세요.';

  @override
  String get lockFileWriteItDownBefore => '파일을 잠그기 전에 적어 두세요';

  @override
  String get lockFileNoAppOnThis => '이 휴대폰에서 파일을 받은 앱이 없어요.';

  @override
  String get linkNoAppOpens => '이 휴대폰에는 이 링크를 여는 앱이 없어요.';

  @override
  String get linkNoAppOpensDesk => '이 컴퓨터에는 이 링크를 여는 앱이 없어요.';

  @override
  String get placeStubLocation => '위치';

  @override
  String get lockFileSaved => '저장됨';

  @override
  String get lockFileCouldNotSaveIt => '거기에 저장할 수 없어요. 다른 폴더를 골라 보세요.';

  @override
  String get lockFileLocked => '잠김';

  @override
  String get lockFileLockAFile => '파일 잠그기';

  @override
  String get lockFileMixingThePassword => '비밀번호 처리 중';

  @override
  String get lockFileLocking => '잠그는 중';

  @override
  String get lockFileSaveToFiles => '‘파일’에 저장';

  @override
  String get lockFileSaveToFilesDesk => '파일 저장';

  @override
  String get lockFileLockFile => '파일 잠그기';

  @override
  String get lockFileOnePassword => '비밀번호 하나.';

  @override
  String get lockFileNothingElseOpensIt => '다른 건 열 수 없어요.';

  @override
  String get lockFileFile => '파일';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · ‘파일’에서';
  }

  @override
  String get lockFileFromFiles2 => '‘파일’에서';

  @override
  String get lockFilePassword => '비밀번호';

  @override
  String get lockFileSuggestFourWords => '네 단어 추천';

  @override
  String get lockFileTypeItAgain => '한 번 더 입력';

  @override
  String get lockFileTheTwoDoNot => '두 입력이 아직 달라요.';

  @override
  String get lockFileHideTheFileName => '파일 이름 숨기기';

  @override
  String lockFileItWillBeCalled(Object name) {
    return '파일 이름은 “$name”이 돼요. 어떤 파일인지 상대에게 알려 주세요.';
  }

  @override
  String get lockFileTheNameAloneCan => '이름만으로도 안에 뭐가 있는지 드러날 수 있어요.';

  @override
  String get lockFileAnyoneWithThePassword => '비밀번호를 아는 사람은 누구나 Kryfo에서, 또는 무료 도구 age가 있는 어떤 컴퓨터에서든 열 수 있어요. 비밀번호를 잊으면 파일은 영영 열 수 없어요. 아무도 재설정할 수 없어요.';

  @override
  String get lockFileLocked2 => '잠겼어요.';

  @override
  String get lockFileOnlyThePasswordOpens => '비밀번호로만 열 수 있어요.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · 이메일로 보내거나 USB에 담아도 안전해요';
  }

  @override
  String get lockFileNoKryfoOnThe => '상대에게 Kryfo가 없나요? 컴퓨터에서:';

  @override
  String get lockFileItAsksForThe => '비밀번호를 물어봐요. age는 age-encryption.org에서 무료로 받을 수 있어요';

  @override
  String lockTooManyTriesS(Object lockState) {
    return '시도 횟수 초과 · $lockState초';
  }

  @override
  String get lockNotIt => '아니에요';

  @override
  String get lockYourPin => '내 PIN';

  @override
  String get lockUseFingerprint => '지문 사용';

  @override
  String get lockSetupUnlockWithFingerprint => '지문으로 잠금 해제할까요?';

  @override
  String get lockSetupThePinStillWorks => 'PIN은 언제든 그대로 쓸 수 있어요. 지문은 더 빠를 뿐이에요.';

  @override
  String get lockSetupUseFingerprint => '지문 사용';

  @override
  String get lockSetupTurningOn => '켜는 중…';

  @override
  String get lockSetupPinOnly => 'PIN만';

  @override
  String get lockSetupOnceMore => '한 번 더';

  @override
  String get lockSetupSetAPin => 'PIN 설정';

  @override
  String get lockSetupThoseWereDifferentFrom => '서로 달라요. 처음부터 다시 해요.';

  @override
  String get lockSetupTheSameFourDigits => '같은 숫자를 한 번 더';

  @override
  String get lockSetupFourDigitsAnythingYou => '네 자리 이상, 기억할 수 있는 숫자로';

  @override
  String get modesFast => '빠름';

  @override
  String get modesNotChanged => '모드가 바뀌지 않았어요. 다시 시도해 주세요.';

  @override
  String get modesSwitching => '바꾸는 중…';

  @override
  String get modesSpeed => '속도';

  @override
  String get modesPrivacy => '와 프라이버시';

  @override
  String get movedWipeThisPhone => '이 휴대폰에서 Kryfo를 완전히 지울까요?';

  @override
  String get movedWipeThisPhoneDesk => '이 컴퓨터에서 Kryfo를 완전히 지울까요?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Kryfo가 여기 가진 모든 것이 사라져요: 메시지, 연락처, 키. 다른 기기에는 전부 남아 있어요. 되돌릴 수 없어요.';

  @override
  String get movedWipeIt => '완전히 지우기';

  @override
  String get movedNotMovingAfterAll => '옮기지 않기로 했나요?';

  @override
  String get movedOnlyDoThisIf => '백업을 어디에서도 가져온 적이 없을 때만 하세요. 가져온 적이 있다면 지금 두 기기가 한 신원을 가지고 있어서, 양쪽 모두에서 메시지가 사라지기 시작해요.';

  @override
  String get movedIMStayingHere => '여기 남을래요';

  @override
  String get movedStayingHere => '여기 남기';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo가 이제 닫혀요. 아이콘을 탭하면 $myId(으)로 다시 열려요.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo가 이제 닫혀요. 다시 실행하면 $myId(으)로 열려요.';
  }

  @override
  String get movedReopenKryfo => 'Kryfo 다시 열기';

  @override
  String get movedThisKryfoHasMoved => '이 Kryfo는 옮겨졌어요';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId은(는) 이제 다른 기기에 있어요. 이 휴대폰에서 여기 있던 내용은 계속 볼 수 있지만, 새로운 건 아무것도 도착하지 않고 여기서 보내는 건 아무에게도 닿지 않아요.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId은(는) 이제 다른 기기에 있어요. 이 컴퓨터에서 여기 있던 내용은 계속 볼 수 있지만, 새로운 건 아무것도 도착하지 않고 여기서 보내는 건 아무에게도 닿지 않아요.';
  }

  @override
  String get movedKeepItToRead => '읽기용으로 두기';

  @override
  String get movedWipeThisPhone2 => '이 휴대폰에서 Kryfo 완전 삭제';

  @override
  String get movedWipeThisPhone2Desk => '이 컴퓨터에서 Kryfo 완전 삭제';

  @override
  String get movedIMNotMoving => '옮기지 않을래요';

  @override
  String get myKryfoAHandleIs3 => '사용자 이름은 영문자, 숫자 또는 _ 3~20자예요';

  @override
  String get myKryfoInviteCopiedClearsIn => '초대 복사됨 · 60초 후 지워져요';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Kryfo에서 나를 추가해 줘';

  @override
  String get myKryfoAddSomeone => '연락처 추가';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo는 내 연락처를 훑어보지 않아요. 그게 핵심이에요.';

  @override
  String get myKryfoIfThisLinkEnds => '이 링크가 원치 않는 곳에 퍼졌다면 설정에서 재설정하세요. 그러면 링크를 가진 모든 사람이 새 링크를 받아야 해요.';

  @override
  String get myKryfoWayQr => 'QR 코드 보여주기';

  @override
  String get myKryfoWayQrLine => '함께 있을 때 가장 좋아요';

  @override
  String get myKryfoWayCode => '코드 읽어 주기';

  @override
  String get myKryfoWayCodeLine => '여덟 자리, 10분';

  @override
  String get myKryfoWayLink => '링크 보내기';

  @override
  String get myKryfoWayLinkLine => '어떤 메신저로든';

  @override
  String get myKryfoWayIntro => '소개받기';

  @override
  String get myKryfoWayIntroLine => '둘 다 아는 친구';

  @override
  String get myKryfoWayName => '상대의 @이름 입력';

  @override
  String get myKryfoWayNameLine => '상대가 이름을 등록했다면 돼요';

  @override
  String get myKryfoMakeACode => '코드 만들기';

  @override
  String get myKryfoAlreadyShareAFriend => 'Kryfo에 함께 아는 친구가 있나요? 그 친구가 채팅에서 두 사람을 소개해 주면 요청 단계를 건너뛸 수 있어요.';

  @override
  String get myKryfoHandleCopied => '사용자 이름 복사됨';

  @override
  String get myKryfoPointYourPhonesAt => '휴대폰을 서로 마주 대세요. 서버를 전혀 거치지 않아요.';

  @override
  String get myKryfoPointYourPhonesAtDesk => '상대가 휴대폰으로 이 코드를 스캔해요. 서버를 전혀 거치지 않아요.';

  @override
  String get myKryfoScanTheirsInstead => '상대 코드 스캔하기';

  @override
  String get myKryfoTheyReadYouA => '상대가 코드를 읽어 줘요';

  @override
  String get myKryfoYourLinkAppearsOnce => '연결되면 내 링크가 나타나요';

  @override
  String get myKryfoTheLinkCarriesYour => '링크에는 내 세 단어, 내 주소, 채팅을 시작하는 키가 담겨 있어요. 설정에서 재설정할 때까지 계속 쓸 수 있어요.';

  @override
  String get myKryfoSendTheLink => '링크 보내기';

  @override
  String get myKryfoAsACard => '카드로';

  @override
  String get myKryfoAnImageWithThe => 'QR이 담긴 이미지';

  @override
  String get myKryfoAsAFile => '파일로';

  @override
  String get myKryfoContactFile => '연락처 파일';

  @override
  String get myKryfoTheLookupAsksFor => '찾기는 그 이름 하나만 보내고 나에 대해서는 아무것도 보내지 않아요. 상대에게 보내는 첫 메시지는 그래도 요청으로 도착해요.';

  @override
  String get myKryfoLooking => '찾는 중…';

  @override
  String get myKryfoFindThem => '찾기';

  @override
  String get myKryfoYourAddressAppearsOnce => '연결되면 내 주소가 나타나요';

  @override
  String get myKryfoAPublicHandle => '공개 사용자 이름';

  @override
  String get myKryfoPutItInA => '소개글에 적어 두세요. 이 이름을 아는 사람은 누구나 나를 찾을 수 있어요.';

  @override
  String get myKryfoANamePeopleCan => '사람들이 나를 찾을 수 있는 이름이에요. 등록하기 전에는 꺼져 있어요.';

  @override
  String get newGroupCouldNotCreate => '만들 수 없어요';

  @override
  String get newGroupNewGroup => '새 그룹';

  @override
  String get newGroupCreating => '만드는 중…';

  @override
  String get newGroupCreate => '만들기';

  @override
  String get newGroupGroupName => '그룹 이름';

  @override
  String get newGroupMembers => '멤버';

  @override
  String get newGroupPickAtLeastOne => '한 명 이상 고르세요';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => '그룹을 만들기 전에 연락처를 한 명 이상 먼저 추가하세요.';

  @override
  String get newGroupNeedsContacts => '그룹은 내 연락처로 만들어요';

  @override
  String get newGroupAddSomeoneFirst => '먼저 연락처를 추가하세요. 방은 연락처가 없어도 돼요: 링크가 있는 사람은 누구나 들어올 수 있어요.';

  @override
  String get notesDeleteThisNote => '이 메모를 삭제할까요?';

  @override
  String get notesHoldHint => '메모를 길게 누르면 복사하거나 삭제할 수 있어요.';

  @override
  String get notesMenu => '메모 메뉴';

  @override
  String get notesDeleteAll => '모든 메모 삭제';

  @override
  String get notesDeleteAllTitle => '모든 메모를 삭제할까요?';

  @override
  String get notesDeleteAllLine => '이 휴대폰의 모든 메모가 영영 사라져요.';

  @override
  String get notesDeleteAllLineDesk => '이 컴퓨터의 모든 메모가 영영 사라져요.';

  @override
  String get notesDeleteAllYes => '모두 삭제';

  @override
  String get notesThisWeek => '이번 주';

  @override
  String get notesShowMore => '더 보기';

  @override
  String get notesShowLess => '접기';

  @override
  String get notesGoneFromThisPhone => '이 휴대폰에서 영영 사라져요.';

  @override
  String get notesGoneFromThisPhoneDesk => '이 컴퓨터에서 영영 사라져요.';

  @override
  String get notesNoteToSelf => '나에게 쓰는 메모';

  @override
  String get notesOnlyOnThisPhone => '이 휴대폰에만';

  @override
  String get notesOnlyOnThisPhoneDesk => '이 컴퓨터에만';

  @override
  String get notesAQuietPlace => '조용한 공간';

  @override
  String get notesJotAnythingDownIt => '무엇이든 적어 두세요. 이 휴대폰에만 머물고 절대 밖으로 나가지 않아요.';

  @override
  String get notesJotAnythingDownItDesk => '무엇이든 적어 두세요. 이 컴퓨터에만 머물고 절대 밖으로 나가지 않아요.';

  @override
  String get notesJotSomethingDown => '뭔가 적어 보세요…';

  @override
  String get notesExportNotes => '메모 내보내기';

  @override
  String get notesExport => '내보내기';

  @override
  String get notesExportWorking => '내보내는 중…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메모 $countString개, 오래된 것부터.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => '사진과 음성 메모는 함께 zip에 담겨요.';

  @override
  String get notesExportText => '일반 텍스트';

  @override
  String get notesExportTextLine => '어디서나 열리는 .txt 파일';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => '제목이 있는 .md 파일, 메모 앱용';

  @override
  String get notesExportLock => '암호 문구로 잠그기';

  @override
  String get notesExportLockLine => '도구에서 ‘잠긴 파일 열기’로 열거나, 컴퓨터에서 age로 여세요';

  @override
  String get notesExportPlainTitle => '암호 문구 없이 내보낼까요?';

  @override
  String get notesExportPlainLine => '이 파일을 받은 사람은 누구나 읽을 수 있어요.';

  @override
  String get notesExportPlainYes => '암호 문구 없이 내보내기';

  @override
  String get notesExportKeepLock => '암호 문구 유지';

  @override
  String get notesExportNotSaved => '메모가 저장되지 않았어요. 파일은 아직 여기 있어요.';

  @override
  String get notesExportGone => 'Kryfo가 잠기면서 파일이 지워졌어요. 다시 내보내면 새 파일을 만들어요.';

  @override
  String get notesExportHoldsInstaller => '이 내보내기에는 앱 설치 파일이 들어 있어서 공유할 수 없어요. 대신 휴대폰에 저장하세요.';

  @override
  String get notesExportHoldsInstallerDesk => '이 내보내기에는 앱 설치 파일이 들어 있어서 공유할 수 없어요. 대신 이 컴퓨터에 저장하세요.';

  @override
  String get notesExportSaved => '메모 저장됨';

  @override
  String notesExportSavedIn(String place) {
    return '메모를 $place에 저장했어요';
  }

  @override
  String get notesExportSavedUnchecked => '메모를 저장했지만 Kryfo가 사본을 확인하지 못했어요';

  @override
  String get notesExportFailed => '메모를 내보내지 못했어요. 아무것도 저장되지 않았어요.';

  @override
  String get notesExportTooLarge => '너무 커서 내보낼 수 없어요. 사진과 음성 메모가 4 GB 이상이에요.';

  @override
  String get notesExportSubject => 'Kryfo 메모';

  @override
  String get onboardingPrivateByDefault => '기본이 비공개';

  @override
  String get onboardingPrivateMessaging => '비공개 메시지,\n*숨은 조건 없이*.';

  @override
  String get onboardingYourNameIsThree => '*내 이름은 세 단어.*\n전화번호도, 이메일도, 주소록도 필요 없어요.';

  @override
  String get onboardingNobodyGetsInUnless => '*내가 허락해야만 들어올 수 있어요.*\n공개 @이름이 없으면 아무도 나를 찾을 수 없어요.\n모르는 사람은 노크만 할 수 있어요.';

  @override
  String get onboardingTheFirstConnectionTakes => '*첫 연결은 1분쯤 걸려요.*\nKryfo가 먼저 비공개 경로를 만들어요. 그다음엔 빨라요.';

  @override
  String get onboardingBegin => '시작하기';

  @override
  String get onboardingHaveABackupRestore => '백업이 있나요? 복원 →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo는 오픈 소스예요';

  @override
  String get onboardingYourKryfoId => '내 이름';

  @override
  String get onboardingGeneratedFromAKey => '이 휴대폰에만 있는 키로 만들었어요.\n*이 단어는 다른 누구에게도 없어요.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => '이 컴퓨터에만 있는 키로 만들었어요.\n*이 단어는 다른 누구에게도 없어요.*';

  @override
  String get onboardingTryAnother => '다른 걸로';

  @override
  String get onboardingUseThisName => '이 이름 쓰기 →';

  @override
  String get onboardingThreeWords => '세 단어. *오직 나만의 것.*';

  @override
  String get onboardingContinue => '계속 →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo는 무엇이든 보내기 전에 비공개 경로를 먼저 만들어요. 오프라인일 때는 메시지가 기다렸다가 돌아오면 도착해요.';

  @override
  String get onboardingYourIdentityLivesOn => '내 신원은 이 휴대폰에 있어요.\n준비되면 설정에서 백업하세요.';

  @override
  String get onboardingYourIdentityLivesOnDesk => '내 신원은 이 컴퓨터에 있어요.\n준비되면 설정에서 백업하세요.';

  @override
  String get onboardingSilentAndAtThe => '무음, 알림창 맨 아래에';

  @override
  String get onboardingItNeverBuzzesTurn => '절대 진동하지 않아요.\n끄면 Kryfo를 열 때까지 메시지가 기다려요.';

  @override
  String get onboardingGotIt => '알겠어요 →';

  @override
  String get onboardingEveryWayToAdd => '연락처를 추가하는 모든 방법';

  @override
  String get onboardingShowYourCodeSend => '내 코드를 보여주거나, 링크를 공유하거나, 상대의 @이름을 입력하세요.';

  @override
  String get onboardingScanTheirs => '상대 코드 스캔';

  @override
  String get onboardingPointTheCameraAt => '카메라를 상대의 코드에 대세요';

  @override
  String get onboardingNotNowAddPeople => '나중에 · 사람은 나중에 추가';

  @override
  String get openLockedOpened => '열림';

  @override
  String get openLockedOpenALockedFile => '잠긴 파일 열기';

  @override
  String get openLockedCheckingThePassword => '비밀번호 확인 중';

  @override
  String get openLockedOpening => '여는 중';

  @override
  String get openLockedFile => '파일';

  @override
  String get openLockedOpenFile => '파일 열기';

  @override
  String get openLockedTypeThePassword => '비밀번호를 입력하세요.';

  @override
  String get openLockedItOpensOnThis => '이 휴대폰에서 열려요.';

  @override
  String get openLockedItOpensOnThisDesk => '이 컴퓨터에서 열려요.';

  @override
  String get openLockedLockedFile => '잠긴 파일';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · ‘파일’에서';
  }

  @override
  String get openLockedFromFiles2 => '‘파일’에서';

  @override
  String get openLockedPassword => '비밀번호';

  @override
  String get openLockedThePasswordIsChecked => '비밀번호를 먼저 확인해요. 그다음에야 Kryfo가 열린 파일을 어디에 둘지 묻고, 파일은 곧장 그곳으로 가요.';

  @override
  String get openLockedOpened2 => '열렸어요.';

  @override
  String get openLockedSavedWhereYouChose => '고른 곳에 저장했어요.';

  @override
  String get pairCodePairingCode => '페어링 코드';

  @override
  String get pairCodeShowACode => '코드 보여주기';

  @override
  String get pairCodeEnterOne => '코드 입력';

  @override
  String get pairCodeLooking => '찾는 중…';

  @override
  String get pairCodeNothingThereYetTrying => '아직 없어요 · 다시 시도 중';

  @override
  String get pairCodeNothingAtThatCode => '그 코드에는 아무것도 없어요. 이미 사라졌거나 상대가 아직 공유하지 않았을 수 있어요.';

  @override
  String get pairCodeUnreached => '릴레이에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get pairCodeFailed => '잘 안 됐어요. 다시 시도해 주세요.';

  @override
  String get pairCodeAddThem => '추가하기';

  @override
  String get pairCodeKeyNumber => '키 번호';

  @override
  String get pairCodeNotAdded => '추가하지 않았어요. 상대에게 새 코드를 부탁하세요.';

  @override
  String get pairCodeEightDigits => '여덟 자리 숫자';

  @override
  String get pairCodeTypeTheEightDigits => '상대가 읽어 준 여덟 자리 숫자를 입력하세요.';

  @override
  String get pairCodeOldCode => '이전 버전 Kryfo의 코드예요. 두 휴대폰 모두 Kryfo 0.6 이상이 필요해요.';

  @override
  String get pairCodeOldCodeDesk => '이전 버전 Kryfo의 코드예요. 두 기기 모두 Kryfo 0.6 이상이 필요해요.';

  @override
  String get pairCodeBothNeed06 => '두 휴대폰 모두 Kryfo 0.6 이상이 필요해요.';

  @override
  String get pairCodeBothNeed06Desk => '두 기기 모두 Kryfo 0.6 이상이 필요해요.';

  @override
  String get pairCodeWaitingForThem => '상대를 기다리는 중…';

  @override
  String get pairCodeStillWaiting => '아직 기다리는 중이에요. 상대 화면에 잘못된 코드가 입력됐다고 나오면 숫자를 함께 확인하세요.';

  @override
  String get pairCodeUnanswered => '응답이 없었어요. 상대와 코드를 확인하고 다시 입력하세요.';

  @override
  String get pairCodeTooManyTries => '이 코드는 세 번 시도됐어요. 상대에게 새 코드를 부탁하세요.';

  @override
  String get pairCodeRanOut => '코드 시간이 끝났어요. 상대에게 새 코드를 부탁하세요.';

  @override
  String get pairCodeMatched => '코드가 맞아요. 서로 추가할까요?';

  @override
  String get pairCodeNotThem => '그 사람이 아님';

  @override
  String get pairCodePanelReadEightDigitsOut => '여덟 자리 숫자를 소리 내어 읽어 주면 서로 추가돼요. 다른 건 주고받을 필요가 없어요.';

  @override
  String get pairCodePanelOrMakeACode => '또는 읽어 줄 코드 만들기';

  @override
  String get pairCodePanelTheyOpenKryfoEight => '상대가 Kryfo를 열고 추가를 탭한 뒤 페어링 코드를 골라 이 여덟 자리 숫자를 입력해요. 다음 사람에게는 새 코드를 만드세요.';

  @override
  String get pairCodePanelWrongTyped => '잘못된 코드가 입력됐어요. 천천히 다시 읽어 주세요.';

  @override
  String get pairCodePanelThreeWrong => '잘못된 코드가 세 번 입력돼서 이 코드는 멈췄어요. 새 코드를 만드세요.';

  @override
  String get pairCodePanelNotAdded => '추가하지 않았어요. 상대가 준비되면 새 코드를 만드세요.';

  @override
  String get panicSetupThoseWereDifferentFrom => '서로 달라요. 처음부터 다시 해요.';

  @override
  String get panicSetupOnceMore => '한 번 더';

  @override
  String get panicSetupTheSameFourDigits => '같은 숫자를 한 번 더';

  @override
  String get photoKnowsEverythingInside => '안에 든 모든 것';

  @override
  String get photoKnowsVideo => '동영상';

  @override
  String get photoKnowsPhoto => '사진';

  @override
  String get photoKnowsVideoCleaner => '동영상 정리';

  @override
  String get photoKnowsPhotoCleaner => '사진 정리';

  @override
  String get photoKnowsRemoveAllOfIt => '모두 제거';

  @override
  String get photoKnowsKeepItAsIt => '그대로 두기';

  @override
  String get photoKnowsReadingTheFile => '파일 읽는 중';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => '모든 것이 이 휴대폰 안에 남아요.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => '모든 것이 이 컴퓨터 안에 남아요.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return '핀이 꽂힌 지도. $place';
  }

  @override
  String get photoKnowsDrawnOffline => '오프라인으로 그림';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. 모두 보기';
  }

  @override
  String get pinsAppLock => '앱 잠금';

  @override
  String get pinsYourPin => '내 PIN';

  @override
  String get commonOn => '켬';

  @override
  String get commonOff => '끔';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfo를 열어요. 앱이 앞으로 나올 때마다 물어봐요.';

  @override
  String get pinsChangePin => 'PIN 변경';

  @override
  String get pinsSetAPin => 'PIN 설정';

  @override
  String get pinsTurnOff => '끄기';

  @override
  String get pinsTurnOffTheApp => '앱 잠금을 끌까요?';

  @override
  String get pinsThePinGoesAnd => 'PIN이 없어지고, 삭제 PIN과 숨긴 채팅도 함께 없어져요. 내 휴대폰을 든 사람은 누구나 나로서 Kryfo를 열 수 있어요.';

  @override
  String get pinsThePinGoesAndDesk => 'PIN이 없어지고, 삭제 PIN과 숨긴 채팅도 함께 없어져요. 내 컴퓨터 앞에 앉은 사람은 누구나 나로서 Kryfo를 열 수 있어요.';

  @override
  String get pinsUnlockWithFingerprint => '지문으로 잠금 해제';

  @override
  String get pinsFingerOpensDecoy => '위장 PIN이 설정된 동안은 꺼져 있어요: 지문은 위장만 열어요.';

  @override
  String get pinsWipePin => '삭제 PIN';

  @override
  String get pinsNeedsAPinFirst => '먼저 PIN이 필요해요';

  @override
  String get pinsSet => '설정됨';

  @override
  String get pinsChangeWipePin => '삭제 PIN 변경';

  @override
  String get pinsRemove => '제거';

  @override
  String get pinsRemoveTheWipePin => '삭제 PIN을 제거할까요?';

  @override
  String get pinsTheLockScreenKeeps => '잠금 화면은 내 PIN을 그대로 써요. 삭제 PIN은 더 이상 아무 일도 하지 않아요.';

  @override
  String profileCopied(Object what) {
    return '$what 복사됨';
  }

  @override
  String get profileProfile => '프로필';

  @override
  String get profileKryfoId => '내 이름';

  @override
  String get profileOnionAddress => 'Onion 주소';

  @override
  String get profileSupporterBadge => '서포터 배지';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '서포터가 되어 주셨어요. 고마워요.',
        'patron': '후원자가 되어 주셨어요. 고마워요.',
        'guardian': '수호자가 되어 주셨어요. 고마워요.',
        'other': '서포터가 되어 주셨어요. 고마워요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => '내 배지 보이기';

  @override
  String get profileOnMyOwnScreens => '내 화면에서';

  @override
  String get profileLetContactsSeeIt => '연락처에게 보이기';

  @override
  String get profileOffByDefault => '기본은 꺼짐';

  @override
  String get profileShareConnect => '공유하고 추가하기';

  @override
  String get profileMyKryfoCode => '내 Kryfo 코드';

  @override
  String get profileAddContact => '연락처 추가';

  @override
  String get profileGiveAgain => '다시 후원하기';

  @override
  String get profileSupportKryfo => 'Kryfo 후원';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo는 사람들의 후원으로 운영돼요';

  @override
  String get profileKeepKryfoIndependent => 'Kryfo를 독립적으로 지켜 주세요';

  @override
  String get qrLink => '링크';

  @override
  String get qrYourLinkAsTyped => '입력한 링크 그대로 · 추적 리디렉션 없음';

  @override
  String get qrText => '텍스트';

  @override
  String get qrStaysInTheCode => '코드 안에만 담겨요 · 어떤 서버도 보관하지 않아요';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => '이 휴대폰에서 만들었어요 · 어떤 웹사이트도 비밀번호를 보지 않았어요';

  @override
  String get qrMadeOnThisPhoneDesk => '이 컴퓨터에서 만들었어요 · 어떤 웹사이트도 비밀번호를 보지 않았어요';

  @override
  String get qrNetworkName => '네트워크 이름';

  @override
  String get qrPassword => '비밀번호';

  @override
  String get qrContact => '연락처';

  @override
  String get qrOnlyWhatYouType => '입력한 내용만 · 연락처에서는 아무것도 가져오지 않아요';

  @override
  String get qrName => '이름';

  @override
  String get qrPhone => '전화';

  @override
  String get qrEmail => '이메일';

  @override
  String get qrOpensTheirMailApp => '상대의 메일 앱을 열어요 · 여기서는 아무것도 보내지 않아요';

  @override
  String get qrTo => '받는 사람';

  @override
  String get qrSubject => '제목';

  @override
  String get qrANumberNothingElse => '번호만 · 다른 건 없음';

  @override
  String get qrNumber => '번호';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => '상대의 메시지 앱을 열어요 · 여기서는 아무것도 보내지 않아요';

  @override
  String get qrMessage => '메시지';

  @override
  String get qrLocation => '위치';

  @override
  String get qrCoordinatesOnlyNoMap => '좌표만 · 지도 서비스에 묻지 않아요';

  @override
  String get qrLatitude => '위도';

  @override
  String get qrLongitude => '경도';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => '주소와 금액 · 중간에 결제 사이트 없음';

  @override
  String get qrAddress => '주소';

  @override
  String get qrAmountInBtc => '금액(BTC)';

  @override
  String get qrInk => '잉크';

  @override
  String get qrAmber => '호박색';

  @override
  String get qrViolet => '바이올렛';

  @override
  String get qrCouldNotDrawThe => '이미지를 만들 수 없어요.';

  @override
  String get qrSavedToYourGallery => '갤러리에 저장했어요';

  @override
  String get qrCouldNotSaveIt => '저장할 수 없어요. 휴대폰에 공간이 있는지 확인하세요.';

  @override
  String get qrCouldNotSaveItDesk => '저장할 수 없어요. 컴퓨터에 공간이 있는지 확인하세요.';

  @override
  String get qrNoAppOnThis => '이 휴대폰에서 이미지를 받은 앱이 없어요.';

  @override
  String get qrTooMuchForOne => '코드 하나에 담기엔 너무 많아요. 줄여 주세요.';

  @override
  String get qrThisIsALot => '코드 하나에 담기엔 많은 편이에요. 오래된 카메라는 못 읽을 수 있어요.';

  @override
  String get qrPrivateQrCode => '비공개 QR 코드';

  @override
  String get qrColour => '색상';

  @override
  String get qrCopiedItLeavesThe => '복사됨. 1분 뒤 클립보드에서 지워져요';

  @override
  String get qrSecurity => '보안';

  @override
  String get qrNone => '없음';

  @override
  String get qrSaveImage => '이미지 저장';

  @override
  String qrColour2(Object name) {
    return '$name 색';
  }

  @override
  String get qrTypeBelowAndThe => '아래에 입력하면\n코드가 저절로 그려져요';

  @override
  String get qrQrCode => 'QR 코드';

  @override
  String get qrHidePassword => '비밀번호 숨기기';

  @override
  String get qrShowPassword => '비밀번호 보기';

  @override
  String get qrCopyPassword => '비밀번호 복사';

  @override
  String get requestsSentAnAttachment => '첨부 파일을 보냈어요';

  @override
  String get requestsWantsToConnect => '연결하고 싶어 해요';

  @override
  String get requestsAccepted => '수락됨';

  @override
  String get requestsDeclinedNotKept => '거절했습니다. 이 사람의 새 메시지는 보관되지 않습니다.';

  @override
  String requestsBlock(Object id) {
    return '$id님을 차단할까요?';
  }

  @override
  String get requestsNothingMoreFromThem => '이 사람에게서는 더 이상 아무것도 오지 않아요. 요청과 그 메시지는 지워져요.';

  @override
  String get requestsRequests => '요청';

  @override
  String get requestsNoRequests => '요청 없음';

  @override
  String get requestsMessagesFromPeopleYou => '추가하지 않은 사람의 메시지는 먼저 여기에 표시돼요.';

  @override
  String get commonAccept => '수락';

  @override
  String get requestsDecline => '거절';

  @override
  String get restoreThatFileIsNot => '그 파일은 Kryfo 백업이 아니에요';

  @override
  String get restoreThisFileIsDamaged => '이 파일은 손상돼서 읽을 수 없어요';

  @override
  String get restoreTypeThePassphraseThe => '파일을 만들 때 쓴 암호 문구를 입력하세요';

  @override
  String get restoreReplaceTheAccountOn => '이 휴대폰의 계정을 바꿀까요?';

  @override
  String get restoreReplaceTheAccountOnDesk => '이 컴퓨터의 계정을 바꿀까요?';

  @override
  String get restoreWhatIsHereNow => '지금 여기 있는 것, 즉 신원과 연락처, 메시지는 사라지고 파일의 내용으로 바뀌어요. 되돌릴 수 없어요.';

  @override
  String get restoreReplaceIt => '바꾸기';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine 이름을 해제할 수 없었어요';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return '등록처가 응답하지 않았어요. 계속하면 @$mine 이름은 이 휴대폰이 곧 잃게 될 신원을 계속 가리켜요. 그 이름을 추가하는 사람은 아무에게도 닿지 않는 메시지를 쓰게 되고, 그 이름은 다시 등록할 수 없어요. 온라인 상태에서 한 번 더 시도하는 게 좋아요.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return '등록처가 응답하지 않았어요. 계속하면 @$mine 이름은 이 컴퓨터가 곧 잃게 될 신원을 계속 가리켜요. 그 이름을 추가하는 사람은 아무에게도 닿지 않는 메시지를 쓰게 되고, 그 이름은 다시 등록할 수 없어요. 온라인 상태에서 한 번 더 시도하는 게 좋아요.';
  }

  @override
  String get restoreRestoreAnyway => '그래도 복원';

  @override
  String get restoreNotYet => '아직 아니요';

  @override
  String get restoreRestored => '복원됨';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo가 이제 닫혀요. 아이콘을 누르면 $haloId 신원으로 다시 열려요.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo가 이제 닫혀요. 다시 시작하면 $haloId 신원으로 열려요.';
  }

  @override
  String get restorePrivacyKept => '개인정보 설정도 함께 돌아와요. PIN은 옮겨지지 않으니 설정에서 다시 정하세요.';

  @override
  String get restoreCheckProtections => '설정은 백업에 들어 있지 않아요. Kryfo가 다시 열리면 설정에서 ‘내 보호 기능’을 확인하세요.';

  @override
  String get restoreReopenKryfo => 'Kryfo 다시 열기';

  @override
  String get restoreTheRestoreDidNot => '복원이 끝나지 않았어요. 아무것도 바뀌지 않았어요';

  @override
  String get restoreKryfoClosesRestoreAgain => '여기 있던 것 중 일부는 이미 바뀌었어요. Kryfo가 이제 닫혀요. 다시 열고 파일을 한 번 더 복원하세요.';

  @override
  String get restoreThisIdentity => '이 신원';

  @override
  String get restoreMoveYourKryfoHere => '내 Kryfo를 여기로 옮기기';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return '이 백업은 $name님의 것이에요. 복원하면 그 신원이 이 기기로 옮겨져요.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return '이 백업은 $name님의 것이고, $date $time에 만들어졌어요. 복원하면 그 신원이 이 기기로 옮겨져요.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return '사진, 음성 메모, 파일이 $mb 들어 있어요. 몇 분 걸릴 수 있어요. 앱을 열어 두세요.';
  }

  @override
  String get restoreWhatFollows => '옮겨지는 것';

  @override
  String get restoreYourNameYourCode => '내 이름, 내 코드, 모든 연락처.';

  @override
  String get restoreEveryConversationBackTo => '모든 대화, 처음부터.';

  @override
  String get restoreYourPhotosVoiceNotes => '사진, 음성 메모, 파일.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진, 음성 메모, 파일 · $countString개.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => '내 onion 주소. 나에게 직접 연락하는 사람은 계속 나에게 닿아요.';

  @override
  String get restoreAnythingSentToYou => '이전 휴대폰이 꺼져 있는 동안 나에게 온 것. 보낸 뒤 14일까지.';

  @override
  String get restoreAnythingSentToYouDesk => '이전 기기가 꺼져 있는 동안 나에게 온 것. 보낸 뒤 14일까지.';

  @override
  String get restoreYourSupporterBadgeIf => '서포터 배지(있다면).';

  @override
  String get restoreWhatDoesnT => '옮겨지지 않는 것';

  @override
  String get restoreTheOldPhoneStops => '여기서 무언가를 보내는 순간 이전 휴대폰은 더 이상 받지 않아요. 이 기기에서 처음 보내는 메시지가 이전 휴대폰이 따라갈 수 있는 마지막 메시지이고, 그 뒤에 이전 휴대폰에 오는 것은 거기서 읽을 수 없고 여기서 기다리지도 않아요.';

  @override
  String get restoreTheOldPhoneStopsDesk => '여기서 무언가를 보내는 순간 이전 기기는 더 이상 받지 않아요. 이 컴퓨터에서 처음 보내는 메시지가 이전 기기가 따라갈 수 있는 마지막 메시지이고, 그 뒤에 이전 기기에 오는 것은 거기서 읽을 수 없고 여기서 기다리지도 않아요.';

  @override
  String get restoreIfThePhoneThis => '이 파일을 만든 휴대폰을 아직 쓰고 있다면, 계속하기 전에 그 휴대폰에서 Kryfo 사용을 멈추세요. 하나의 Kryfo를 휴대폰 두 대에서 쓰면 양쪽 모두에서 메시지를 잃어요.';

  @override
  String get restoreIfThePhoneThisDesk => '이 파일을 만든 기기를 아직 쓰고 있다면, 계속하기 전에 그 기기에서 Kryfo 사용을 멈추세요. 하나의 Kryfo를 기기 두 대에서 쓰면 양쪽 모두에서 메시지를 잃어요.';

  @override
  String get restoreNotificationsNeedSettingUp => '이 기기에서 알림을 다시 설정해야 해요.';

  @override
  String get restoreDeletedComeBack => '이 백업을 만든 뒤에 삭제한 채팅도 함께 돌아오고, 그 연락처는 내가 Kryfo를 다시 설정한 걸 알 수 있어요.';

  @override
  String get restoreRoomsMayShow => '일회용 방에는 지워진 메시지가 며칠 동안 보일 수 있어요.';

  @override
  String get restoreMoveItHere => '여기로 옮기기';

  @override
  String get restoreNotNow => '나중에';

  @override
  String get restoreRestore => '복원';

  @override
  String get restoreFromABackupFile => '백업 파일에서';

  @override
  String get restoreABackupBringsBack => '백업으로 돌아오는 건 내 신원과 연락처, 그리고 파일을 만들 때 휴대폰에 있던 메시지예요. 그 뒤에 나눈 이야기는 들어 있지 않아요.';

  @override
  String get restoreABackupBringsBackDesk => '백업으로 돌아오는 건 내 신원과 연락처, 그리고 파일을 만들 때 기기에 있던 메시지예요. 그 뒤에 나눈 이야기는 들어 있지 않아요.';

  @override
  String get restoreTheFile => '파일';

  @override
  String get restorePickTheBackupFile => '백업 파일 선택';

  @override
  String get restoreThePassphrase => '암호 문구';

  @override
  String get restoreTheOneTheFile => '파일을 만들 때 쓴 것';

  @override
  String get restoreWhatComesBack => '돌아오는 것';

  @override
  String get restoreChecking => '확인 중…';

  @override
  String get restoreCheckTheFile => '파일 확인';

  @override
  String get restoreReleasingYourHandle => '사용자 이름 해제 중…';

  @override
  String restoreMoving(Object progress) {
    return '옮기는 중… $progress';
  }

  @override
  String get restoreRestoring => '복원 중…';

  @override
  String get restoreNotThisOne => '이게 아니에요';

  @override
  String get restoreStopRestore => '복원 중지';

  @override
  String get restoreDateUnknown => '날짜 모름';

  @override
  String get restoreAnIdentity => '신원';

  @override
  String get restoreMessagesSentOrReceived => '그 날짜 뒤에 주고받은 메시지는 이 파일에 없어요.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => '방을 만들 수 없어요';

  @override
  String get roomCreateBurnerRoom => '일회용 방';

  @override
  String get roomCreateARoomThatEnds => '끝이 있는 방이에요. 모두 이 방만을 위해 만든 키로 들어오고, 방이 끝나면 어느 휴대폰에도 아무것도 남지 않아요.';

  @override
  String get roomCreateARoomThatEndsDesk => '끝이 있는 방이에요. 모두 이 방만을 위해 만든 키로 들어오고, 방이 끝나면 어느 기기에도 아무것도 남지 않아요.';

  @override
  String get roomCreateRoomName => '방 이름';

  @override
  String get roomCreateEndsAfter => '끝나는 시간';

  @override
  String get roomCreateMemberCap => '인원 제한';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '처음 $countString명 이후로는 아무도 못 들어와요',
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
      other: '끔. 링크가 있는 누구나, 최대 $countString명',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return '이 방과 그 안의 모든 것은 $expiryWords 뒤에 사라져요';
  }

  @override
  String get roomCreateCreating => '만드는 중…';

  @override
  String get roomCreateCreateRoom => '방 만들기';

  @override
  String get roomLinkSendTheRoomTo => '방을 보낼 사람';

  @override
  String get roomLinkTheyWillKnowThis => '상대는 이 방이 나에게서 왔다는 걸 알게 돼요. 방 안에서는 상대도 다른 모두처럼 하나의 키예요.';

  @override
  String get roomLinkNoContactsYet => '아직 연락처가 없어요';

  @override
  String roomLinkEndsIn(Object time) {
    return '$time 뒤 끝나요';
  }

  @override
  String get roomLinkAnyoneWithThisCan => '이게 있는 사람은 누구나 방이 끝날 때까지 들어올 수 있어요. 이 방만을 위해 만든 키로 들어오고, 들어오기 전에 보낸 것은 아무것도 볼 수 없어요.';

  @override
  String get roomLinkRoomLinkCopied => '방 링크 복사됨';

  @override
  String get roomLinkSendToAContact => '연락처에 보내기';

  @override
  String get roomLinkCopyRoomLink => '방 링크 복사';

  @override
  String get savedVoiceNote => '음성 메모';

  @override
  String get savedPhoto => '사진';

  @override
  String get savedSaved => '저장됨';

  @override
  String get savedNothingSavedYet => '아직 저장한 게 없어요';

  @override
  String get savedChatGone => '그 채팅은 이제 이 휴대폰에 없어요';

  @override
  String get savedChatGoneDesk => '그 채팅은 이제 이 컴퓨터에 없어요';

  @override
  String get savedLongPressAnyMessage => '메시지를 길게 누르고 저장을 누르면 여기에 남겨 둘 수 있어요.';

  @override
  String get savedViewInChat => '채팅에서 보기';

  @override
  String get savedPhoto2 => '사진';

  @override
  String get scanThatSNotA => 'Kryfo QR이 아니에요 · 계속 비춰 주세요';

  @override
  String get scanScanAKryfoQr => 'Kryfo QR 스캔';

  @override
  String get scanFlash => '플래시';

  @override
  String get scanPointAtAKryfo => 'Kryfo QR에 비춰 주세요 · 휴대폰 밖으로는 아무것도 나가지 않아요';

  @override
  String get scanFromGallery => '갤러리에서 선택';

  @override
  String get scanChoosePicture => '사진 선택';

  @override
  String get scanQrFound => 'QR 코드를 찾았어요';

  @override
  String get scanPictureNoCode => '이 사진에는 QR 코드가 없어요. 다른 사진으로 해 보세요';

  @override
  String get scanPictureNotKryfo => 'QR 코드이긴 하지만 Kryfo 코드가 아니에요';

  @override
  String get seenWhatWeCanSee => '우리가 볼 수 있는 것';

  @override
  String get seenEveryMessengerClaimsPrivacy => '경로별 목록이에요. 약한 부분도 넣었어요. 이유는 각 줄을 눌러 보세요.';

  @override
  String get seenHonestAboutTheLast => '마지막 몇 줄이 앱 잠금, 삭제 PIN, 암호화된 저장소가 있는 이유예요. 그리고 누군가 잠금이 풀린 휴대폰을 손에 쥐고 있다면 어떤 도구도 나를 지켜 줄 수 없어요. 전체 위협 모델은 저장소의 THREAT_MODEL.md에 있고, LINDDUN에 맞춰 썼어요. 코드가 공개되어 있으니 이 모든 걸 직접 확인할 수 있어요.';

  @override
  String get seenHonestAboutTheLastDesk => '마지막 몇 줄이 앱 잠금, 삭제 PIN, 암호화된 저장소가 있는 이유예요. 그리고 누군가 잠금이 풀린 내 컴퓨터 앞에 앉아 있다면 어떤 도구도 나를 지켜 줄 수 없어요. 전체 위협 모델은 저장소의 THREAT_MODEL.md에 있고, LINDDUN에 맞춰 썼어요. 코드가 공개되어 있으니 이 모든 걸 직접 확인할 수 있어요.';

  @override
  String get seenHidden => '숨겨짐';

  @override
  String get seenNever => '못 봄';

  @override
  String get seenOnDevice => '기기 안';

  @override
  String get seenYours => '내 것';

  @override
  String get seenUnaudited => '감사 전';

  @override
  String get seenWhoYouTalkTo => '누구와 이야기하는지';

  @override
  String get seenEachConversationGetsIts => '대화마다 양쪽 키에서 만든 고유 주소가 있어요. 릴레이에는 서로 관련 없는 드롭이 보일 뿐, 두 사람의 쌍은 보이지 않아요. 빠름에서는 내가 쓰는 드롭에서 내 IP 주소가 우리 서버에 보이고, 채팅의 두 사람이 모두 빠름을 쓰면 두 IP 주소가 드롭 하나를 함께 쓴다는 것도 보여요.';

  @override
  String get seenWhatYouSay => '무슨 말을 하는지';

  @override
  String get seenEndToEndEncrypted => 'Signal 더블 래칫으로 종단 간 암호화한 뒤, gift wrap 안에 한 번 더 봉해요. 우리는 읽을 수 없어요.';

  @override
  String get seenYourIpAddress => '내 IP 주소';

  @override
  String get seenYourContactGraph => '내 연락 관계';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo는 내 연락처를 훑어보지 않아요. 여기에는 새어 나갈 전화번호도 없어요. 빠름에서는 어떤 IP 주소들이 드롭을 함께 쓰는지로 우리 서버가 그 일부를 짜 맞출 수 있어요. 서버는 그 기록을 남기지 않아요.';

  @override
  String get seenIntroducer => '소개한 사람';

  @override
  String get seenWhenAContactIntroduces => '연락처 중 누군가 나를 다른 사람에게 소개하면, 그 연락처는 두 사람이 이제 연결됐다는 걸 알게 돼요. 다른 누구도 몰라요. 릴레이에는 암호문만 보이고, 어떤 서버도 연락 관계를 보지 못해요.';

  @override
  String get seenTheScamShield => '사기 방지';

  @override
  String get seenScamShieldRequestsOnly => '앱에 들어 있는 규칙으로 내 휴대폰 안에서 돌아가요. 네트워크도, 목록 다운로드도 없어요. 모르는 사람의 메시지 요청만 읽고, 연락처나 그룹이 보낸 건 절대 읽지 않아요.';

  @override
  String get seenScamShieldRequestsOnlyDesk => '앱에 들어 있는 규칙으로 내 컴퓨터 안에서 돌아가요. 네트워크도, 목록 다운로드도 없어요. 모르는 사람의 메시지 요청만 읽고, 연락처나 그룹이 보낸 건 절대 읽지 않아요.';

  @override
  String get seenBurnerRooms => '일회용 방';

  @override
  String get seenRoomKeys => '방 키';

  @override
  String get seenYouJoinARoom => '방에는 그 방만을 위해 만든 키로 들어가서, 안에 있는 사람들은 다른 곳에서 쓸 수 있는 건 아무것도 알 수 없어요. 늦게 들어온 사람은 이전 기록을 받지 못해요. 기한이 끝나면 키, 메시지, 미디어가 파기돼요.';

  @override
  String get seenLinkPreviews => '링크 미리보기';

  @override
  String get seenOverTor => 'Tor 경유';

  @override
  String get seenAPreviewIsFetched => '미리보기는 보내는 사람이 Tor를 통해 가져와서, 암호화된 메시지 안에 넣어 보내요. 받는 휴대폰은 아무 요청도 하지 않아요. 웹사이트는 Tor를 쓰는 누군가가 페이지를 요청했다는 것만 알아요. 이미지는 절대 불러오지 않고, 모르는 사람이 보낸 링크는 일반 텍스트로 남아요.';

  @override
  String get seenAPreviewIsFetchedDesk => '미리보기는 보내는 사람이 Tor를 통해 가져와서, 암호화된 메시지 안에 넣어 보내요. 받는 기기는 아무 요청도 하지 않아요. 웹사이트는 Tor를 쓰는 누군가가 페이지를 요청했다는 것만 알아요. 이미지는 절대 불러오지 않고, 모르는 사람이 보낸 링크는 일반 텍스트로 남아요.';

  @override
  String get seenASeizedUnlockedPhone => '잠금이 풀린 채 빼앗긴 휴대폰';

  @override
  String get seenASeizedUnlockedPhoneDesk => '잠금이 풀린 채 빼앗긴 컴퓨터';

  @override
  String get seenIfSomeoneHoldsYour => '누군가 잠금이 풀린 내 휴대폰을 쥐고 있다면, 그 사람은 내 메시지를 읽어요. 앱 잠금, 삭제 PIN, 암호화된 저장소는 그 전에 도움이 되지, 그 뒤에는 아니에요.';

  @override
  String get seenIfSomeoneHoldsYourDesk => '누군가 잠금이 풀린 내 컴퓨터 앞에 앉아 있다면, 그 사람은 내 메시지를 읽어요. 앱 잠금, 삭제 PIN, 암호화된 저장소는 그 전에 도움이 되지, 그 뒤에는 아니에요.';

  @override
  String get seenTheCryptoItself => '암호 자체';

  @override
  String get seenTheRatchetAndStorage => '래칫과 저장소 계층은 표준이에요. 둘을 잇는 계층은 우리가 만든 것이고, 독립적인 검토를 받지 않았어요. 알파 버전 소프트웨어예요.';

  @override
  String get seenFast => '빠름';

  @override
  String get settingsWipeKryfo => 'Kryfo를 완전히 지울까요?';

  @override
  String get settingsIdentityMessagesContactsAnd => '이 휴대폰의 신원, 메시지, 연락처, 설정. 백업이 없으면 영영 사라져요.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => '이 컴퓨터의 신원, 메시지, 연락처, 설정. 백업이 없으면 영영 사라져요.';

  @override
  String get commonContinue => '계속';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return '확인하려면 ‘$word’ 입력';
  }

  @override
  String get settingsTheLastStepNothing => '마지막 단계예요. 아무것도 남지 않아요.';

  @override
  String get settingsWipeWord => '삭제';

  @override
  String get settingsWipeKryfo2 => 'Kryfo 완전 삭제';

  @override
  String get settingsYourProtections => '내 보호 기능';

  @override
  String get settingsTorRouting => 'Tor 경로';

  @override
  String get settingsOffFastMode => '꺼짐 · 빠름 모드';

  @override
  String get settingsAppLock => '앱 잠금';

  @override
  String get settingsCoverTraffic => '가벼운 더미 트래픽';

  @override
  String get settingsCoverTrafficLine => 'Kryfo를 사용하는 동안 내 받은편지함으로 작은 더미 메시지를 보냅니다.';

  @override
  String get settingsBlockedByAndroid => 'Android가 차단함';

  @override
  String get settingsSpeedPrivacy => '속도와 개인정보';

  @override
  String get settingsFast => '빠름';

  @override
  String get settingsOnion3Hops => 'Onion · 3홉';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · 미리보기 숨김';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · 미리보기 표시';
  }

  @override
  String get settingsRunInBackground => '백그라운드에서 실행';

  @override
  String get settingsSoMessagesArrive => '메시지가 오도록';

  @override
  String get settingsTransport => '전송';

  @override
  String get settingsWhatTheNetworkIs => '네트워크 상태';

  @override
  String get settingsBlocked => '차단됨';

  @override
  String get settingsAcceptIntroductions => '소개 받기';

  @override
  String get settingsFriendsCanIntroduceYou => '친구가 나를 자기 친구에게 소개할 수 있어요';

  @override
  String get settingsScamShield => '사기 방지';

  @override
  String get settingsScamShieldHint => '내 휴대폰 안에서만 확인하고, 밖으로는 아무것도 나가지 않아요';

  @override
  String get settingsScamShieldHintDesk => '내 컴퓨터 안에서만 확인하고, 밖으로는 아무것도 나가지 않아요';

  @override
  String get typingNow => '입력 중';

  @override
  String get recordingVoiceNow => '음성 메시지 녹음 중';

  @override
  String get recordingVoiceShort => '녹음 중';

  @override
  String get settingsTypingIndicator => '입력 중 표시';

  @override
  String get settingsTypingIndicatorHint => '상대가 입력하거나 음성 메시지를 녹음 중일 때 서로 볼 수 있어요. 릴레이를 거치지 않고 Tor로 상대에게 바로 가요.';

  @override
  String get settingsTypingOnionOnly => '비공개에서 쓸 수 있어요';

  @override
  String get settingsTypingBridgesOff => '브리지를 쓰는 동안은 꺼져요. 내 연결을 지켜보는 사람이 입력 신호를 맞춰 볼 수 있기 때문이에요. 브리지를 끄면 저절로 다시 켜져요.';

  @override
  String get contactTypingPhoneOnly => '입력 중 표시는 휴대폰에만 나와요.';

  @override
  String get settingsLightTheme => '밝은 테마';

  @override
  String get settingsSameProtectionBrighter => '보호는 같고, 더 밝게';

  @override
  String get settingsAppearance => '모양';

  @override
  String get settingsAccentColour => '강조 색상';

  @override
  String get settingsColoursAndWallpaper => '색상과 배경화면';

  @override
  String get settingsAppLock2 => '앱 잠금';

  @override
  String get settingsYourPinAndA => '내 PIN과 고급 보호';

  @override
  String get settingsPinWipePin => 'PIN · 삭제 PIN';

  @override
  String get settingsBackUpIdentity => '신원 백업';

  @override
  String get settingsEncryptedFile => '암호화된 파일';

  @override
  String get settingsRestoreFromBackup => '백업에서 복원';

  @override
  String get settingsReplaceCurrent => '지금 것을 바꾸기';

  @override
  String get settingsWhyKryfo => '왜 Kryfo인가요';

  @override
  String get settingsHowItProtectsYou => '나를 지키는 방법';

  @override
  String get settingsResetMyInviteLink => '내 초대 링크 재설정';

  @override
  String get settingsOldLinksAndCodes => '이전 링크와 코드는 모두에게 더 이상 안 돼요';

  @override
  String get settingsResetInviteLink => '초대 링크를 재설정할까요?';

  @override
  String get settingsAnyoneWithAnOld => '이전 코드나 링크를 가진 사람은 어떤 경로로도 나에게 연락할 수 없게 돼요. 갖고 있지만 아직 쓰지 않은 사람은 나에게 새 것을 받아야 해요. 연락처, 채팅, 기록은 그대로예요.';

  @override
  String get settingsReset => '재설정';

  @override
  String get settingsInviteResetShareThe => '초대를 재설정했어요 · 새 코드를 공유하세요';

  @override
  String get settingsWhatWeCanSee => '우리가 볼 수 있는 것';

  @override
  String get settingsTheHonestList => '솔직한 목록';

  @override
  String get settingsVersion => '버전';

  @override
  String get settingsReportAnIssue => '문제 신고';

  @override
  String get settingsReportInKryfo => 'Kryfo에서 쓰기';

  @override
  String get settingsReportInKryfoSub => 'Marios와의 채팅이에요. 익명으로 쓸 수 있어요.';

  @override
  String get settingsReportByEmail => '이메일 보내기';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, 메일 앱에서';

  @override
  String get settingsBugOrSecurityFlaw => '버그나 보안 결함';

  @override
  String get settingsOpenSource => '오픈 소스';

  @override
  String get settingsLinkCopied => '링크 복사됨';

  @override
  String get settingsTheOfflineMapIn => '도구의 오프라인 지도는 Natural Earth(퍼블릭 도메인)로 그렸어요. 지명은 GeoNames(geonames.org)의 것이고 CC BY 4.0으로 제공돼요.';

  @override
  String get settingsNotIndependentlyAuditedPre => '독립 감사를 받지 않았어요. 알파 버전: 테스트에는 좋지만, 위험이 큰 용도에는 아직 이르러요.';

  @override
  String get settingsFollowTitle => 'GnosiWorks(개발자) 팔로우';

  @override
  String get settingsFollowBrowserNote => 'Kryfo 밖, 브라우저에서 열려요.';

  @override
  String get settingsFollowOpen => '열기';

  @override
  String settingsFollowOn(Object name) {
    return '$name에서 팔로우, Kryfo 밖에서';
  }

  @override
  String get settingsDangerZone => '위험 구역';

  @override
  String get settingsWipeKryfoFromThis => '이 휴대폰에서 Kryfo 완전 삭제';

  @override
  String get settingsWipeKryfoFromThisDesk => '이 컴퓨터에서 Kryfo 완전 삭제';

  @override
  String get toolsMoreTools => '다른 도구';

  @override
  String get toolsMakeAPrivateQr => '비공개 QR 코드 만들기';

  @override
  String get toolsLinksWiFiContacts => '링크, Wi-Fi, 연락처 등. 오프라인으로 만들어요';

  @override
  String get toolsLockAFile => '파일 잠그기';

  @override
  String get toolsWithAPasswordOpens => '비밀번호로 잠가요. age가 있으면 어디서든 열려요';

  @override
  String get toolsOpenALockedFile => '잠긴 파일 열기';

  @override
  String get toolsAnyAgeFileSomeone => '누군가 보낸 .age 파일 무엇이든';

  @override
  String get toolsWorksOfflineNoContacts => '오프라인으로 작동 · 연락처 필요 없음';

  @override
  String get toolsUsefulFrom => '처음 1분부터';

  @override
  String get toolsTheFirstMinute => '쓸모 있어요.';

  @override
  String get toolsEverythingHereHappensOn => '여기서 하는 모든 일은 이 휴대폰 안에서 일어나요. 아무것도 업로드되지 않고, 다른 사람이 Kryfo를 쓸 필요도 없어요.';

  @override
  String get toolsEverythingHereHappensOnDesk => '여기서 하는 모든 일은 이 컴퓨터 안에서 일어나요. 아무것도 업로드되지 않고, 다른 사람이 Kryfo를 쓸 필요도 없어요.';

  @override
  String get toolsPhotoCleaner => '사진 정리';

  @override
  String get toolsRemovesHiddenInfo => '장소, 시간, 휴대폰 모델 같은 숨은 정보(메타데이터)를 지워요';

  @override
  String get toolsPickAPhotoAnd => '사진이나 동영상을 고르면 무엇이 드러나는지 보여 주고, 한 번 눌러 전부 지울 수 있어요. 갤러리에서 Kryfo로 공유해도 돼요.';

  @override
  String get toolsPickAPhotoAndDesk => '사진이나 동영상을 고르면 무엇이 드러나는지 보여 주고, 한 번 클릭해 전부 지울 수 있어요. 여기에 끌어다 놓거나 붙여넣어도 돼요.';

  @override
  String get toolsPickAPhoto => '사진 고르기';

  @override
  String get toolsVideo => '동영상';

  @override
  String get transportTransport => '전송';

  @override
  String get transportNothingHereLeavesThe => '여기 있는 건 휴대폰 밖으로 나가지 않아요. 엔진이 다음에 무엇을 할지 정할 때 쓰는 바로 그 상태예요.';

  @override
  String get transportNothingHereLeavesTheDesk => '여기 있는 건 컴퓨터 밖으로 나가지 않아요. 엔진이 다음에 무엇을 할지 정할 때 쓰는 바로 그 상태예요.';

  @override
  String get transportStayingAlive => '계속 실행';

  @override
  String get transportCanSend => '보낼 수 있음';

  @override
  String get commonYes => '예';

  @override
  String get transportNotYet => '아직';

  @override
  String get transportOnline => '온라인';

  @override
  String get transportOffline => '오프라인';

  @override
  String get transportQueuedToSend => '보내기 대기';

  @override
  String get transportOnionPublished => 'Onion 게시됨';

  @override
  String transportYes(Object uploads) {
    return '예($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return '$pubFor초째 시도 중';
  }

  @override
  String transportBenchedS(Object r) {
    return '$r초 쉬는 중';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString회 실패',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => '정상';

  @override
  String get transportRelaySubscriptions => '릴레이 구독';

  @override
  String get transportLastSent => '마지막 보냄';

  @override
  String get transportNever => '없음';

  @override
  String transportSAgo(Object sx) {
    return '$sx초 전';
  }

  @override
  String get transportLastReceived => '마지막 받음';

  @override
  String transportSAgo2(Object rx) {
    return '$rx초 전';
  }

  @override
  String get transportWithNoContactsThe => '연락처가 없으면 앱이 어떤 릴레이 주소도 구독하지 않아서, 어떤 메시지도 나에게 올 수 없어요. 누군가의 코드를 스캔하면 해결돼요.';

  @override
  String get transportWithNoContactsTheDesk => '연락처가 없으면 앱이 어떤 릴레이 주소도 구독하지 않아서, 어떤 메시지도 나에게 올 수 없어요. 누군가를 추가하면 해결돼요.';

  @override
  String get transportSendAnythingWaitingNow => '대기 중인 것 지금 보내기';

  @override
  String get transportSending => '보내는 중…';

  @override
  String get transportNothingLeftWaiting => '대기 중인 것이 없어요';

  @override
  String transportStillWaiting(Object count) {
    return '아직 대기 중: $count';
  }

  @override
  String get transportOff => '꺼짐';

  @override
  String get transportStarting => '시작 중';

  @override
  String get transportBootstrapped => '시작 완료';

  @override
  String get transportPublishingAddress => '주소 게시 중';

  @override
  String get transportReachable => '연결 가능';

  @override
  String get transportOurRelayOnion => '우리 릴레이(onion)';

  @override
  String get transportNever2 => '없음';

  @override
  String get transportJustNow => '방금';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes분 전';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours시간 전';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays일 전';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes분';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours시간 $d분';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays일';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => '예 · 방금 확인함';

  @override
  String transportNoLast(Object ago) {
    return '아니요 · 마지막 $ago';
  }

  @override
  String get transportLastMessageIn => '마지막 받은 메시지';

  @override
  String get transportBatteryExemption => '배터리 최적화 예외';

  @override
  String get transportUnknown => '알 수 없음';

  @override
  String get transportExempt => '예외됨';

  @override
  String get transportNotExemptTapTo => '예외 아님 · 눌러서 해결';

  @override
  String get transportProcessUp => '프로세스 실행 시간';

  @override
  String get transportLastStop => '마지막 중지';

  @override
  String get transportStopKilled => '시스템이 강제 종료함';

  @override
  String get transportStopLowMemory => '메모리 부족';

  @override
  String get transportStopCrashed => '비정상 종료';

  @override
  String get transportStopNotResponding => '응답 없음';

  @override
  String get transportStopByYou => '내가 중지함';

  @override
  String get transportStopByPhone => '휴대폰이 중지함';

  @override
  String get transportStopBySecurityApp => '보안 앱이 중지함';

  @override
  String get transportStopUpdated => '업데이트됨';

  @override
  String get transportStopBySystem => '시스템이 중지함';

  @override
  String get transportStopTooMuch => '너무 많이 사용함';

  @override
  String get transportStopPermission => '권한이 바뀜';

  @override
  String get transportStopClosedItself => '스스로 종료함';

  @override
  String get transportStopOther => '중지됨';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · 엔진 $mb2';
  }

  @override
  String get transportLastRelayArrival => '마지막 릴레이 수신';

  @override
  String get transportLastCheckIn => '마지막 정기 확인';

  @override
  String get transportNoneYet => '아직 없음';

  @override
  String get transportLastTorReconnect => '마지막 Tor 재연결';

  @override
  String get transportCatchUpByRelay => '릴레이로 따라잡기';

  @override
  String get transportControlPort => '제어 포트';

  @override
  String get transportReconnects => '재연결';

  @override
  String get transportWhyNetwork => '네트워크 변경';

  @override
  String get transportWhyHand => '직접';

  @override
  String get transportWhyRelays => '응답한 릴레이 없음';

  @override
  String get transportWhyStall => '시작이 멈춤';

  @override
  String get transportWhyTorOff => 'Tor가 꺼져 있었음';

  @override
  String get transportWhyDialer => '3분 동안 릴레이 없음';

  @override
  String get transportWhyOnion => 'Onion으로 돌아옴';

  @override
  String get transportWhyBridges => '브리지 변경';

  @override
  String get transportWhyAuto => '자동';

  @override
  String get transportWhyOffline => '네트워크 없음';

  @override
  String get transportWhyCircuits => '새 회선';

  @override
  String get transportWhyOther => '기타';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '연결 $dialsString회',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '시간 초과 $timeoutsString회',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => '작업 실행';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · 마지막 $ago';
  }

  @override
  String get transportQuietStretches => '조용했던 시간';

  @override
  String get transportNone => '없음';

  @override
  String get transportClearThisRecord => '이 기록 지우기';

  @override
  String get transportNothingYetThisProcess => '이 프로세스에서는 아직 없음';

  @override
  String transportM2(Object mins) {
    return '$mins분';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins시간 $mins2분';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t~$t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보증한 사람 $countString명',
      one: '보증한 사람',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => '분위기';

  @override
  String get wallpaperJustForYouThey => '나에게만 보여요. 상대는 자기 배경화면을 봐요.';

  @override
  String get wallpaperYourPhoto => '내 사진';

  @override
  String get wallpaperDefault => '기본';

  @override
  String get wallpaperDim => '배경화면 어둡게';

  @override
  String get wallpaperNotSet => '배경화면을 설정하지 못했어요. 다시 시도해 주세요.';

  @override
  String get wallpaperFromYourPhotos => '내 사진에서';

  @override
  String get wallpaperKeepIt => '이걸로 하기';

  @override
  String get whyKryfoWhyKryfo => '왜 Kryfo인가요';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · 크리포 · 그리스어로 ‘숨겨진’.\n아무도 지켜보지 않도록 만든, 조용히 이야기하는 곳.';

  @override
  String get whyKryfoRoutedThroughTor => 'Tor를 거쳐요';

  @override
  String get whyKryfoByDefaultEveryMessage => '기본으로 모든 메시지는 릴레이 사슬인 Tor를 거쳐 가요. 우리도, 내 네트워크도, 그 누구도 내가 누구와 이야기하는지, 어디에 있는지 볼 수 없어요.';

  @override
  String get whyKryfoEndToEndEncrypted => '종단 간 암호화';

  @override
  String get whyKryfoMessagesAreSealedWith => '메시지는 나와 대화 상대만 가진 키로 봉해져요. 우리는 읽을 수 없어요.';

  @override
  String get whyKryfoNoServersHoldingYour => '내 삶을 쥔 서버는 없어요';

  @override
  String get whyKryfoNoAccountNoPhone => '계정도, 전화번호도, 채팅을 저장하는 중앙 서버도 없어요. 채팅은 이 휴대폰에 암호화되어 저장돼요.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => '계정도, 전화번호도, 채팅을 저장하는 중앙 서버도 없어요. 채팅은 이 컴퓨터에 암호화되어 저장돼요.';

  @override
  String get whyKryfoNothingLeaks => '아무것도 새지 않아요';

  @override
  String get whyKryfoNoReceiptsTyping => '읽음 확인도 없고, 연락처 목록을 올리지도 않아요. 입력 중 표시는 대화 상대에게만, 서버를 거치지 않고 Tor로 바로 가요. 대부분의 앱은 메타데이터를 흘려요. Kryfo는 흘리지 않도록 만들었어요.';

  @override
  String get whyKryfoVerifyItIsReally => '정말 그 사람인지 확인';

  @override
  String get whyKryfoCompareASafetyNumber => '직접 만나거나 믿을 수 있는 경로로 안전 번호를 비교하면, 아무도 내 연락처인 척하고 있지 않다는 걸 알 수 있어요.';

  @override
  String get whyKryfoTheHonestPart => '솔직하게 말하면';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo는 알파 버전이고 감사를 받지 않았어요. 암호는 진짜지만 아직 외부 전문가가 확인하지 않았으니, 내 안전이 걸린 곳에서는 아직 의지하지 마세요.';

  @override
  String get cleanerLocation => '위치';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'Android가 이미 지움';

  @override
  String get cleanerPhoneModel => '휴대폰 모델';

  @override
  String get cleanerTimeTaken => '찍은 시간';

  @override
  String get cleanerSerialNumber => '일련번호';

  @override
  String get cleanerOwnerName => '소유자 이름';

  @override
  String get cleanerHiddenThumbnail => '숨은 미리보기 이미지';

  @override
  String get cleanerContentCredentials => '콘텐츠 자격 증명';

  @override
  String get cleanerHdrLayer => 'HDR 레이어';

  @override
  String get cleanerDataAfterThePicture => '사진 뒤의 데이터';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다른 항목 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => '무작위 단어 네 개가 그럴듯한 단어 하나보다 강해요.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '너무 짧아요. $countString자 이상이어야 해요.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => '약함. 파일을 손에 넣은 사람은 원하는 만큼 빠르게 추측할 수 있어요.';

  @override
  String get lockWordsFairLongerIsStronger => '보통. 길수록 강해요.';

  @override
  String get lockWordsStrongFourRandomWords => '강함. 무작위 단어 네 개가 그럴듯한 단어 하나보다 강해요.';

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
      other: '${countString}m',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => '어느 마을과도 먼 곳';

  @override
  String photoStoryNear(Object where) {
    return '$where 근처';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$where에서 약 $near km';
  }

  @override
  String photoStoryS(Object s) {
    return '$s초';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s초';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfo가 읽을 수 있는 종류가 아니에요.';

  @override
  String get photoStorySoItWillNot => '그래서 추측하지 않아요.';

  @override
  String get photoStoryThisFileIsDamaged => '이 파일은 손상됐거나 중간에 끊겼어요.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo가 끝까지 읽지 못했어요.';

  @override
  String get photoStoryWhereItWasRecorded => '녹화한 곳';

  @override
  String get photoStoryWhereItWasTaken => '찍은 곳';

  @override
  String photoStoryLocation(Object coordsLine) {
    return '위치: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return '해발 고도: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Android가 위치를 숨겼어요';

  @override
  String get photoStoryAndroidBlanksItWhen => '이 방법으로 사진을 고르면 Android가 위치를 지워요. 갤러리에서 Kryfo로 공유하면 남아 있는 경우가 많아요. 갤러리에 있는 사진에는 아직 있을 수 있어요.';

  @override
  String get photoStoryLocationBlankedByAndroid => '위치: Kryfo가 보기 전에 Android가 지움';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => '찍은 기기';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return '휴대폰 또는 카메라: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => '녹화한 때';

  @override
  String get photoStoryToTheSecondWith => '초 단위까지, 시간대 포함';

  @override
  String get photoStoryToTheSecond => '초 단위까지';

  @override
  String photoStoryTime(Object dateFormat) {
    return '시간: $dateFormat';
  }

  @override
  String get photoStoryLens => '렌즈';

  @override
  String photoStoryLens2(Object lens) {
    return '렌즈: $lens';
  }

  @override
  String get photoStorySoftware => '소프트웨어';

  @override
  String photoStorySoftware2(Object software) {
    return '소프트웨어: $software';
  }

  @override
  String get photoStorySerialNumber => '일련번호';

  @override
  String photoStorySerialNumber2(Object serial) {
    return '일련번호: $serial';
  }

  @override
  String get photoStoryOwnerName => '소유자 이름';

  @override
  String photoStoryOwner(Object r) {
    return '소유자: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => '숨은 미리보기 이미지';

  @override
  String get photoStoryASmallCopyOf => '파일 안에 있는 사진의 작은 사본이에요. 잘라 낸 부분이 보일 수 있어요';

  @override
  String get photoStoryMakerNotes => '제조사 메모';

  @override
  String get photoStoryMakerNotesABlock => '제조사 메모: 제조사만 읽을 수 있는 데이터';

  @override
  String get photoStoryEditingHistory => '편집 기록';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: 편집 기록과 태그';

  @override
  String get photoStoryCaptions => '캡션';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: 캡션과 저작자 표시';

  @override
  String get photoStoryComment => '설명';

  @override
  String get photoStoryAWrittenComment => '적어 둔 설명';

  @override
  String get photoStoryContentCredentials => '콘텐츠 자격 증명';

  @override
  String get photoStorySecondPicture => '두 번째 사진';

  @override
  String get photoStoryASecondPictureInside => '파일 안에 있는 두 번째 사진';

  @override
  String get photoStoryMotionVideo => '모션 동영상';

  @override
  String get photoStoryAShortVideoInside => '파일 안에 있는 짧은 동영상';

  @override
  String get photoStorySaveTime => '저장 시간';

  @override
  String get photoStoryTheTimeItWas => '마지막으로 저장된 시간';

  @override
  String get photoStoryTimeStamps => '타임스탬프';

  @override
  String get photoStoryCreationTimeStamps => '생성 시간 타임스탬프';

  @override
  String get photoStoryDataAfterThePicture => '사진 뒤의 데이터';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진이 끝난 뒤의 데이터: $countString바이트',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return '텍스트 항목: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return '동영상 태그: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return '그 밖에: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '카메라 설정 $countString개(플래시, 초점, 노출)',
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
      other: '항목 $countString개 더',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => '카메라 설정';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return '정확도 약 $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => '현관문까지 찾을 수 있어요.';

  @override
  String get photoStoryEnoughToFindTheStreet => '거리까지 찾을 수 있어요.';

  @override
  String get photoStoryEnoughToFindTheArea => '동네까지 찾을 수 있어요.';

  @override
  String get photoStoryItKnowsWhereYou => '내가 어디 있었는지 알고 있어요.';

  @override
  String get photoStoryDownToTheBuilding => '건물까지 알 수 있어요.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android가 위치를 숨겼어요.';

  @override
  String get photoStoryTheOriginalMayStill => '원본에는 아직 있을 수 있어요.';

  @override
  String get photoStoryNoLocationInThis => '이 사진에는 위치가 없어요.';

  @override
  String get photoStoryItStillSaysPlenty => '그래도 많은 걸 말해 줘요.';

  @override
  String get photoStoryThisOneKnowsNothing => '이 사진은 아무것도 몰라요.';

  @override
  String get photoStoryNothingToRemove => '지울 게 없어요.';

  @override
  String get qrPayloadOpensALink => '링크 열기';

  @override
  String qrPayloadOpens(Object host) {
    return '$host 열기';
  }

  @override
  String get qrPayloadShowsANote => '메모 보여 주기';

  @override
  String get qrPayloadScanToJoin => '스캔해서 연결';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return '스캔해서 연결 · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => '네트워크 이름은 최대 32자예요.';

  @override
  String get qrPayloadAWiFiPassword => 'Wi-Fi 비밀번호는 8자 이상이에요.';

  @override
  String get qrPayloadSavesAContact => '연락처 저장';

  @override
  String get qrPayloadWritesAnEmail => '이메일 쓰기';

  @override
  String get qrPayloadThatDoesNotLook => '이메일 주소 같지 않아요.';

  @override
  String get qrPayloadCallsANumber => '전화 걸기';

  @override
  String get qrPayloadWritesAText => '문자 쓰기';

  @override
  String get qrPayloadOpensAMap => '지도 열기';

  @override
  String get qrPayloadLatitudeRunsFrom90 => '위도는 -90에서 90, 경도는 -180에서 180까지예요.';

  @override
  String get qrPayloadPayThisAddress => '이 주소로 결제';

  @override
  String get qrPayloadABitcoinAddressIs => 'Bitcoin 주소는 영문자와 숫자로만 이루어져요.';

  @override
  String get qrPayloadTheAmountIsIn => '금액은 BTC 단위이고, 소수점 아래 8자리까지예요.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names, $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString명',
    );
    return '$names, $names2 외 내가 아는 $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return '보증: $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return '소개: $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return '$a님의 주소를 $b님에게 공유해요';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo를 시작할 수 없어요';

  @override
  String get bootFailedThisIsAFault => '이 기기의 문제이고, 네트워크 문제가 아니에요. Tor와는 관계없어요.';

  @override
  String get bootFailedKeysDidNotAnswer => '휴대폰의 키 저장소가 응답하지 않아요. Kryfo를 닫았다가 다시 열면 보통 해결돼요.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => '이 컴퓨터의 키 저장소가 응답하지 않아요. Kryfo를 닫았다가 다시 열면 보통 해결돼요.';

  @override
  String get bootFailedCloseAndReopen => 'Kryfo 닫았다가 다시 열기';

  @override
  String get bootFailedStillStuck => '다시 해도 안 되면';

  @override
  String get bootFailedRestoreBackup => '백업 복원';

  @override
  String get bootFailedStartFresh => '처음부터 시작';

  @override
  String get bootFailedStartFreshTitle => '처음부터 시작할까요?';

  @override
  String get bootFailedStartFreshLine => 'Kryfo가 이 휴대폰에 보관한 모든 것이 삭제돼요. 채팅, 연락처, 미디어, 숨긴 채팅, 내 세 단어까지요. 다른 곳에 저장한 백업 파일은 건드리지 않아요.';

  @override
  String get bootFailedStartFreshLineDesk => 'Kryfo가 이 컴퓨터에 보관한 모든 것이 삭제돼요. 채팅, 연락처, 미디어, 숨긴 채팅, 내 세 단어까지요. 다른 곳에 저장한 백업 파일은 건드리지 않아요.';

  @override
  String get bootFailedStartFreshNext => '계속';

  @override
  String get bootFailedStartFreshSure => '이 휴대폰의 모든 것을 삭제할까요?';

  @override
  String get bootFailedStartFreshSureDesk => '이 컴퓨터의 모든 것을 삭제할까요?';

  @override
  String get bootFailedStartFreshSureLine => '되돌릴 수 없어요. Kryfo가 닫혔다가 새로 설치한 상태로 다시 열려요.';

  @override
  String get bootFailedStartFreshYes => '삭제하고 처음부터 시작';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Kryfo가 읽을 수 있는 링크가 아니에요';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$who님을 추가할까요?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return '$who님과 이야기하자는 초대예요. 링크가 어디서 왔는지 알 때만 추가하세요.';
  }

  @override
  String get kryfoLinkTextAddThem => '추가하기';

  @override
  String get kryfoLinkTextNotNow => '나중에';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$who님은 이미 추가되어 있어요';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return '내 채팅에서 $who 이름으로 부르는 사람이 있는데, 이 링크는 다른 사람에게서 왔어요. 어디서 왔는지 알 때만 추가하세요.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomName 들어가기';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo 링크';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$who님 추가';
  }

  @override
  String get kryfoLinkTextBurnerRoom => '일회용 방';

  @override
  String get kryfoLinkTextThisRoomHasClosed => '이 방은 끝났어요';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return '$time 뒤 끝나요';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: '$time 뒤 끝나요 · 최대 $capString명',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => '들어가기';

  @override
  String get kryfoLinkTextYouJoinUnderA => '이 방만을 위해 만든 키로 들어가요. 방 안의 누구도 내 세 단어를 볼 수 없어요.';

  @override
  String get linkStubFetchedOverTorBy => 'Tor로 가져옴 · 내 기기에서';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tor로 가져옴 · 상대 기기에서';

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
  String get mediaBubblesFile => '파일';

  @override
  String get mediaBubblesAudioUnavailable => '오디오를 재생할 수 없어요';

  @override
  String get mediaBubblesHidden => '숨김';

  @override
  String get mediaBubblesPlaying => '재생 중';

  @override
  String get mediaBubblesSendPhoto => '사진 보내기';

  @override
  String get mediaBubblesAddACaption => '설명 추가…';

  @override
  String get motionStandby => '대기';

  @override
  String get motionConnecting => '연결 중';

  @override
  String get motionBuilding => '구축 중';

  @override
  String get motionPublishing => '게시 중';

  @override
  String get motionReady => '준비 완료';

  @override
  String get motionPreparingToConnect => '연결 준비 중';

  @override
  String get motionFindingAPrivatePath => '비공개 경로를 찾는 중';

  @override
  String get motionCarvingThePath => '경로를 내는 중';

  @override
  String get motionAnnouncingYourArrival => '도착을 알리는 중';

  @override
  String get motionYouReAnonymous => '익명 상태예요';

  @override
  String get motionReadyToChat => '채팅할 수 있어요';

  @override
  String get motionTorIsStartingIn => 'Tor가 백그라운드에서 시작하고 있어요. 연결이 생기면서 이 그림에 불이 켜져요.';

  @override
  String get motionMakingAFreshRoute => '익명 릴레이를 거치는 새 경로를 만드는 중이에요.';

  @override
  String get motionBouncingThroughRelaysSo => '릴레이를 거쳐 다니기 때문에 아무도 나까지 거슬러 올 수 없어요.';

  @override
  String get motionTellingTheNetworkYou => '어디 있는지는 밝히지 않고, 온라인이라는 걸 네트워크에 알리는 중이에요.';

  @override
  String get motionYourIpIsHidden => '내 IP는 숨겨져 있어요. 내 Kryfo를 아는 사람만 나에게 연락할 수 있어요.';

  @override
  String get motionAddressFinishing => '메시지는 이미 Tor로 나가요. 비공개 주소는 백그라운드에서 마무리돼요.';

  @override
  String get motionBuilding2 => '구축 중';

  @override
  String get motionOpen => '열림';

  @override
  String get motionLive => '작동 중';

  @override
  String motionCircuit(Object circuit) {
    return '회선 · *$circuit*';
  }

  @override
  String get motionDelivered => '전달됨';

  @override
  String get motionSent => '보냄';

  @override
  String get motion1Hop => '1홉';

  @override
  String get motion3Hops => '3홉';

  @override
  String get movedStripThisKryfoHasMoved => '이 Kryfo는 다른 기기로 옮겨졌어요. 여기서 보낸 건 아무에게도 닿지 않아요.';

  @override
  String get navBarChats => '채팅';

  @override
  String get navBarTools => '도구';

  @override
  String get navBarSupport => '후원';

  @override
  String get navBarMe => '나';

  @override
  String get pairCodePanelPuttingYourInviteIn => '초대를 준비하는 중';

  @override
  String get pairCodePanelYourInviteIsNot => '초대가 아직 준비되지 않았어요';

  @override
  String get pairCodePanelWorking => '처리 중';

  @override
  String get pairCodePanelBurned => '그 코드는 사라졌어요. 상대가 준비되면 새 코드를 만드세요.';

  @override
  String get pairCodePanelCodeCopied => '코드 복사됨';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return '$mm:$ss 뒤 사라져요';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => '상대가 추가를 누르고, 코드를 고른 다음 이걸 입력해요.';

  @override
  String pinsPinnedMessages(Object count) {
    return '고정된 메시지 · $count';
  }

  @override
  String get pinsPinnedMessages2 => '고정된 메시지';

  @override
  String get pinsPhoto => '사진';

  @override
  String get pinsVoiceMessage => '음성 메시지';

  @override
  String get pinsMessage => '메시지';

  @override
  String pinsToday(Object hm) {
    return '오늘 · $hm';
  }

  @override
  String get pinsPinned => '고정됨';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength/$kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => '아직 고정된 게 없어요. 메시지를 길게 누르고 고정을 고르면, 채팅의 모두를 위해 여기에 놓여요.';

  @override
  String get pinsJump => '이동';

  @override
  String get pinsUnpin => '고정 해제';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · Tor로 가져옴';
  }

  @override
  String get previewStripDropThePreview => '미리보기 빼기';

  @override
  String get previewStripAddPreview => '미리보기 추가';

  @override
  String get previewStripFetchingOverTor => 'Tor로 가져오는 중…';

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
  String get torBootSplashNoShortcutsNoTraces => '지름길도, 흔적도 없이';

  @override
  String get torBootSplashTheNetworkThatKeeps => '내 사생활을 지켜 주는 네트워크를 준비하고 있어요';

  @override
  String get torBootSplashMadeOnThisPhone => '이 휴대폰에서 만들었어요. 어디에도 보내지 않아요.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => '이 컴퓨터에서 만들었어요. 어디에도 보내지 않아요.';

  @override
  String get torBootSplashFirstLaunchTakesA => '처음 실행할 때는 조금 걸려요 · 시작할 때만';

  @override
  String get torBootSplashTakingLonger => '평소보다 오래 걸리고 있어요';

  @override
  String get torBootSplashHopEntry => '입구';

  @override
  String get torBootSplashHopMiddle => '중간';

  @override
  String get torBootSplashHopExit => '출구';

  @override
  String get videoBubbleNothingHereOpensThat => '여기서 열 수 있는 앱이 없어요 · 대신 공유해요';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => '동영상';

  @override
  String get notificationsChannelName => '메시지';

  @override
  String get cameraClose => '닫기';

  @override
  String get cameraFlash => '플래시';

  @override
  String get cameraPhoto => '사진';

  @override
  String get cameraVideo => '동영상';

  @override
  String get cameraRetake => '다시 찍기';

  @override
  String get seenIntroductions => '소개';

  @override
  String get donateAddress => '주소';

  @override
  String get donateCopy => '복사';

  @override
  String get donateDone => '완료';

  @override
  String get donateTierSupporter => '서포터';

  @override
  String get donateTierPatron => '후원자';

  @override
  String get donateTierGuardian => '수호자';

  @override
  String get chatBlock => '차단';

  @override
  String get chatDecline => '거절';

  @override
  String get chatAccept => '수락';

  @override
  String get bridgesConnecting => '연결 중';

  @override
  String get restoreMade => '만든 날짜';

  @override
  String get restoreContacts => '연락처';

  @override
  String get restoreMessages => '메시지';

  @override
  String get restoreAttachments => '첨부 파일';

  @override
  String get restoreHiddenChats => '숨긴 채팅';

  @override
  String get restoreHiddenFollow => '숨긴 채팅은 마지막에 직접 정하는 새 숨긴 채팅 PIN으로 열려요.';

  @override
  String get restoreChooseHiddenPin => '이 백업에는 숨긴 채팅이 있어요. 숨긴 채팅 PIN을 정해 주세요.';

  @override
  String get restoreHiddenLockFirst => '숨긴 채팅에는 앱 잠금이 필요해요. 그래서 먼저 Kryfo 전용 PIN을 정해요.';

  @override
  String get profileIdentity => '신원';

  @override
  String get avatarPickerShape => '모양';

  @override
  String get avatarPickerColour => '색상';

  @override
  String get avatarPickerTurn => '회전';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $countString개 중 $nString번째';
  }

  @override
  String get avatarPickerYourInitial => '내 이니셜';

  @override
  String get transportStatus => '상태';

  @override
  String get transportBootstrap => '부트스트랩';

  @override
  String get transportNetwork => '네트워크';

  @override
  String get transportConnectivity => '연결성';

  @override
  String get transportRelays => '릴레이';

  @override
  String get transportTraffic => '트래픽';

  @override
  String get transportContacts => '연락처';

  @override
  String get transportKnown => '알려짐';

  @override
  String get transportListening => '수신 대기 중';

  @override
  String get transportMemory => '메모리';

  @override
  String get settingsConnected => '연결됨';

  @override
  String get settingsOn => '켜짐';

  @override
  String get settingsOff => '꺼짐';

  @override
  String get settingsPaused => '일시 중지';

  @override
  String get settingsCoverFast => '빠름 모드에서 일시 중지';

  @override
  String get settingsCoverAlwaysOn => '항상 켜짐 필요';

  @override
  String get settingsCoverSaver => '데이터 절약 모드 중 일시 중지';

  @override
  String get settingsCoverPush => '푸시 후 잠시 일시 중지';

  @override
  String get settingsCoverOffline => '오프라인이라 일시 중지';

  @override
  String get settingsCoverStarting => '시작 중…';

  @override
  String get settingsCoverStartingLine => '서버가 준비되기를 기다리는 중';

  @override
  String get coverInfoLabel => '가벼운 더미 트래픽 정보';

  @override
  String get coverInfoBody => 'Kryfo를 사용하는 동안 내 받은편지함으로 작은 더미 메시지를 보내 실제 메시지를 알아보기 어렵게 합니다.';

  @override
  String get coverInfoRunsWhen => '작동 조건:';

  @override
  String get coverInfoPrivate => '비공개 모드가 켜져 있음';

  @override
  String get coverInfoSaverOff => '데이터 절약 모드가 꺼져 있음';

  @override
  String get coverInfoOpen => 'Kryfo가 열려 있음 (PC에서는 트레이 포함)';

  @override
  String get coverInfoGotIt => '알겠어요';

  @override
  String get coverInfoMet => '예';

  @override
  String get coverInfoNotMet => '지금은 아님';

  @override
  String get settingsNotifications => '알림';

  @override
  String get settingsPrivacy => '개인정보';

  @override
  String get settingsSecurity => '보안';

  @override
  String get settingsBackup => '백업';

  @override
  String get settingsProtectBackup => '백업';

  @override
  String get settingsBackupNotYet => '아직 없음';

  @override
  String get settingsBackupToday => '오늘';

  @override
  String get settingsBackupYesterday => '어제';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => '음성';

  @override
  String get settingsAbout => '정보';

  @override
  String get wallpaperGradients => '그라데이션';

  @override
  String get wallpaperPatterns => '패턴';

  @override
  String get wallpaperMoods => '분위기';

  @override
  String get confirmSheetKeep => '유지';

  @override
  String get confirmSheetSave => '저장';

  @override
  String get confirmSheetCancel => '취소';

  @override
  String get bridgesFoundAVolunteer => '자원봉사자를 찾았어요. 연결 중';

  @override
  String get bridgesScanABridgeCode => '브리지 코드 스캔';

  @override
  String get settingsBridgesForNetworksThat => '브리지, Tor를 막는 네트워크용';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor 프로젝트에 연결할 수 없어요';

  @override
  String get torBootSplashConnect => '연결';

  @override
  String get bridgesOffline => '오프라인';

  @override
  String get bridgesNothingGotThrough => '아무것도 연결되지 않았어요';

  @override
  String get bridgesPasteABridge => '브리지 붙여넣기';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo가 Tor 프로젝트에 브리지를 요청해서 차단을 우회할 수 있어요.';

  @override
  String get bridgesNotNeededRightNow => '지금은 필요 없어요';

  @override
  String get bridgesBuiltInBridges => '기본 브리지';

  @override
  String get bridgesKryfoCanGetAround => '이제 Kryfo가 Tor 차단을 우회할 수 있어요';

  @override
  String get bridgesThatSNotABridge => '브리지 줄이 아니에요';

  @override
  String get transportBridgeError => '마지막 오류';

  @override
  String get bridgesDirect => '직접 연결';

  @override
  String get bridgesAskingTheTorProject => '여기서 되는 방법을 Tor 프로젝트에 묻는 중…';

  @override
  String get bridgesNoneOfTheseAre => 'Kryfo가 읽을 수 있는 브리지 줄이 하나도 없어요.';

  @override
  String get bridgesAutomatic => '자동';

  @override
  String get bridgesStraightToTor => 'Tor에 바로 연결, 브리지 필요 없음';

  @override
  String get bridgesKryfoConnectsAsSoon => '다시 온라인이 되면 Kryfo가 바로 연결해요.';

  @override
  String get bridgesMore => '더 보기';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return '다른 방법을 시도하는 중… ($attempt/$attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => '자원봉사자 찾는 중';

  @override
  String get bridgesFastestWhereTorIsnt => 'Tor가 막히지 않은 곳에서 가장 빨라요. Kryfo는 Tor 밖으로는 절대 연결하지 않아요.';

  @override
  String get transportBridgePhase => '단계';

  @override
  String get bridgesAsleepBetweenCheckIns => '정기 확인 사이 대기 중';

  @override
  String get bridgesThroughABridge => '브리지 경유';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor 프로젝트에 새 브리지를 요청하는 중';

  @override
  String get bridgesBuiltIn => '기본';

  @override
  String get bridgesPasteOrScanALineDesk => 'Tor 프로젝트나 믿을 수 있는 사람에게 받은 줄을 붙여넣으세요.';

  @override
  String get bridgesDetails => '자세히';

  @override
  String get transportBridgeMode => '브리지';

  @override
  String get bridgesYourBridgeCouldNot => '브리지를 시작할 수 없어요';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo는 브리지 없이 연결하느니 오프라인으로 있어요.';

  @override
  String get bridgesSignInToThisWifi => '이 Wi-Fi에 로그인';

  @override
  String get bridgesThisNetworkWantsA => '이 네트워크는 먼저 로그인해야 해요. 로그인하면 Kryfo가 연결해요.';

  @override
  String get bridgesThisNetworkWantsADesk => '이 네트워크는 먼저 로그인해야 해요. 브라우저에서 로그인하거나 컴퓨터의 네트워크 연결을 확인하세요. 로그인하면 Kryfo가 연결해요.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Wi-Fi 로그인 기다리는 중';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi 설정 열기';

  @override
  String get bridgesUsingBuiltIn => '기본 브리지 사용 중';

  @override
  String get bridgesUsingSnowflake => 'Snowflake 사용 중';

  @override
  String get bridgesUsingTorProject => 'Tor 프로젝트의 브리지 사용 중';

  @override
  String get bridgesBridgeRemoved => '브리지 삭제됨';

  @override
  String get bridgesUndo => '실행 취소';

  @override
  String bridgesRemoveBridgeN(String n) {
    return '브리지 $n 삭제';
  }

  @override
  String get bridgesTurnOnAutomatic => '자동 켜기';

  @override
  String get bridgesPasteABridgeLine => '브리지 줄 붙여넣기';

  @override
  String get bridgesInUse => '사용 중';

  @override
  String get bridgesPasteTheLineThey => '브리지 줄을 붙여넣거나 코드를 스캔하세요. 줄은 Tor 프로젝트나 아는 사람에게 받으세요.';

  @override
  String get bridgesYouReOnAMode => '지금 모드는 Tor를 쓰지 않아요. 다시 바꾸면 이 설정이 적용돼요.';

  @override
  String get bridgesPasteOrScanALine => 'Tor 프로젝트나 믿을 수 있는 사람에게 받은 줄을 붙여넣거나 스캔하세요.';

  @override
  String get bridgesNothingYet => '아직 없음';

  @override
  String get torBootSplashIfTorIsBlocked => '있는 곳에서 Tor가 막혀 있거나 감시당하고 있다면 Kryfo는 브리지를 통해 시작할 수 있어요.';

  @override
  String get bridgesScanACode => '코드 스캔';

  @override
  String get bridgesSwitchToAutomatic => '자동으로 바꾸기';

  @override
  String get bridgesClockWrong => '휴대폰의 날짜나 시간이 잘못된 것 같아요';

  @override
  String get bridgesClockWrongDesk => '컴퓨터의 날짜나 시간이 잘못된 것 같아요';

  @override
  String get bridgesClockWrongFix => '휴대폰 설정에서 고쳐 주세요.';

  @override
  String get bridgesClockWrongFixDesk => '컴퓨터 설정에서 고쳐 주세요.';

  @override
  String get torBootSplashTorIsBlockedHere => '여기서는 Tor가 막혀 있거나 감시당하고 있어요';

  @override
  String get torBootSplashStartThroughABridge => '브리지로 시작';

  @override
  String get torBootSplashNeverTriesTorPlainly => '여기서 Kryfo는 Tor에 그대로 연결하지 않아요. 되는 브리지를 찾거나, 다음 단계에서 직접 고를 수 있어요.';

  @override
  String get bridgesTryingAnotherWay => '다른 방법 시도 중…';

  @override
  String get bridgesFindingAWayIn => '연결할 방법 찾는 중…';

  @override
  String get bridgesGoesThroughAVolunteer => '자원봉사자의 컴퓨터를 거쳐요. 막기 어렵지만 시작이 느려요.';

  @override
  String get bridgesTorSeemsBlocked => '이 네트워크에서 Tor가 막힌 것 같아요';

  @override
  String get bridgesTorIsBlockedOnThis => '이 네트워크에서 Tor가 막혀 있어요';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 중 $countString개 줄을 Kryfo가 읽을 수 없어요',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, 브리지 없음';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo가 지금 있는 곳에서 되는 방법을 찾아요.';

  @override
  String get bridgesTorVpnLine => 'Orbot 같은 Tor VPN 안에서는 Kryfo가 브리지로 시작해요.';

  @override
  String get bridgesThisBridgeIsnTGetting => '이 브리지로는 연결되지 않아요';

  @override
  String get bridgesBridgesTheTorProject => '전에 Tor 프로젝트에서 받은 브리지예요.';

  @override
  String get bridgesConnectingDots => '연결 중…';

  @override
  String get bridgesNotNow => '나중에';

  @override
  String get bridgesObfs4BridgesThatCome => 'Kryfo에 들어 있는 브리지예요(obfs4). 빨리 시도할 수 있지만 자주 막혀요.';

  @override
  String get bridgesYourNetworkMayBe => '네트워크가 제한되어 있을 수 있어요';

  @override
  String get bridgesCheckingForMessages => '메시지 확인 중…';

  @override
  String get bridgesSavedLines => '저장된 줄';

  @override
  String get bridgesPasteTheLineTheyDesk => '브리지 줄을 붙여넣으세요. 줄은 Tor 프로젝트나 아는 사람에게 받으세요.';

  @override
  String get bridgesPastedLower => '붙여넣음';

  @override
  String get bridgesAlmostThere => '거의 다 됐어요';

  @override
  String get bridgesUseThisBridge => '이 브리지 사용';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '브리지 $countString개 사용',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => '방식';

  @override
  String get bridgesPointAtTheBridge => '브리지 QR 코드를 비춰 주세요';

  @override
  String get bridgesConnectingThroughYourBridge => '내 브리지로 연결 중…';

  @override
  String get bridgesThisLineIsTooLong => '이 줄은 너무 길어서 Tor가 쓸 수 없어요.';

  @override
  String get bridgesAutomaticFindsAWay => 'Tor가 막히면 자동이 알아서 방법을 찾아요. 브리지를 찾으려고 Kryfo가 Tor 프로젝트에 물어볼 수 있어요. 동의할 때만요.';

  @override
  String get bridgesFromTheTorProjectLower => 'Tor 프로젝트에서 받음';

  @override
  String get bridgesBridgesGoDeadWithout => '브리지는 예고 없이 작동을 멈출 수 있어요. 자동이 다른 방법을 찾을 수 있어요.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Tor가 막히면 자동이 내 나라에서 되는 방법을 Tor 프로젝트에 물어봐요.';

  @override
  String get bridgesPlainAdvice => 'Kryfo가 브리지를 자동으로 골라요. Snowflake와 WebTunnel은 대부분의 곳에서 작동해요. 하나가 연결되지 않으면 다른 것을 시도하거나, Tor 프로젝트에서 비공개 브리지를 받거나, 친구에게 브리지 줄을 부탁하세요.';

  @override
  String get bridgesPrivateHint => '자동으로 연결되지 않나요? Tor 프로젝트에서 비공개 브리지를 받아 아래에 붙여넣으세요.';

  @override
  String get bridgesPrivateWebsite => '웹사이트';

  @override
  String get bridgesPrivateEmail => '이메일';

  @override
  String get bridgesPrivateEmailFrom => 'Gmail이나 Riseup에서 보내세요';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$what 복사';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what 복사됨';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$what 열기';
  }

  @override
  String get bridgesWatchedTitle => '내 네트워크가 감시당하고 있어요';

  @override
  String get bridgesWatchedLine => 'Kryfo는 브리지 없이 Tor를 절대 시도하지 않아요.';

  @override
  String get bridgesWatchedFastCost => '내가 Kryfo를 쓰는 것을 네트워크가 볼 수 있어요.';

  @override
  String get bridgesWatchedDirectCost => '내가 Tor를 쓰는 것을 네트워크가 볼 수 있어요.';

  @override
  String get bridgesWatchedNowAuto => '이제 자동이에요. Tor는 항상 브리지로 시작해요';

  @override
  String get bridgesAskTorProject => 'Tor 프로젝트에 묻기';

  @override
  String get bridgesTooLongForTor => '너무 길어서 Tor가 쓸 수 없음';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo가 이 줄을 쓸 수 없어요';

  @override
  String get bridgesTryAutomatic => '자동 시도';

  @override
  String get bridgesNoInternet => '인터넷 없음';

  @override
  String get bridgesConnection => '연결';

  @override
  String get bridgesGetABridge => '브리지 받기';

  @override
  String get languageTitle => '언어';

  @override
  String get languageMatchPhone => '휴대폰 설정 따르기';

  @override
  String get languageMatchPhoneDesk => '시스템 설정 따르기';

  @override
  String languageMatchPhoneValue(Object language) {
    return '휴대폰 설정 따르기($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return '시스템 설정 따르기($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo가 새 언어로 다시 그려지고 채팅 화면이 열려요.';

  @override
  String languageButton(Object language) {
    return '언어: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo 켜짐';

  @override
  String get androidServiceText => '메시지가 도착하도록 암호화된 연결을 열어 두고 있어요';

  @override
  String get androidChannelName => '연결 유지';

  @override
  String get androidChannelDescription => 'Kryfo를 닫아도 암호화된 메시지가 도착하도록 연결을 유지해요. 이 기능을 끄면 메시지를 받지 못해요.';

  @override
  String get videoViewerPlay => '재생';

  @override
  String get videoViewerPause => '일시 중지';

  @override
  String get videoViewerPlayAgain => '다시 재생';

  @override
  String get videoViewerCannotPlay => '이 휴대폰에서는 이 동영상을 여기서 재생할 수 없어요.';

  @override
  String get videoViewerCannotPlayDesk => '이 컴퓨터에서는 이 동영상을 여기서 재생할 수 없어요.';

  @override
  String get videoViewerOpenElsewhere => '다른 앱으로 열기';

  @override
  String get photoKnowsLookedFor => '찾아본 항목';

  @override
  String get photoKnowsNotInIt => '없음';

  @override
  String get languageNameEn => '영어';

  @override
  String get languageNameDe => '독일어';

  @override
  String get languageNameFr => '프랑스어';

  @override
  String get languageNameEs => '스페인어';

  @override
  String get languageNamePt => '포르투갈어(브라질)';

  @override
  String get languageNameIt => '이탈리아어';

  @override
  String get languageNameRu => '러시아어';

  @override
  String get languageNameUk => '우크라이나어';

  @override
  String get languageNameTr => '튀르키예어';

  @override
  String get languageNameZh => '중국어(간체)';

  @override
  String get languageNameZhHant => '중국어(번체)';

  @override
  String get languageNameVi => '베트남어';

  @override
  String get languageNameId => '인도네시아어';

  @override
  String get languageNameFa => '페르시아어';

  @override
  String get languageNameAr => '아랍어';

  @override
  String get languageNameHi => '힌디어';

  @override
  String get languageNamePl => '폴란드어';

  @override
  String get languageNameJa => '일본어';

  @override
  String get languageNameKo => '한국어';

  @override
  String get languageNameBn => '벵골어';

  @override
  String get languageNameMy => '미얀마어';

  @override
  String get languageNameUr => '우르두어';

  @override
  String get languageNameAm => '암하라어';

  @override
  String get languageLaterLine => '설정에서 언제든 바꿀 수 있어요.';

  @override
  String get plusAdd => '채팅에 추가';

  @override
  String get plusPhotos => '사진 및 동영상';

  @override
  String get plusFile => '파일';

  @override
  String get plusIntroduce => '누군가 소개하기';

  @override
  String get plusSendFile => '파일 보내기';

  @override
  String get pollAttach => '투표';

  @override
  String get pollNewTitle => '새 투표';

  @override
  String get pollQuestionHint => '그룹에 무엇이든 물어보세요';

  @override
  String get pollOptionsLabel => '선택지';

  @override
  String pollOptionHint(Object n) {
    return '선택지 $n';
  }

  @override
  String get pollAddOption => '선택지 추가';

  @override
  String get pollMaxLine => '선택지는 최대 12개예요.';

  @override
  String get pollMultiple => '복수 선택';

  @override
  String get pollMultipleLine => '여러 개를 고를 수 있어요.';

  @override
  String get pollSend => '투표 보내기';

  @override
  String get pollKind => '투표';

  @override
  String get pollKindMulti => '투표 · 복수 선택';

  @override
  String get pollKindClosed => '최종 결과';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count표',
      zero: '아직 투표 없음',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => '투표하기';

  @override
  String get pollTakeBack => '내 투표 취소';

  @override
  String get pollClose => '투표 종료';

  @override
  String get pollCloseTitle => '이 투표를 종료할까요?';

  @override
  String get pollCloseLine => '모두가 최종 결과를 보게 되고, 이후에는 아무도 투표할 수 없어요.';

  @override
  String get pollCloseYes => '종료';

  @override
  String pollPreview(Object question) {
    return '투표: $question';
  }

  @override
  String get pollWhoVoted => '투표한 사람';

  @override
  String get pollNobody => '아직 아무도 없음';

  @override
  String get pollYou => '나';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => '하나 고르기';

  @override
  String get pollPickSeveral => '하나 이상 고르기';

  @override
  String get searchHint => '채팅과 메시지 검색';

  @override
  String get searchFilterAll => '전체';

  @override
  String get searchFilterPhotos => '사진';

  @override
  String get searchFilterVideos => '동영상';

  @override
  String get searchFilterFiles => '파일';

  @override
  String get searchFilterLinks => '링크';

  @override
  String get searchChats => '채팅';

  @override
  String get searchMessages => '메시지';

  @override
  String get searchIntroTitle => '내 채팅 검색';

  @override
  String get searchIntroLine => '이름, 단어, 사진, 파일, 링크를 찾을 수 있어요. 검색은 이 휴대폰에서 이루어지고 어디에도 아무것도 보내지 않아요.';

  @override
  String get searchIntroLineDesk => '이름, 단어, 사진, 파일, 링크를 찾을 수 있어요. 검색은 이 컴퓨터에서 이루어지고 어디에도 아무것도 보내지 않아요.';

  @override
  String get searchNothing => '결과 없음';

  @override
  String get searchNothingLine => '다른 단어나 다른 필터로 시도해 보세요.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 일치',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 더 보기',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return '이전 메시지 추가 중 · $share';
  }

  @override
  String get searchClear => '지우기';

  @override
  String get handleShowInSearch => '검색에 나 표시';

  @override
  String handleShownAs(Object name) {
    return '$name(으)로 표시됨';
  }

  @override
  String get handleNameInSearch => '검색에 보일 이름';

  @override
  String get handleNameInSearchLine => '선택 사항이에요. 누군가 검색하면 사용자 이름 옆에 표시돼요. 누구나 이 사용자 이름을 찾아 나에게 메시지를 보낼 수 있어요.';

  @override
  String get handleNameHint => '내 이름, 또는 비워 두기';

  @override
  String get handleShowMe => '표시하기';

  @override
  String get handleSearchOff => '검색에서 빠졌어요';

  @override
  String handleSearchOn(Object handle) {
    return '검색에 @$handle(으)로 표시돼요';
  }

  @override
  String get handleRegistryFailed => '등록 서버에 연결할 수 없어요.\n잠시 후 다시 시도해 주세요.';

  @override
  String get handleStillReaching => '아직 등록 서버에 연결하는 중이에요.\nTor를 거치면 시간이 좀 걸릴 수 있어요.';

  @override
  String get handleSearchNeedsTor => '사용자 이름 검색에는 Tor가 필요해요. 그동안 QR이나 링크로 추가하세요.';

  @override
  String get handleNeedsTor => '사용자 이름은 Tor를 거쳐요.\nTor가 연결되면 쓸 수 있어요.';

  @override
  String get handleRegistryBusy => '등록 서버가 바빠요.\n잠시 후 다시 시도해 주세요.';

  @override
  String get handleRefusedFull => '등록 서버가 거절했어요: 지금은 가득 찼어요.';

  @override
  String get handleRefusedOlder => '등록 서버가 거절했어요: 이미 더 최근 변경이 있어요.\n시계를 확인하고 다시 시도해 주세요.';

  @override
  String get handleRefusedBadInvite => '등록 서버가 거절했어요: 초대를 읽을 수 없어요.';

  @override
  String get handleRefusedNotYourInvite => '등록 서버가 거절했어요: 내 키로 만든 초대가 아니에요.';

  @override
  String get handleRefusedUpdate => '등록 서버가 거절했어요: 이 Kryfo 버전은 너무 오래됐어요.\n사용자 이름을 쓰려면 Kryfo를 업데이트하세요.';

  @override
  String get handleRefused => '등록 서버가 거절했어요.';

  @override
  String get handleGetABridge => '브리지 받기';

  @override
  String get handleCheckClock => '휴대폰의 날짜와 시간을 확인한 뒤 다시 시도해 주세요.';

  @override
  String get handleCheckClockDesk => '컴퓨터의 날짜와 시간을 확인한 뒤 다시 시도해 주세요.';

  @override
  String get searchPeople => '사람';

  @override
  String searchPeopleAsk(Object query) {
    return '공개 사용자 이름에서 “$query” 찾기';
  }

  @override
  String get searchPeopleLine => 'Tor로 물어봐요. 등록처는 그 기록을 남기지 않아요.';

  @override
  String get searchPeopleNone => '일치하는 공개 사용자 이름이 없어요';

  @override
  String get searchPeopleOffline => 'Tor가 아직 준비되지 않았어요';

  @override
  String get searchPeopleBusy => '지금은 검색이 너무 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get searchPeopleUnreachable => '등록처에 연결할 수 없어요';

  @override
  String get peopleVerified => '확인된 사용자 이름';

  @override
  String get peopleAdd => '추가';

  @override
  String peopleFingerprint(Object fp) {
    return '키 지문 · $fp';
  }

  @override
  String get peopleFingerprintLine => '상대 앱에 보이는 것과 같은지 확인하세요.';

  @override
  String get peopleAdding => '추가하는 중…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return '$handle 이름을 등록한 사람이 없어요';
  }

  @override
  String get handleThatHandleIsTaken => '그 사용자 이름은 이미 사용 중이에요';

  @override
  String get pinPickDifferent => '다른 PIN을 고르세요';

  @override
  String get lockFingerAfterPin => '지문을 다시 쓰려면 PIN을 한 번 입력하세요.';

  @override
  String get lockFingerLockedOut => '지문 시도가 너무 많았어요. PIN을 쓰거나, 휴대폰 자체 화면 잠금으로 한 번 잠금 해제하면 다시 지문을 쓸 수 있어요.';

  @override
  String get lockFingerRefused => '휴대폰이 Kryfo의 지문 잠금 해제를 유지하지 못해서 꺼 두었어요. PIN은 그대로 쓸 수 있어요.';

  @override
  String get lockFingerTryAgain => '방금 휴대폰이 바빴어요. 지문을 다시 시도하거나 PIN을 쓰세요.';

  @override
  String get pinsFingerRefused => '휴대폰이 Kryfo의 지문 잠금 해제를 켜지 못했어요. PIN은 그대로 쓸 수 있어요.';

  @override
  String get pinsAdvanced => '고급 보호';

  @override
  String get pinsAdvancedLine => '누군가 휴대폰 잠금을 풀라고 강요할 때를 위해.';

  @override
  String get pinsAdvancedLineDesk => '누군가 컴퓨터 잠금을 풀라고 강요할 때를 위해.';

  @override
  String get pinsWipeLine => '잠금 화면에서 입력하면 이 휴대폰에서 Kryfo를 완전히 지워요.';

  @override
  String get pinsWipeLineDesk => '잠금 화면에서 입력하면 이 컴퓨터에서 Kryfo를 완전히 지워요.';

  @override
  String get pinsDecoyPin => '위장 PIN';

  @override
  String get pinsDecoyLine => '방금 설치한 것 같은 빈 Kryfo를 열어요.';

  @override
  String get pinsChangeDecoyPin => '위장 PIN 바꾸기';

  @override
  String get pinsRemoveTheDecoyPin => '위장 PIN을 없앨까요?';

  @override
  String get pinsTheDecoyGoes => '위장 PIN이 여는 빈 Kryfo도 함께 사라져요.';

  @override
  String get pinsTurnOffWithDecoy => '모든 PIN이 사라지고, 위장과 그 Kryfo, 숨긴 채팅도 함께 사라져요. 내 휴대폰을 손에 쥔 누구나 나로서 Kryfo를 열 수 있어요.';

  @override
  String get pinsTurnOffWithDecoyDesk => '모든 PIN이 사라지고, 위장과 그 Kryfo, 숨긴 채팅도 함께 사라져요. 내 컴퓨터 앞에 있는 누구나 나로서 Kryfo를 열 수 있어요.';

  @override
  String get pinsHowThisWorks => '작동 방식';

  @override
  String get flowEnterYourPin => 'PIN 입력';

  @override
  String get flowEnterYourPinLine => 'Kryfo를 여는 PIN이에요.';

  @override
  String get flowWipeTitle => '삭제 PIN';

  @override
  String get flowWipe1 => '잠금 화면에서 PIN 대신 입력하면 이 휴대폰에서 Kryfo를 완전히 지우고 닫아요. 지켜보는 사람에게는 앱이 그냥 멈춘 것처럼 보여요.';

  @override
  String get flowWipe1Desk => '잠금 화면에서 PIN 대신 입력하면 이 컴퓨터에서 Kryfo를 완전히 지우고 닫아요. 지켜보는 사람에게는 앱이 그냥 멈춘 것처럼 보여요.';

  @override
  String get flowWipe2 => '모든 채팅과 내 신원, 위장이 있다면 그것까지 함께 지워져요.';

  @override
  String get flowWipeChoose => '삭제 PIN 정하기';

  @override
  String get flowWipeDone => '삭제 PIN 설정됨';

  @override
  String get flowWipeDoneLine => '잠금 화면에는 그게 있다는 표시가 전혀 없어요.';

  @override
  String get flowDecoyTitle => '위장 PIN';

  @override
  String get flowDecoy1 => '방금 설치한 것 같은 빈 Kryfo를 열어요.';

  @override
  String get flowDecoyFinger => '위장 PIN이 설정된 동안 이 앱은 PIN으로만 열려요. 위장에서 지문을 켜 두면, 지문은 위장만 열고 이 앱은 절대 열지 않아요.';

  @override
  String get flowDecoyDigits => 'PIN과 같은 자릿수를 쓰세요. 지켜보는 사람이 점 개수를 셀 수 있으니까요.';

  @override
  String get flowDecoyShade => '이미 알림창에 있던 알림은 이미 보였어요. 위장이 열려 있는 동안에는 새 알림이 나타나지 않아요.';

  @override
  String get flowDecoyShadeDesk => '이미 화면에 있던 알림은 이미 보였어요. 위장이 열려 있는 동안에는 새 알림이 나타나지 않아요.';

  @override
  String get flowDecoyChoose => '위장 PIN 정하기';

  @override
  String get flowDecoyDone => '위장 PIN 설정됨';

  @override
  String get flowDecoyDoneLine => '잠금 화면에서 입력하면 빈 Kryfo가 열려요. 나오려면 다른 앱으로 전환한 뒤 PIN을 입력하세요.';

  @override
  String get flowLaw => '어떤 나라에서는 휴대폰 잠금 해제를 거부하거나 당국에 데이터를 숨기는 것 자체가 범죄예요. 가는 곳의 법을 알아 두세요.';

  @override
  String get flowLawDesk => '어떤 나라에서는 기기 잠금 해제를 거부하거나 당국에 데이터를 숨기는 것 자체가 범죄예요. 가는 곳의 법을 알아 두세요.';

  @override
  String get howWipe => '잠금 화면에서 삭제 PIN을 입력하면 모든 채팅, 내 신원, 위장을 완전히 지운 뒤 Kryfo를 닫아요. 잘못 입력해서 키패드가 잠시 멈춰 있는 동안에도 작동해요.';

  @override
  String get howDecoy => '위장 PIN은 자기만의 세 단어를 가진 두 번째 빈 Kryfo를 열어요. 진짜 Kryfo로 오는 메시지는 뒤에서 조용히 계속 와요. 위장에서 나오려면 다른 앱으로 전환한 뒤 PIN을 입력하세요.';

  @override
  String get flowNotSet => '설정할 수 없었어요. 다시 시도해 주세요.';

  @override
  String get pinsHiddenChats => '숨긴 채팅';

  @override
  String get pinsHiddenLine => '고른 채팅은 숨긴 채팅 PIN을 입력할 때까지 보이지 않아요. 목록에도, 검색에도 없고, 알림도 없어요.';

  @override
  String get pinsSetUp => '설정';

  @override
  String get pinsChangeHiddenPin => '숨긴 채팅 PIN 바꾸기';

  @override
  String get pinsHideMoreChats => '채팅 더 숨기기';

  @override
  String get pinsRemoveHiddenChats => '숨긴 채팅 해제';

  @override
  String get pinsRemoveHiddenTitle => '숨긴 채팅을 해제할까요?';

  @override
  String get pinsRemoveHiddenLine => '채팅이 채팅 목록으로 돌아오고, 숨긴 채팅 PIN으로는 더 이상 아무것도 열리지 않아요.';

  @override
  String get pinsTurnOffHiddenFirst => '숨긴 채팅에는 앱 잠금이 필요해요. 먼저 숨긴 채팅을 해제하면 채팅 목록으로 돌아와요.';

  @override
  String get flowVaultTitle => '숨긴 채팅';

  @override
  String get flowVault1 => '숨길 채팅과 그룹을 고르세요. 평소 PIN은 그것들이 없는 Kryfo를 열어요. 숨긴 채팅 PIN은 숨긴 채팅까지 모두 열어요.';

  @override
  String get flowVault2 => '보이지 않는 동안에는 알림도 배지도 없어요. 메시지는 계속 오고, 숨긴 채팅 PIN을 입력할 때까지 봉해진 채 기다려요.';

  @override
  String get flowVaultFinger => '지문으로는 숨긴 채팅이 없는 Kryfo가 열려요.';

  @override
  String get flowVaultDigits => '평소 PIN도 6자리 이상으로 하세요. 지켜보는 사람이 점 개수를 셀 수 있으니까요.';

  @override
  String get flowVaultReplace => '이미 설정했나요? 숨긴 채팅 PIN으로 Kryfo를 열고 채팅 메뉴에서 채팅 숨기기를 고르세요. 이 휴대폰에 이미 있는 숨긴 채팅은 바뀌어요.';

  @override
  String get flowVaultReplaceDesk => '이미 설정했나요? 숨긴 채팅 PIN으로 Kryfo를 열고 채팅 메뉴에서 채팅 숨기기를 고르세요. 이 컴퓨터에 이미 있는 숨긴 채팅은 바뀌어요.';

  @override
  String get flowVaultChoose => '숨긴 채팅 PIN 정하기';

  @override
  String get flowVaultChooseLine => '6자리 이상.';

  @override
  String get flowEnterHiddenPinLine => '숨긴 채팅을 여는 PIN이에요.';

  @override
  String get flowVaultForgetTitle => '이 PIN을 기억하세요';

  @override
  String get flowVaultForget => '이 PIN을 잊으면 숨긴 채팅은 영영 사라져요. 아무도 되찾을 수 없어요.';

  @override
  String get flowVaultForgetOk => '알겠어요';

  @override
  String get flowVaultPickTitle => '숨길 채팅 고르기';

  @override
  String get flowVaultPickLine => '고른 채팅은 지금 채팅 목록에서 빠져요. 숨긴 채팅 PIN을 입력하면 다시 보여요.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채팅 $countString개 숨기기',
      zero: '아직 숨기지 않기',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => '아직 숨길 채팅이 없어요.';

  @override
  String get flowVaultBackupTitle => '지금 백업할까요?';

  @override
  String get flowBackupFirst => '먼저 백업할까요?';

  @override
  String get flowVaultBackupLine => '지금 만드는 백업에는 숨긴 채팅도 자체 암호 문구로 들어가요. 숨긴 채팅 PIN을 잊으면 되찾는 방법은 이것뿐이에요.';

  @override
  String get flowVaultBackupNow => '백업하기';

  @override
  String get flowVaultNotNow => '나중에';

  @override
  String get flowVaultDone => '숨긴 채팅 설정됨';

  @override
  String get flowVaultDoneLine => '보려면 잠금 화면에서 숨긴 채팅 PIN을 입력하세요. 다른 앱으로 전환하면 다시 보이지 않아요. 나중에 채팅을 더 숨기려면 그 PIN으로 Kryfo를 열고 채팅 메뉴에서 채팅 숨기기를 고르세요.';

  @override
  String get flowVaultChanged => '숨긴 채팅 PIN을 바꿨어요';

  @override
  String get flowVaultChangedLine => '숨긴 채팅은 새 PIN으로 열려요. 이전 PIN으로는 이제 아무것도 열리지 않아요.';

  @override
  String get howVault => '숨긴 채팅 PIN은 숨긴 채팅이 있는 Kryfo를 열고, 평소 PIN과 지문은 그것들이 없는 Kryfo를 열어요. 채팅을 더 숨기려면 그 PIN으로 Kryfo를 열고 채팅 숨기기를 고르세요. 숨긴 채팅을 다시 설정하면 이 휴대폰에 있던 것은 바뀌어요. 숨긴 채팅 PIN을 잊으면 영영 사라져요.';

  @override
  String get howVaultDesk => '숨긴 채팅 PIN은 숨긴 채팅이 있는 Kryfo를 열고, 평소 PIN은 그것들이 없는 Kryfo를 열어요. 채팅을 더 숨기려면 그 PIN으로 Kryfo를 열고 채팅 숨기기를 고르세요. 숨긴 채팅을 다시 설정하면 이 컴퓨터에 있던 것은 바뀌어요. 숨긴 채팅 PIN을 잊으면 영영 사라져요.';

  @override
  String get chatHide => '채팅 숨기기';

  @override
  String get groupHide => '그룹 숨기기';

  @override
  String get chatHidden => '숨김';

  @override
  String get chatHiddenToast => '채팅 목록에서 숨겼어요';

  @override
  String get chatShowInList => '채팅 목록에 표시';

  @override
  String get stickerOpen => '스티커';

  @override
  String get stickerRecent => '최근';

  @override
  String stickerA11y(String emoji) {
    return '스티커 $emoji';
  }

  @override
  String get stickerRemoveRecent => '최근에서 빼기';

  @override
  String get stickerCouldNotLoad => '스티커를 불러올 수 없어요';

  @override
  String get stickerLabel => '스티커';

  @override
  String get timedMessageLabel => '시한 메시지';

  @override
  String get stickerNewer => '새 버전 Kryfo에서 보냄';

  @override
  String get devLinkMismatch => '이 링크는 Marios라고 하지만 키가 맞지 않아요. 추가하지 않았어요.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfo 개발자';

  @override
  String get devWelcome => '안녕하세요, Kryfo를 만드는 Marios예요. 버그, 아이디어, 질문, 뭐든 말해 주세요. 전부 읽어요.';

  @override
  String get devPinned => 'Kryfo에 내장됨';

  @override
  String get devAnonymous => '익명';

  @override
  String get devAboutLine => 'Marios의 키는 Kryfo에 내장되어 있어요. 그의 모든 메시지를 이 키로 확인하기 때문에, 다른 누구도 그인 척 쓸 수 없어요.';

  @override
  String get devKeyLabel => '그의 키';

  @override
  String get devDeleteLine => '모든 메시지가 사라지고, 이 채팅은 돌아오지 않아요.';

  @override
  String get devDeleteLineAnon => '모든 메시지와 이 채팅을 위해 만든 이름이 사라지고, 이 채팅은 돌아오지 않아요.';

  @override
  String get devDeleteLineBack => '모든 메시지가 사라지고, 이 채팅은 돌아오지 않아요. 내가 보낸 것은 Marios의 휴대폰에서도 회수돼요.';

  @override
  String get devDeleteLineAnonBack => '모든 메시지와 이 채팅을 위해 만든 이름이 사라지고, 이 채팅은 돌아오지 않아요. 내가 보낸 것은 Marios의 휴대폰에서도 회수돼요.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 Marios의 휴대폰에서 회수하지 못했어요',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => '채팅을 삭제할 수 없었어요. 다시 시도해 주세요.';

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
  String get settingsWriteToMarios => 'Marios에게 쓰기';

  @override
  String get settingsWriteToMariosHint => '버그, 아이디어, 질문';

  @override
  String get seenDevChat => 'Marios와의 채팅';

  @override
  String get seenDevChatCell => '내가 쓰면';

  @override
  String get seenDevChatLine => '쓰기 전까지는 아무것도 못 봐요. 쓴 뒤에는 내가 보낸 것과, 익명으로 쓰지 않는 한 내 세 단어를 봐요.';

  @override
  String get devWriteAnonymously => '익명으로 쓰기';

  @override
  String get devUseMyWords => '내 세 단어 쓰기';

  @override
  String get devWhoSeesWhat => '작동 방식';

  @override
  String get devWhoWords => '내 세 단어를 쓰면 다른 채팅과 똑같아요. Marios가 답장할 수 있고, 내 프로필 그림과 서포터 배지도 그대로예요.';

  @override
  String get devWhoAnon => '익명으로 쓰면 Kryfo가 이 채팅만을 위한 새 이름과 키를 만들어요. 이것들은 이 휴대폰에 남고, 다른 곳에서는 절대 쓰이지 않아요.';

  @override
  String get devWhoAnonDesk => '익명으로 쓰면 Kryfo가 이 채팅만을 위한 새 이름과 키를 만들어요. 이것들은 이 컴퓨터에 남고, 다른 곳에서는 절대 쓰이지 않아요.';

  @override
  String get devWhoNothingYet => '첫 메시지를 보내기 전까지는 휴대폰 밖으로 아무것도 나가지 않아요.';

  @override
  String get devWhoNothingYetDesk => '첫 메시지를 보내기 전까지는 컴퓨터 밖으로 아무것도 나가지 않아요.';

  @override
  String get devWhoChoiceStays => '고른 방식은 이 채팅에서 계속 유지돼요.';

  @override
  String get devUpdateToWrite => 'Marios에게 메시지를 보내려면 Kryfo를 업데이트하세요.';

  @override
  String get devKeyCheckFailed => 'Marios의 키를 확인할 수 없었어요. 아무것도 보내지 않았어요.';

  @override
  String get devLockLine => 'Marios가 이걸 읽을 거예요. 답장이 오면 더 쓸 수 있어요.';

  @override
  String get devNewKey => 'Marios의 키가 새로 바뀌었어요';

  @override
  String get devStartNewChat => '새 채팅 시작';

  @override
  String get devKeyRetired => '이 키는 더 이상 쓰지 않아요. 여기서는 더 이상 아무것도 주고받을 수 없어요.';

  @override
  String get devNamelessLine => '이 채팅을 위해 만든 이름은 그걸 만든 휴대폰에만 있어서, 여기서는 읽기만 할 수 있어요.';

  @override
  String get devNamelessLineDesk => '이 채팅을 위해 만든 이름은 그걸 만든 기기에만 있어서, 여기서는 읽기만 할 수 있어요.';

  @override
  String get devStartNewLine => '여기 있는 모든 메시지가 사라지고, 새 채팅이 열려요.';

  @override
  String get devVoiceDisguised => '이 채팅에서는 내 음성이 변조돼요';

  @override
  String get devChatOptions => '채팅 옵션';

  @override
  String get requestsSomeoneNew => '새로운 사람';

  @override
  String get nameTakenTitle => '다른 사람이 이 단어를 쓰고 있어요';

  @override
  String get nameTakenLine => '여기 있는 누군가가 요청, 소개, 그룹을 통해 이 단어를 다른 키로 받았고, 아무도 확인하지 않았어요. 단어는 따라 할 수 있어요. 이 링크가 내가 아는 그 사람에게서 왔다면 사용하고, 그다음 그 사람과 안전 번호를 비교하세요.';

  @override
  String get nameTakenChatLine => '이 단어로 된 내 채팅은 요청, 소개, 그룹을 통해 다른 키로 왔고, 아무도 확인하지 않았어요. 단어는 따라 할 수 있어요. 이 링크가 내가 아는 그 사람에게서 왔다면 사용하세요. 그 채팅은 삭제되고, 새 채팅에서 안전 번호를 비교하게 돼요. 링크가 어디서 왔는지 모르겠다면 지금 것을 그대로 두세요.';

  @override
  String get nameTakenDeletedLine => '이 단어로 된, 다른 키를 쓰던 채팅을 삭제한 적이 있어요. 이 링크가 내가 아는 그 사람에게서 왔다면 사용하고, 그다음 그 사람과 안전 번호를 비교하세요.';

  @override
  String get nameTakenTombLine => '자기가 말한 그 사람이 아니어서 이 단어의 사람을 이 휴대폰에서 지운 적이 있어요. 이 링크가 내가 아는 그 사람에게서 왔다면 사용하고, 그다음 그 사람과 안전 번호를 비교하세요.';

  @override
  String get nameTakenTombLineDesk => '자기가 말한 그 사람이 아니어서 이 단어의 사람을 이 컴퓨터에서 지운 적이 있어요. 이 링크가 내가 아는 그 사람에게서 왔다면 사용하고, 그다음 그 사람과 안전 번호를 비교하세요.';

  @override
  String get nameTakenUse => '이 링크 사용';

  @override
  String get nameTakenKeep => '지금 것 두기';

  @override
  String get appYourOwnInvite => '내 초대예요. 연결하려면 다른 사람에게 공유하세요.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '서로 추가하려면 $id님이 Kryfo를 업데이트해야 해요.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return '여기에 이미 $id 이름을 쓰는 사람이 다른 키로 있어요. 누가 누구인지 알려면 그 사람과 안전 번호를 비교하세요. 아무것도 추가하지 않았어요.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return '$id님은 다른 키로 확인했어요. 아무것도 추가하지 않았어요.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$id님을 차단했어요. 다시 추가하려면 설정의 ‘차단됨’에서 차단을 해제하세요.';
  }

  @override
  String get notThemNumbersDiffer => '번호가 달라요';

  @override
  String get notThemLine => '번호가 정말 다르다면, 누군가 상대의 이름을 쓰고 있거나 두 사람 사이에 끼어 있을 수 있어요.';

  @override
  String get notThemButton => '그 사람이 아니에요';

  @override
  String get notThemSheetTitle => '이 연락처를 지우고 키를 차단할까요?';

  @override
  String get notThemSheetLine => '채팅과 그 메시지, 파일이 이 휴대폰에서 사라져요. 이 세 단어를 다시 쓸 수 있는 건 내가 추가하는 링크나 코드뿐이에요. 추가하는 사람과는 안전 번호를 비교하세요.';

  @override
  String get notThemSheetLineDesk => '채팅과 그 메시지, 파일이 이 컴퓨터에서 사라져요. 이 세 단어를 다시 쓸 수 있는 건 내가 추가하는 링크나 코드뿐이에요. 추가하는 사람과는 안전 번호를 비교하세요.';

  @override
  String get notThemRemove => '지우고 차단';

  @override
  String get notThemDone => '지우고 키를 차단했어요';

  @override
  String get groupAdminGoneLine => '이 그룹의 관리자가 이 휴대폰에서 지워졌어요. 그룹 변경 사항은 더 이상 오지 않아요.';

  @override
  String get groupAdminGoneLineDesk => '이 그룹의 관리자가 이 컴퓨터에서 지워졌어요. 그룹 변경 사항은 더 이상 오지 않아요.';

  @override
  String get blockedKey => '차단한 키';

  @override
  String get appKeyBlocked => '이 키를 차단했어요. 추가하려면 설정의 ‘차단됨’에서 차단을 해제하세요.';

  @override
  String get devLinkGone => 'Marios와의 채팅을 삭제했어요. 새로 시작하려면 설정에서 ‘Marios에게 쓰기’를 누르세요.';

  @override
  String lockTooManyTriesFor(Object left) {
    return '시도가 너무 많아요 · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF 재생';

  @override
  String get gifSentInside => '메시지 안에 넣어서 보내요';

  @override
  String get gifOptInTitle => 'GIF를 비공개로 검색';

  @override
  String get gifOptInLead => 'GIF 검색에는 인터넷이 필요해서, 원할 때까지는 꺼져 있어요.';

  @override
  String get gifOptInOverTor => 'Tor로 검색';

  @override
  String get gifOptInThroughKryfo => 'Kryfo를 통해 검색';

  @override
  String get gifOptInAsksForYou => 'Kryfo 서버가 나 대신 GIF 서비스에 물어봐요. GIF 서비스는 나를 절대 볼 수 없고, 서버는 내가 무엇을 검색했는지 기록하지 않아요.';

  @override
  String get gifOptInAsksForYouFast => 'Kryfo 서버가 나 대신 GIF 서비스에 물어봐서, GIF 서비스는 나를 절대 볼 수 없어요. 빠름에서는 검색하는 동안 우리 서버에 내 IP 주소가 보이지만, 그것도 내가 검색한 것도 기록하지 않아요.';

  @override
  String get gifOptInLikeAPhoto => 'GIF는 사진처럼 암호화되어 가요. 친구의 휴대폰은 아무것도 가져오지 않아요.';

  @override
  String get gifOptInOffWhenever => '언제든 끌 수 있어요';

  @override
  String get gifOptInWhereToTurnOff => '설정, 개인정보, GIF 검색. 휴대폰에 있는 GIF는 이게 없어도 늘 쓸 수 있어요.';

  @override
  String get gifOptInWhereToTurnOffDesk => '설정, 개인정보, GIF 검색. 컴퓨터에 있는 GIF는 이게 없어도 늘 쓸 수 있어요.';

  @override
  String get gifTurnOn => 'GIF 검색 켜기';

  @override
  String get gifNotNow => '나중에';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF 검색은 Tor로 Kryfo 서버를 거쳐요. $brand에서는 나를 절대 볼 수 없어요. 켤까요?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF 검색은 Kryfo 서버로 바로 가고, 빠름에서는 서버에 내 IP 주소가 보여요. $brand에서는 나를 절대 볼 수 없어요. 켤까요?';
  }

  @override
  String get gifAskTurnOn => '켜기';

  @override
  String get gifSearchOff => 'GIF 검색이 꺼져 있어요';

  @override
  String get gifSavedOnPhone => '휴대폰에 저장한 GIF는 *이 휴대폰*에 있어요.';

  @override
  String get gifSavedOnPhoneDesk => '컴퓨터에 저장한 GIF는 *이 컴퓨터*에 있어요.';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => '이 휴대폰';

  @override
  String get gifPhoneTabDesk => '이 컴퓨터';

  @override
  String get gifSearchHint => 'GIF 검색';

  @override
  String get gifClear => '검색 지우기';

  @override
  String get gifServiceNeverSeesYou => 'GIF 서비스는 나를 절대 볼 수 없어요';

  @override
  String get gifTrending => '인기';

  @override
  String get gifOffline => 'Tor가 아직 연결 중이에요. 연결되면 GIF가 나와요.';

  @override
  String get gifBusy => '지금은 검색이 많아요. 잠시 후 다시 시도해 주세요.';

  @override
  String get gifUnreachable => 'Kryfo의 GIF 서비스에 연결할 수 없어요.';

  @override
  String get gifNothingFound => 'GIF를 찾지 못했어요. 다른 단어로 해 보세요.';

  @override
  String get gifCouldNotLoadMore => '더 불러올 수 없어요';

  @override
  String get gifLoading => 'GIF 불러오는 중';

  @override
  String get gifCouldNotGet => '그 GIF를 가져올 수 없어요. 다시 시도해 주세요.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Kryfo를 통해 검색해서 $brand에서는 나를 절대 볼 수 없어요.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => '이 휴대폰에 저장한 GIF예요. 온라인으로는 아무것도 나가지 않아요.';

  @override
  String get gifPhoneLineDesk => '이 컴퓨터에 저장한 GIF예요. 온라인으로는 아무것도 나가지 않아요.';

  @override
  String get gifPhoneChoose => 'GIF 고르기';

  @override
  String get settingsGifSearch => 'GIF 검색';

  @override
  String get settingsGifSearchHint => '켜기 전까지는 꺼져 있어요. Kryfo 서버가 나 대신 검색해서, GIF 서비스는 나를 절대 볼 수 없어요.';

  @override
  String get shareChooseChat => '채팅 고르기';

  @override
  String get shareNoChats => '아직 채팅이 없어요';

  @override
  String get shareNoOne => '공유할 사람이 없어요';

  @override
  String get shareCheckPhoto => '이 사진 확인';

  @override
  String get shareCheckVideo => '이 동영상 확인';

  @override
  String get shareSendCleanLine => '숨은 정보를 먼저 지워요';

  @override
  String get shareCheckLine => '무엇이 들어 있는지 이 휴대폰에서 바로 확인';

  @override
  String shareFileOverLimit(String max) {
    return '파일은 최대 $max까지예요. 이 파일은 더 커요.';
  }

  @override
  String get shareSendFile => '이 파일을 보낼까요?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 보낼까요?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return '이 사진은 $size예요. Kryfo는 $max까지의 사진을 준비할 수 있어요.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return '이 사진은 줄여도 $size예요. 이 채팅의 파일은 최대 $max까지예요.';
  }

  @override
  String get valveStillConnecting => '아직 연결 중… 연결이 돌아오면 메시지가 바로 나가요.';

  @override
  String get valveCouldNotReconnect => 'Kryfo가 다시 연결하지 못했어요. 다시 시작하면 해결되고 메시지도 남아요.';

  @override
  String get valveRestartKryfo => 'Kryfo 다시 시작';

  @override
  String get updateAvailable => '업데이트 있음';

  @override
  String updateReady(String version) {
    return 'Kryfo $version 다운로드 가능';
  }

  @override
  String get settingsCheckForUpdates => '업데이트 확인';

  @override
  String get settingsCheckForUpdatesHint => '하루 한 번, Tor로. kryfo.app에 최신 버전만 물어보고, 나에 대해서는 아무것도 보내지 않아요.';

  @override
  String get settingsCheckNow => '지금 확인';

  @override
  String get settingsCheckNowBusy => '확인 중…';

  @override
  String get updateOpenPage => '다운로드 페이지 열기';

  @override
  String get updateNewest => '최신 Kryfo를 쓰고 있어요';

  @override
  String get updateCouldNotCheck => '확인할 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String get voiceDisguiseHere => '여기서 음성 변조';

  @override
  String get chatBlockScreenshots => '스크린샷 막기';

  @override
  String get chatShotsWhenTheyUpdate => '상대가 휴대폰에서 최신 Kryfo를 쓰면 쓸 수 있어요';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Android용 Kryfo에서 쓸 수 있어요';

  @override
  String get chatShotsBothPhones => 'Kryfo는 두 휴대폰 모두에서 이 채팅의 스크린샷과 화면 녹화, 서로의 메시지 복사·전달·저장을 막아요.';

  @override
  String get chatShotsBlocksBoth => '두 휴대폰 모두에서 스크린샷과 화면 녹화, 서로의 메시지 복사·전달·저장을 막아요.';

  @override
  String get chatShotsBlockedHere => '이 채팅에서는 Kryfo가 스크린샷을 막아요';

  @override
  String get chatShotsMenuNote => '이 채팅에서는 상대 메시지의 복사·전달·저장이 꺼져 있어요';

  @override
  String get chatShotsKeptOpen => '이 채팅에서는 상대 파일을 다른 앱으로 여는 것이 꺼져 있어요';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString개 일치 · 채팅을 열어 확인하세요',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => '스크린샷을 막은 채팅에서 저장함 · 채팅을 열어 확인하세요';

  @override
  String get roomShotsMenuNote => '이 방에서는 다른 사람 메시지의 복사·전달·저장이 꺼져 있어요';

  @override
  String get roomShotsKeptOpen => '이 방에서는 다른 사람 파일을 다른 앱으로 여는 것이 꺼져 있어요';

  @override
  String get chatShotsYouTurnedOn => '스크린샷 막기를 켰어요. 서로의 메시지 복사·전달·저장도 꺼져요.';

  @override
  String get chatShotsYouTurnedOff => '스크린샷 막기를 껐어요';

  @override
  String get chatNowPostQuantum => '이 채팅의 메시지는 이제 양자 내성 암호화를 써요';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name님이 스크린샷 막기를 켰어요. 서로의 메시지 복사·전달·저장도 꺼져요.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name님이 스크린샷 막기를 껐어요';
  }

  @override
  String get roomShotsBlocked => 'Kryfo는 이 방에 있는 모든 휴대폰에서 이 방의 스크린샷과 화면 녹화, 서로의 메시지 복사·전달·저장을 막아요.';

  @override
  String get roomShotsBlockedDesk => '이 방에서는 서로의 메시지 복사·전달·저장이 꺼져 있어요. Android용 Kryfo에서는 스크린샷과 화면 녹화도 막아요.';

  @override
  String get roomShotsAlwaysOn => '방에서는 항상 켜짐, 방에 있는 모든 휴대폰에서';

  @override
  String get roomShotsAlwaysOnDesk => '방에서는 항상 켜짐, Android용 Kryfo에서';

  @override
  String get homeShotsPerChat => '스크린샷 막기는 이제 채팅마다 설정해요.';

  @override
  String get homeShotsTurnOnForAll => '모든 채팅에서 켤까요?';

  @override
  String get homeShotsTurnOn => '모두 켜기';

  @override
  String get homeShotsLeaveOff => '꺼 두기';

  @override
  String get homeShotsTheySeeIt => 'Kryfo는 상대 휴대폰에서도 막고, 서로의 메시지 복사·전달·저장도 꺼져요. 내가 켰다는 걸 상대도 보게 돼요.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo가 이제 채팅 $countString개에서 스크린샷을 막아요',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => '이 채팅에서는 내 음성이 변조돼요';

  @override
  String get voiceSlideUpToLock => '위로 밀어서 고정';

  @override
  String get voiceStopRecording => '녹음 중지';

  @override
  String get voiceDeleteNote => '음성 메모 삭제';

  @override
  String get voiceDisguised => '변조됨';

  @override
  String get voiceYourVoice => '원래 목소리';

  @override
  String get voiceDisguiseThisNote => '이 메모 음성 변조';

  @override
  String get voiceNotDisguised => '이 음성 메모를 변조할 수 없어서 보내지 않았어요';

  @override
  String get voiceNoRoom => '이 휴대폰에 여유 공간이 부족해요. 공간을 확보하고 다시 시도해 주세요.';

  @override
  String get voiceNoRoomDesk => '이 컴퓨터에 여유 공간이 부족해요. 공간을 확보하고 다시 시도해 주세요.';

  @override
  String get voiceNoRoomNotSent => '이 음성 메모를 변조할 공간이 부족해서 보내지 않았어요';

  @override
  String get voiceDisguising => '변조하는 중';

  @override
  String get voiceLockedNotSent => '음성 메모가 나가기 전에 Kryfo가 잠겨서 보내지 않았어요';

  @override
  String get voiceNotSent => '음성 메모를 보내지 않았어요';

  @override
  String get settingsDisguiseByDefault => '기본으로 내 음성 변조';

  @override
  String get settingsDisguiseByDefaultHint => '채팅마다 메뉴에서 바꿀 수 있어요';

  @override
  String get fileInstallerLine => '앱 설치 파일이에요. 믿을 수 있는 사람이 보낸 앱만 설치하세요.';

  @override
  String get fileAppInstaller => '앱 설치 파일';

  @override
  String get fileSaveToDevice => '기기에 저장';

  @override
  String get fileOpenHint => '다른 앱에서 열려요';

  @override
  String get fileSaved => '저장됨';

  @override
  String fileSavedIn(String place) {
    return '$place에 저장했어요';
  }

  @override
  String get fileSavedUnchecked => '저장했지만 Kryfo가 사본을 확인하지 못했어요';

  @override
  String get fileNotSaved => '파일을 저장할 수 없어요';

  @override
  String get fileNotSavedNoSpace => '저장 안 됨: 그곳에 공간이 부족해요';

  @override
  String fileTooBig(String size, String max) {
    return '이 파일은 $size예요. 파일은 최대 $max까지예요.';
  }

  @override
  String get fileGoesAsItIs => '이 파일은 그대로 보내져요. Kryfo는 사진, 동영상, PDF, Office와 OpenDocument 파일, 오디오를 정리해요.';

  @override
  String get fileSomeGoAsTheyAre => '사진, 동영상, 문서, 오디오는 정리돼요. 다른 파일은 그대로 보내져요.';

  @override
  String get voiceStoppedAtLimit => '음성 메모는 30분에서 멈춰요. 들어 본 다음 보내세요.';

  @override
  String get gettingMessagesHelperBody => '그 서버에는 내 IP 주소와 메시지가 오는 때가 보여요.\n내용은 절대 보이지 않아요. 바로 오고 가벼워요.';

  @override
  String get gettingMessagesHelperUseOnion => '비공개로 전환';

  @override
  String get gettingMessagesHelperSetUp => '설정';

  @override
  String get gettingMessagesHelperNote => '가짜 깨우기를 섞어서, 도우미 서버가 진짜 메시지가 언제 오는지 알기 어렵게 해요. 직접 운영하는 도우미 서버는 그 주소가 우리 릴레이에 전달돼요. 숨긴 채팅, 처음 몇 개 이후의 방, 그리고 가끔, 대략 다섯 달 중 한 달은 일반 연락처도, Kryfo가 여전히 15분마다 하는 정기 확인을 기다려요.';

  @override
  String get gettingMessagesHelperOnionOnly => '비공개가 필요해요';

  @override
  String get gettingMessagesHelperChecking => '확인 중…';

  @override
  String get gettingMessagesHelperRelayNotYet => '우리 릴레이는 아직 이 기능을 지원하지 않아요';

  @override
  String get helperSheetNeedTitle => '도우미 앱이 필요해요';

  @override
  String get helperSheetNeedLine => '도우미 앱은 모든 앱을 위해 가벼운 연결 하나를 유지하고, 무언가 오면 Kryfo를 깨워요. UnifiedPush 도우미라면 무엇이든 되고, ntfy로 시작하면 좋아요.';

  @override
  String get helperSheetGetNtfy => 'ntfy 받기';

  @override
  String get helperSheetOtherApps => '다른 도우미 앱';

  @override
  String get helperSheetPickTitle => '도우미 앱 고르기';

  @override
  String get helperSheetPickLine => 'Kryfo는 앱을 깨워 달라고만 부탁해요. 메시지는 절대 도우미를 거치지 않아요.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name 설정 완료';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name에서 응답이 없어요. 다시 시도해 주세요.';
  }

  @override
  String get homeHelperGoneTitle => '도우미 앱이 사라졌어요';

  @override
  String get homeHelperGoneLine => '다른 방법을 고를 때까지 Kryfo가 15분마다 확인해요.';

  @override
  String get homeHelperGoneChoose => '다른 방법 고르기';

  @override
  String get homeHelperRelayTitle => '릴레이가 Kryfo를 깨우지 않아요';

  @override
  String get gettingMessagesHelperRefused => '지금 우리 릴레이가 이 휴대폰의 등록 일부를 받지 않고 있어요. 그 채팅은 15분마다 하는 정기 확인으로 오고, Kryfo는 계속 시도해요. 다른 도우미 앱이나 서버를 고르는 것도 도움이 될 수 있어요.';

  @override
  String albumLabel(Object count) {
    return '앨범, $count개';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at/$total';
  }

  @override
  String albumMore(Object count) {
    return '$count개 더';
  }

  @override
  String get albumOnItsWay => '가는 중';

  @override
  String get albumQuoted => '앨범';

  @override
  String get albumUnsendTitle => '이 앨범 보내기를 취소할까요?';

  @override
  String get mediaSendAddMore => '더 추가';

  @override
  String get mediaSendRemove => '빼기';

  @override
  String get mediaSendProtect => '스크린샷으로부터 보호';

  @override
  String get mediaSendProtectedOn => '보호됨 · 스크린샷이 막혀요';

  @override
  String mediaSendUpTo(Object count) {
    return '한 번에 최대 $count개';
  }

  @override
  String get mediaSendVideo => '동영상 보내기';

  @override
  String get requestSenderMediaLater => '두 사람의 안전을 위해, 사진과 파일은 상대가 수락한 뒤에 열려요.';

  @override
  String get requestReceiverMediaLater => '내 안전을 위해, 사진과 파일은 내가 수락한 뒤에 열려요.';

  @override
  String get groupEndedYou => '이 그룹을 끝냈어요';

  @override
  String groupEndedBy(Object name) {
    return '$name님이 이 그룹을 끝냈어요';
  }

  @override
  String get groupEndedBar => '이 그룹은 끝났어요';

  @override
  String get groupInfoEndGroup => '그룹 끝내기';

  @override
  String get groupInfoEndThisGroup => '모두에게 이 그룹을 끝낼까요?';

  @override
  String get groupInfoEndGroupLine => '모두에게서 삭제돼요. 메시지와 미디어가 업데이트한 모든 멤버의 휴대폰에서 지워져요.';

  @override
  String get groupInfoEndGroupLineDesk => '모두에게서 삭제돼요. 메시지와 미디어가 업데이트한 모든 멤버의 기기에서 지워져요.';

  @override
  String get groupInfoDeleteGroup => '그룹 삭제';

  @override
  String get groupInfoDeleteThisGroup => '이 그룹을 삭제할까요?';

  @override
  String get groupInfoDeleteGroupLine => '끝난 그룹이 채팅 목록에서 사라져요.';

  @override
  String get groupEndedOldNotice => '이 그룹을 끝냈어요. 이제 아무도 여기에 보낼 수 없어요. 끝난 걸 보려면 Kryfo를 업데이트하세요.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo는 업데이트한 모든 멤버의 휴대폰에서 그룹을 지워요.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo는 업데이트한 모든 멤버의 기기에서 그룹을 지워요.';

  @override
  String get translateAction => '번역';

  @override
  String get translateShowOriginal => '원문 보기';

  @override
  String translateBarTo(Object language) {
    return '$language로 번역';
  }

  @override
  String get translateBarMore => '번역 옵션';

  @override
  String translateBarNever(Object language) {
    return '$language는 번역 제안 안 함';
  }

  @override
  String get translateBarHide => '이 채팅에서 숨기기';

  @override
  String get translateWorking => '번역 중…';

  @override
  String get translateFailed => '번역할 수 없어요';

  @override
  String translateNotAvailable(String language) {
    return '$language 번역은 아직 지원되지 않아요';
  }

  @override
  String translateFrom(Object language) {
    return '$language에서 번역됨';
  }

  @override
  String get translateViaEnglish => '영어를 거쳐 번역됨';

  @override
  String get translateLangZh => '중국어';

  @override
  String translatePackTitle(Object language) {
    return '이 휴대폰에서 $language 번역';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return '이 컴퓨터에서 $language 번역';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return '메시지는 이 휴대폰 안에서 번역되고 밖으로 나가지 않아요. 그러려면 약 $size의 $language 언어 팩을 Tor로 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return '메시지는 이 컴퓨터 안에서 번역되고 밖으로 나가지 않아요. 그러려면 약 $size의 $language 언어 팩을 Tor로 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return '메시지는 이 휴대폰 안에서 번역되고 밖으로 나가지 않아요. 그러려면 약 $size의 $language 언어 팩을 우리 서버에서 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return '메시지는 이 컴퓨터 안에서 번역되고 밖으로 나가지 않아요. 그러려면 약 $size의 $language 언어 팩을 우리 서버에서 한 번 다운로드해야 해요.';
  }

  @override
  String get translatePackNoLib => '이 휴대폰에서는 번역이 작동하지 않아요.';

  @override
  String get translatePackNoLibDesk => '이 컴퓨터에서는 번역이 작동하지 않아요.';

  @override
  String translateDownload(Object size) {
    return '다운로드 · 약 $size';
  }

  @override
  String get translateDownloadAnyway => '그래도 지금 다운로드';

  @override
  String get translateResume => '다운로드 계속';

  @override
  String translateProgress(Object done, Object total) {
    return '$done / $total';
  }

  @override
  String get translateFinishing => '파일 확인 중…';

  @override
  String translateInstalled(Object size) {
    return '이 휴대폰에 있음 · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return '이 컴퓨터에 있음 · $size';
  }

  @override
  String get translateNeedsWifi => '‘Wi-Fi에서만’이 켜져 있는데, 이 휴대폰이 Wi-Fi에 연결되어 있지 않아요.';

  @override
  String get translateNeedsWifiDesk => '‘Wi-Fi에서만’이 켜져 있는데, 이 컴퓨터가 Wi-Fi에 연결되어 있지 않아요.';

  @override
  String get translateFailNoTor => 'Tor가 아직 연결되지 않았어요. 연결되면 다시 시도하세요.';

  @override
  String get translateFailNetwork => '다운로드가 멈췄어요. 다시 시도하면 멈춘 곳부터 이어져요.';

  @override
  String get translateFailBadFile => 'Kryfo가 예상한 것과 다른 파일이 있어서 버렸어요. 다시 시도해 주세요.';

  @override
  String get translateFailNoEngine => '이 휴대폰에서는 언어 팩을 다운로드할 수 없어요.';

  @override
  String get translateFailNoEngineDesk => '이 컴퓨터에서는 언어 팩을 다운로드할 수 없어요.';

  @override
  String translatePaused(Object size) {
    return '일시 중지 · 지금까지 $size';
  }

  @override
  String get translateSettingsTitle => '번역';

  @override
  String get translateSettingsRow => '메시지 번역';

  @override
  String get translateSettingsHint => '이 휴대폰 안에서, 서버는 쓰지 않아요';

  @override
  String get translateSettingsHintDesk => '이 컴퓨터 안에서, 서버는 쓰지 않아요';

  @override
  String get translatePacksSection => '언어 팩';

  @override
  String translateNotDownloaded(Object size) {
    return '다운로드 안 됨 · 약 $size';
  }

  @override
  String get translateDownloading => 'Tor로 다운로드 중';

  @override
  String get translateDownloadingFast => '다운로드 중...';

  @override
  String get translateLanguagesSection => '언어';

  @override
  String get translateMyLanguages => '내가 읽는 언어';

  @override
  String get translateMyLanguagesHint => '이 언어로 된 메시지에는 번역을 제안하지 않아요.';

  @override
  String get translateInto => '번역할 언어';

  @override
  String get translateAppLanguage => '앱의 언어';

  @override
  String get translateBehaviourSection => '다운로드와 채팅';

  @override
  String get translateAutoDefault => '채팅 자동 번역';

  @override
  String get translateAutoDefaultHint => '따로 설정하지 않은 채팅에 적용돼요. 채팅마다 켜고 끌 수 있어요.';

  @override
  String get translateWifiOnly => 'Wi-Fi에서만 팩 다운로드';

  @override
  String get translatePrivacyTitle => '비공개로 지켜지는 것';

  @override
  String get translatePrivacyNote => '번역은 이 휴대폰 안에서 이루어져요. 번역하려고 메시지를 어딘가로 보내는 일은 절대 없어요. 팩을 다운로드하면 호스트는 어떤 팩인지 알게 돼요. Tor로 오기 때문에 호스트는 누가 요청했는지 알 수 없어요.';

  @override
  String get translatePrivacyNoteDesk => '번역은 이 컴퓨터 안에서 이루어져요. 번역하려고 메시지를 어딘가로 보내는 일은 절대 없어요. 팩을 다운로드하면 호스트는 어떤 팩인지 알게 돼요. Tor로 오기 때문에 호스트는 누가 요청했는지 알 수 없어요.';

  @override
  String get translatePrivacyNoteFast => '번역은 이 휴대폰 안에서 이루어져요. 번역하려고 메시지를 어딘가로 보내는 일은 절대 없어요. 팩을 다운로드하면 호스트는 어떤 팩인지 알게 돼요. 빠름에서는 우리 서버에서 바로 와요. 어떤 팩인지는 보이지만, 기록은 남기지 않아요.';

  @override
  String get translatePrivacyNoteFastDesk => '번역은 이 컴퓨터 안에서 이루어져요. 번역하려고 메시지를 어딘가로 보내는 일은 절대 없어요. 팩을 다운로드하면 호스트는 어떤 팩인지 알게 돼요. 빠름에서는 우리 서버에서 바로 와요. 어떤 팩인지는 보이지만, 기록은 남기지 않아요.';

  @override
  String get translateAutoInChat => '자동 번역';

  @override
  String get translateAutoInChatHint => '다른 언어로 된 메시지는 번역해서 보여 줘요. 원문은 한 번 누르면 볼 수 있어요.';

  @override
  String get translateAlwaysChat => '이 채팅은 항상 번역';

  @override
  String translateNeverDone(Object language) {
    return '$language 메시지는 그대로 둬요';
  }

  @override
  String get translateUndo => '실행 취소';

  @override
  String get translateNeverSection => '제안하지 않는 언어';

  @override
  String get translateOfferAllAgain => '모두 다시 제안';

  @override
  String get translateOfferAgain => '다시 제안';

  @override
  String get translateOnHint => '다른 언어로 된 메시지 아래에 제안해요';

  @override
  String get translatePrivacyKept => '번역은 채팅과 함께 이 휴대폰에 암호화되어 보관되고, 채팅과 함께 삭제돼요.';

  @override
  String get translatePrivacyKeptDesk => '번역은 채팅과 함께 이 컴퓨터에 암호화되어 보관되고, 채팅과 함께 삭제돼요.';

  @override
  String get translateOffDeletes => '끄면 저장된 번역이 삭제돼요.';

  @override
  String get bridgesNoneUntilOnion => 'Onion을 켤 때까지 없음';

  @override
  String get bridgesRelayThisNetworkSees => '빠름은 Tor가 막힌 곳에서도 통하지만, 이 네트워크에는 내가 Kryfo에 연결하는 게 보여요.';

  @override
  String get settingsLicences => '라이선스';

  @override
  String get settingsLicencesValue => 'Kryfo를 이루는 것';

  @override
  String get licencesKryfoLine => 'Kryfo는 GNU 일반 공중 사용 허가서 버전 3 이상으로 배포되는 자유 소프트웨어예요. 누구나 코드를 읽고, 바꾸고, 공유할 수 있어요.';

  @override
  String get licencesSourceCode => '소스 코드';

  @override
  String get licencesSignalTitle => 'Signal 프로토콜';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo에는 Signal이 만든 libsignal $version 버전이 GNU Affero 일반 공중 사용 허가서 버전 3으로 들어 있어요. 소스 코드는 github.com/signalapp/libsignal과 모든 Kryfo 릴리스 옆에 있어요.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0 전문';

  @override
  String get licencesSignalSource => 'libsignal 소스 코드';

  @override
  String get licencesParts => '오픈 소스 구성 요소';

  @override
  String get licencesInSignal => 'Signal 라이브러리 안';

  @override
  String get licencesInApp => '앱 안';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '구성 요소 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0 전문';

  @override
  String get licencesInEngine => '네트워크 엔진 안';

  @override
  String get licencesLoadFailed => '불러올 수 없어요';

  @override
  String get licencesInVoice => '음성 받아쓰기 안';

  @override
  String get licencesInTranslation => '메시지 번역 안';

  @override
  String get settingsCopyLinkHint => '링크 복사';

  @override
  String get motionNoRelayYet => '릴레이 없음';

  @override
  String get motionTheRouteIsUp => '경로가 생겼어요';

  @override
  String get motionMessagesGoOnceARelay => '이 경로로 릴레이가 응답하면 메시지가 바로 나가요.';

  @override
  String get motionOffline => '오프라인';

  @override
  String get motionNoNetwork => '네트워크 없음';

  @override
  String get motionTorPicksUpAgain => '네트워크가 없으면 아무것도 나가지 않아요. 네트워크가 돌아오면 Tor가 다시 이어 가요.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 대기 중 · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => '아이콘과 알림';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, 간단한 알림';
  }

  @override
  String get iconSectionTitle => '앱 아이콘';

  @override
  String get iconHint => '홈 화면과 앱 목록에 Kryfo 대신 이 아이콘과 이름이 보여요.';

  @override
  String get iconHintKryfo => '홈 화면과 앱 목록에 쓸 평범한 아이콘과 이름을 고르세요.';

  @override
  String get iconWhatChanges => '바뀌는 것';

  @override
  String iconConfirmTitle(String name) {
    return '아이콘을 $name 아이콘으로 바꿀까요?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo가 닫혔다가 다시 열려요. 아이콘이 홈 화면에서 사라지면 앱 목록에서 $name 앱을 찾아 다시 놓으세요.';
  }

  @override
  String get iconConfirmButton => '아이콘 바꾸기';

  @override
  String get iconNoPinLine => '누르는 사람은 누구나 Kryfo를 봐요. 앱 PIN을 설정하면 대신 PIN 입력 화면이 보여요.';

  @override
  String get iconSetPin => 'PIN 설정';

  @override
  String iconChanged(String name) {
    return '아이콘을 바꿨어요: $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return '홈 화면에 $name 표시';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, 앱 아이콘';
  }

  @override
  String get notifShowAll => '이름과 메시지';

  @override
  String get notifShowNew => '‘새 메시지’만';

  @override
  String get notifShowPlain => '간단히';

  @override
  String get notifPlainHint => '이름도, 메시지도, Kryfo 색도 없어요. 눈에 띄지 않는 아이콘과 한 줄뿐.';

  @override
  String get notifPlainLine => '새로운 소식이 있어요';

  @override
  String get notifPlainChannel => '알림';

  @override
  String get notifHeaderLimit => '각 알림의 맨 위에는 여전히 Kryfo가 표시돼요. Android는 앱이 그걸 바꾸지 못하게 해요.';

  @override
  String get gettingMessagesWhatShows => '알림에 보이는 것';

  @override
  String get iconSheetChangesTitle => '바뀌는 것';

  @override
  String get iconSheetChanges => '홈 화면과 앱 목록, 공유 메뉴, 앱 전환 화면의 아이콘과 이름. 간단히를 고르면 알림에 보이는 것도.';

  @override
  String get iconSheetStaysTitle => 'Kryfo로 남는 것';

  @override
  String get iconSheetStays => '모든 알림의 맨 윗줄, 휴대폰의 설정과 배터리 페이지, 앱 스토어, 그리고 누군가 열었을 때의 Kryfo 자체.';

  @override
  String get iconSheetGlance => '홈 화면을 힐끗 보는 정도는 버텨요. 휴대폰 설정을 뒤져 보는 사람에게서 Kryfo를 숨기지는 못해요.';

  @override
  String get iconSheetPrivateSpace => '휴대폰에 앱을 숨기는 자체 기능이 있을 수 있어요. 설정의 ‘비공개 공간’이에요.';

  @override
  String get iconSheetSecureFolder => '휴대폰에 앱을 숨기는 자체 기능이 있을 수 있어요. 설정의 ‘보안 폴더’예요.';

  @override
  String get iconSheetXiaomi => '휴대폰에 앱을 숨기는 자체 기능이 있을 수 있어요. 설정의 ‘숨긴 앱’이에요.';

  @override
  String get androidIconNotes => '메모';

  @override
  String get androidIconWeather => '날씨';

  @override
  String get androidIconTasks => '할 일';

  @override
  String get androidIconNews => '뉴스';

  @override
  String get androidServiceTitlePlain => '실행 중';

  @override
  String get lockStateUnlockPlain => '잠금 해제';

  @override
  String get iconSheetSaves => '평범한 아이콘을 쓰는 동안 새 사진, 동영상, 파일은 평범한 이름으로 휴대폰의 늘 쓰는 폴더에 저장돼요. 전에 저장한 것은 그대로예요.';

  @override
  String get deliveryModeGooglePush => 'Google 푸시';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => '새 메시지가 이 휴대폰에 어떻게 오는지, 어떤 소리로, 무엇을 보여 주는지. 언제든 바꿀 수 있어요.';

  @override
  String get notificationsLeadDesk => '새 메시지가 이 컴퓨터에 어떻게 오는지, 어떤 소리로, 무엇을 보여 주는지. 언제든 바꿀 수 있어요.';

  @override
  String get notificationsHowTheyReachYou => '메시지가 오는 방법';

  @override
  String get notificationsRecommended => '추천';

  @override
  String get notificationsGoogleBody => 'Google에는 휴대폰이 언제 깨어나는지 보여요.\n누가 썼는지, 무슨 말을 했는지는 절대 보이지 않아요.\n바로 오고 배터리에도 가벼워요.';

  @override
  String get notificationsGoogleOnFast => '빠름에서는 휴대폰을 깨우는 동안 우리 서버에 내 IP가 보이지만, 절대 저장하지 않아요.';

  @override
  String get notificationsGoogleStarting => '켜는 중…';

  @override
  String get notificationsGoogleNoStart => 'Google 푸시를 시작할 수 없어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get notificationsGoogleNote => '가짜 깨우기를 섞어서, Google이 진짜 메시지가 언제 오는지 알기 어렵게 해요. 우리 릴레이는 서로 연결할 수 없는 주소만 저장해요. 푸시 서비스는 우리의 두 번째 서버에서 돌아가요. 두 서버를 합치면 그것들을 연결할 수 있고, Google의 도움이 있으면 내 Google 계정까지 연결할 수 있어요. 한 대를 압수하는 것으로는 부족하지만, 우리가 두 대를 다 운영하니 우리는 할 수 있어요. 그게 신경 쓰인다면 다른 방법을 고르세요. 숨긴 채팅, 처음 몇 개 이후의 방, 그리고 가끔, 대략 다섯 달 중 한 달은 일반 연락처도, Kryfo가 여전히 15분마다 하는 정기 확인을 기다려요.';

  @override
  String get notificationsGoogleRefused => '지금 우리 릴레이가 이 휴대폰의 등록 일부를 받지 않고 있어요. 그 채팅은 15분마다 하는 정기 확인으로 오고, Kryfo는 계속 시도해요.';

  @override
  String get notificationsSoundAndVibration => '소리와 진동';

  @override
  String get notificationsSoundHint => 'Android 자체 설정에서 정해요';

  @override
  String get notificationsEachShows => '각 알림에 보이는 것';

  @override
  String get notificationsBatteryTips => '배터리 도움말';

  @override
  String get notificationsBatteryAllowed => '허용됨';

  @override
  String get notificationsBatteryNotYet => '허용 안 됨';

  @override
  String get notificationsMakerSwitch => '휴대폰 제조사의 스위치';

  @override
  String get onboardingHowYourMessages => '메시지가 *가는 길*.';

  @override
  String get onboardingRouteLead => '설정에서 언제든 바꿀 수 있어요.';

  @override
  String get onboardingRoutePrivateCost => 'Tor로 가요. 메시지 하나에 몇 초 걸려요.';

  @override
  String get onboardingRoutePrivateGain => '아무도 내 IP 주소를 몰라요. 우리 서버도요.';

  @override
  String get onboardingRouteFastCost => '연결된 동안 우리 서버에 내 IP 주소가 보여요.\n내 네트워크에는 내가 Kryfo를 쓰는 게 보여요.';

  @override
  String get onboardingRouteFastGain => 'Tor를 건너뛰어요: 더 빠르고 배터리에도 가벼워요.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo는 Tor에 머물고, 필요하면 브리지를 거쳐요.\n빠름이 필요하면 설정에 있어요.';

  @override
  String get onboardingRouteBlockedGain => '차단을 피해 가는 길을 스스로 찾아요.';

  @override
  String get onboardingDeliveryHeadline => '메시지가 *도착하는* 때.';

  @override
  String get onboardingDeliveryLead => '알림에서 언제든 바꿀 수 있어요.';

  @override
  String get homeGoogleTitle => 'Google 푸시가 생겼어요';

  @override
  String get homeGoogleLine => '바로 오고 배터리에도 가벼워요. Google에는 휴대폰이 언제 깨어나는지 보이지만, 누가 썼는지, 무슨 말을 했는지는 절대 보이지 않아요.';

  @override
  String get homeGoogleUse => '쓰기';

  @override
  String get homeGoogleOn => 'Google 푸시가 켜져 있어요';

  @override
  String get homeGoogleGoneTitle => 'Google 푸시를 쓸 수 없어요';

  @override
  String get appNotificationsLink => '알림 →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google 푸시 $got · 우선순위 낮춤 $low';
  }

  @override
  String get passFieldLabel => '암호 문구';

  @override
  String get padUseLetters => '문자 쓰기';

  @override
  String get padUseDigits => '숫자 쓰기';

  @override
  String get passWeak => '약함';

  @override
  String get passFair => '보통';

  @override
  String get passStrong => '강함';

  @override
  String passStrengthIs(Object level) {
    return '강도: $level';
  }

  @override
  String get lockKeyBusy => '휴대폰의 보안 칩이 바빠요. 잠시 후 다시 시도해 주세요.';

  @override
  String get lockKeyLocked => '휴대폰 자체 PIN으로 한 번 잠금을 해제한 뒤 다시 시도해 주세요.';

  @override
  String get lockKeyWaiting => '휴대폰의 보안 칩으로 아직 확인 중';

  @override
  String get lockKeyLost => '이 휴대폰이 PIN을 확인하는 키를 잃어서, 일부 PIN이 열리지 않을 수 있어요. Kryfo를 초기화하고 백업을 복원할 수 있어요.';

  @override
  String get lockKeyReset => 'Kryfo 초기화';

  @override
  String get lockKeyResetTitle => 'Kryfo를 초기화할까요?';

  @override
  String get lockKeyResetLine => '이 휴대폰의 Kryfo 안에 있는 모든 것이 삭제되고 Kryfo가 닫혀요. 그런 다음 백업을 복원할 수 있어요. 숨긴 채팅은 그것이 열려 있을 때 만든 백업에서만 돌아와요.';

  @override
  String get lockKeyResetSureTitle => '되돌릴 수 없어요';

  @override
  String get lockKeyResetSureLine => '이 휴대폰의 Kryfo에 있는 모든 채팅, 키, 설정이 지금 사라져요.';

  @override
  String get lockKeyResetSure => '모두 삭제';

  @override
  String get flowVaultPassLine => '12자 이상. 휴대폰 키보드는 내가 입력하는 걸 볼 수 있으니, 단어를 학습하거나 동기화하지 않는 키보드를 쓰세요.';

  @override
  String get flowVaultPassLineDesk => '12자 이상. 다른 곳에서 쓰지 않는 걸로 고르세요.';

  @override
  String get flowVaultPassAgain => '같은 암호 문구 한 번 더';

  @override
  String get cardTitle => '보안 업데이트 마무리';

  @override
  String get cardLine => '다른 PIN도 쓴다면 여기서 각각 한 번씩 입력하세요.';

  @override
  String get cardType => 'PIN 입력';

  @override
  String get cardAnswer => '완료했어요. 다른 PIN을 입력하거나, 끝났으면 ‘완료’를 누르세요.';

  @override
  String get keyLine => '내 PIN은 이 휴대폰에서만 작동해요. 휴대폰이 PIN을 확인하는 키를 잃으면 Kryfo를 초기화하고 백업을 복원해야 해요. 숨긴 채팅은 그것이 열려 있을 때 만든 백업에서만 돌아와요.';

  @override
  String get keyLineUnlocked => '내 PIN은 이 휴대폰에서만, 그리고 휴대폰 잠금이 풀려 있을 때만 작동해요. 휴대폰이 PIN을 확인하는 키를 잃으면 Kryfo를 초기화하고 백업을 복원해야 해요. 숨긴 채팅은 그것이 열려 있을 때 만든 백업에서만 돌아와요.';

  @override
  String get keyLineScreenLock => '휴대폰이 잠겨 있을 때도 이 보호가 유지되도록 휴대폰에 화면 잠금을 설정하세요.';

  @override
  String get fileServerTryLater => '지금은 파일 서버가 가득 찼어요. 조금 뒤에 다시 시도해 주세요.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return '이 파일은 $size예요. 이 채팅의 모두가 Kryfo를 업데이트할 때까지 파일은 최대 $max까지예요.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return '이 채팅의 모두가 Kryfo를 업데이트할 때까지 파일은 최대 $max까지예요. 이 파일은 더 커요.';
  }

  @override
  String get fileDayLimit => '오늘 큰 파일을 많이 보냈어요. 내일 다시 시도해 주세요.';

  @override
  String get groupShotsBlocksAll => '이 그룹의 모든 휴대폰에서 스크린샷과 화면 녹화, 서로의 메시지 복사·전달·저장을 막아요.';

  @override
  String get groupShotsBlocksAllDesk => '여기서는 서로의 메시지 복사·전달·저장을 꺼요. Android용 Kryfo에서는 스크린샷과 화면 녹화도 막아요.';

  @override
  String get groupShotsStartsWhenAll => '여기 있는 모두가 자기 기기에서 스크린샷을 막을 수 있을 때까지 기다리는 중';

  @override
  String get groupShotsOnForAll => '여기 있는 모두에게 켜짐';

  @override
  String get groupShotsOnForAllDesk => 'Android용 Kryfo에서 켜짐';

  @override
  String get groupShotsOffAdminOnly => '꺼짐. 관리자만 바꿀 수 있어요';

  @override
  String get groupShotsWaitAdminOnly => '여기 있는 모두가 자기 기기에서 스크린샷을 막을 수 있을 때까지 기다리는 중. 관리자만 바꿀 수 있어요';

  @override
  String get groupShotsOnAdminOnly => '여기 있는 모두에게 켜짐. 관리자만 바꿀 수 있어요';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Android용 Kryfo에서 켜짐. 관리자만 바꿀 수 있어요';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명을 기다리는 중',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => '아직 적용 안 됨';

  @override
  String get groupShotsWaitingHint => '이 사람들의 기기가 스크린샷을 막을 수 있게 되면 스크린샷 막기가 모두에게 적용돼요. 누군가를 누르면 그룹에서 내보낼 수 있어요.';

  @override
  String get groupShotsNeedsUpdate => '기기에서 아직 스크린샷을 막을 수 없거나, 그 뒤로 온라인이 아니었어요';

  @override
  String get groupShotsBlockedByYou => '내가 차단함';

  @override
  String get groupShotsYouTurnedOnWait => '스크린샷 막기를 켰어요. 여기 있는 모두가 자기 기기에서 막을 수 있게 되면 모두에게 적용돼요.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name님이 스크린샷 막기를 켰어요. 여기 있는 모두가 자기 기기에서 막을 수 있게 되면 모두에게 적용돼요.';
  }

  @override
  String get groupShotsStarted => '스크린샷 막기가 여기 있는 모두에게 켜졌어요. 서로의 메시지 복사·전달·저장도 꺼져요.';

  @override
  String get groupShotsStartedDesk => 'Android용 Kryfo에서 스크린샷 막기가 켜졌어요. 서로의 메시지 복사·전달·저장도 꺼져요.';

  @override
  String get groupShotsPaused => '여기 있는 누군가의 기기에서 아직 스크린샷을 막을 수 없어요. 막을 수 있게 되면 다시 모두에게 적용돼요.';

  @override
  String get groupShotsCantYet => '아직 스크린샷을 막을 수 없어요';

  @override
  String get groupShotsAddTitle => '그래도 추가할까요?';

  @override
  String get groupShotsAddPauses => '이 사람들이 자기 기기에서 스크린샷을 막을 수 있게 될 때까지, 스크린샷 막기가 여기 있는 모두에게 적용되지는 않아요.';

  @override
  String get groupShotsLeaveStays => '스크린샷 막기는 그대로예요.';

  @override
  String get groupShotsBlockedHere => '이 그룹에서는 Kryfo가 스크린샷을 막아요';

  @override
  String get groupShotsBlockedHereDesk => '이 그룹에서는 복사·전달·저장이 꺼져 있어요';

  @override
  String get groupShotsMenuNote => '이 그룹에서는 다른 사람 메시지의 복사·전달·저장이 꺼져 있어요';

  @override
  String get groupShotsKeptOpen => '이 그룹에서는 다른 사람 파일을 다른 앱으로 여는 것이 꺼져 있어요';

  @override
  String get groupShotsOldNotice => '이 그룹에서 스크린샷 막기를 켰어요. 지금 쓰는 Kryfo로는 아직 안 되니 업데이트해 주세요.';

  @override
  String get captureShotTaken => '스크린샷을 찍었어요. 다른 누구에게도 알리지 않았어요.';

  @override
  String get captureRecording => '이 화면이 녹화되고 있어요. 다른 누구에게도 알리지 않았어요.';

  @override
  String get settingsDevices => '기기';

  @override
  String get devicesLinkedDevices => '연결된 기기';

  @override
  String get devicesThisPhoneOnly => '이 휴대폰만';

  @override
  String get devicesThisPhoneOnlyDesk => '이 컴퓨터만';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => '이 휴대폰';

  @override
  String get devicesThisPhoneDesk => '이 컴퓨터';

  @override
  String get devicesOnlyThisPhone => '기기를 연결하거나 제거할 수 있는 건 이 휴대폰뿐이에요';

  @override
  String get devicesOnlyThisPhoneDesk => '기기를 연결하거나 제거할 수 있는 건 이 컴퓨터뿐이에요';

  @override
  String devicesLinkedOn(Object date) {
    return '$date 연결됨';
  }

  @override
  String get devicesUsedToday => '오늘 사용함';

  @override
  String get devicesUsedThisWeek => '이번 주 사용함';

  @override
  String get devicesUsedThisMonth => '이번 달 사용함';

  @override
  String get devicesNotUsedYet => '아직 사용 안 함';

  @override
  String get devicesUnlinksToday => '열지 않으면 오늘 연결이 해제돼요';

  @override
  String get devicesUnlinksTomorrow => '열지 않으면 내일 연결이 해제돼요';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '열지 않으면 $daysString일 뒤 연결이 해제돼요',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => '컴퓨터에서 쓰는 Kryfo';

  @override
  String get devicesEmptyLine => '컴퓨터를 연결하면 거기서 메시지를 읽고 보낼 수 있어요.';

  @override
  String get devicesContactsSeeNothing => '연락처의 앱에는 내 기기가 표시되지 않아요.';

  @override
  String get devicesUnusedRule => '30일 동안 열지 않은 기기는 스스로 연결을 해제하고 거기 있는 채팅을 완전히 지워요.';

  @override
  String get devicesFull => '연결할 수 있는 기기 자리가 모두 찼어요. 다른 기기를 연결하려면 하나를 제거하세요.';

  @override
  String get devicesLinkADevice => '기기 연결';

  @override
  String get devicesRemoveAll => '다른 기기 모두 제거';

  @override
  String get devicesRemoveAllTitle => '다른 기기를 모두 제거할까요?';

  @override
  String get devicesRemoveAllLine => '연락처의 앱이 이 변경을 받으면, 그 기기들은 새 메시지를 받지 못하고 나로서 보낼 수도 없어요. 이 휴대폰에는 모든 게 남아요.';

  @override
  String get devicesRemoveAllYes => '모두 제거';

  @override
  String get devicesRemovedAll => '이제 이 휴대폰만 있어요';

  @override
  String devicesRemoveTitle(Object name) {
    return '$name 기기를 제거할까요?';
  }

  @override
  String get devicesRemoveLine => '연락처의 앱이 이 변경을 받으면, 그 기기는 새 메시지를 받지 못하고 나로서 보낼 수도 없어요. 다음에 온라인이 되면 그 기기에서 채팅을 완전히 지워요.';

  @override
  String get devicesRemove => '제거';

  @override
  String devicesRemoved(Object name) {
    return '$name 기기를 제거했어요';
  }

  @override
  String get devicesRename => '이름 바꾸기';

  @override
  String devicesRenameTitle(Object name) {
    return '$name 이름 바꾸기';
  }

  @override
  String get devicesRenameLine => '이 이름은 나만 봐요. 연락처는 절대 보지 못해요.';

  @override
  String get devicesNameComputer => '컴퓨터';

  @override
  String get devicesDeviceCode => '기기 코드';

  @override
  String get devicesDeviceCodeLine => '같은 코드가 그 기기의 설정에도 표시돼요.';

  @override
  String get devicesLinkStep1 => '컴퓨터에서 Kryfo를 여세요. 코드가 표시돼요.';

  @override
  String get devicesLinkStep2 => '이 휴대폰으로 코드를 스캔하세요.';

  @override
  String get devicesLinkStep3 => '두 화면에 같은 숫자 여섯 개가 보이는지 확인하세요.';

  @override
  String get devicesHistory => '기록';

  @override
  String get devicesHistoryCopy => '내 채팅 복사';

  @override
  String get devicesHistoryCopyHint => '메시지와, 최근 30일의 사진, 동영상, 음성 메모.';

  @override
  String get devicesHistoryNone => '연락처와 그룹만';

  @override
  String get devicesHistoryNoneHint => '메시지 없이 옮겨져요.';

  @override
  String get devicesSkipMedia => '사진과 동영상 건너뛰기';

  @override
  String get devicesSkipMediaHint => '글만 옮겨져요. 더 빠르고, 기기에 둘 것도 적어요.';

  @override
  String get devicesHiddenStay => '숨긴 채팅과 위장은 이 휴대폰에 남아요.';

  @override
  String get devicesHiddenStayDesk => '숨긴 채팅과 위장은 이 컴퓨터에 남아요.';

  @override
  String get devicesScanCode => '코드 스캔';

  @override
  String get devicesLinkReaching => '기기에 연결하는 중';

  @override
  String get devicesLinkReachingLine => '양쪽 모두 Kryfo를 열어 두세요. Tor를 거치면 1분쯤 걸릴 수 있어요.';

  @override
  String get devicesLinkCompare => '숫자가 같나요?';

  @override
  String get devicesLinkCompareLine => '새 기기에도 숫자 여섯 개가 보여요. 같을 때만 연결하세요.';

  @override
  String get devicesLinkMatch => '같아요';

  @override
  String get devicesLinkNoMatch => '달라요';

  @override
  String get devicesLinkLinking => '연결하는 중';

  @override
  String get devicesLinkLinkingLine => '새 기기를 설정하는 중이에요. 양쪽 모두 열어 두세요.';

  @override
  String get devicesLinkDone => '기기 연결됨';

  @override
  String get devicesLinkDoneLine => '연결된 기기에 표시되고, 거기서 이름을 바꾸거나 제거할 수 있어요.';

  @override
  String get devicesLinkUnreached => '기기에 연결할 수 없어요';

  @override
  String get devicesLinkUnreachedLine => '새 기기에서 Kryfo가 열려 있고 코드가 보이는지 확인한 뒤 다시 시도하세요.';

  @override
  String get devicesLinkStopped => '아무것도 연결하지 않았어요';

  @override
  String get devicesLinkStoppedLine => '숫자가 같아야 해요. 새 코드로 다시 시작하세요.';

  @override
  String get devicesLinkInterruptedLine => '연결이 중간에 끊겼어요. 새 코드로 다시 시작하세요.';

  @override
  String get devicesLinkAlreadyLine => '이 컴퓨터는 이미 연결되어 있어요. 연결된 기기에서 제거한 뒤 다시 연결하세요.';

  @override
  String get scanLinkTitle => '기기의 코드 스캔';

  @override
  String get scanLinkPoint => '새 기기의 코드에 비춰 주세요';

  @override
  String get scanLinkNotOne => '연결 코드가 아니에요';

  @override
  String get onboardingLinkToMyPhone => '내 휴대폰에 연결';

  @override
  String get joinTitle => '휴대폰에 연결';

  @override
  String get joinStep1 => '휴대폰에서 Kryfo를 여세요.';

  @override
  String get joinStep2 => '설정에서 연결된 기기, 그다음 기기 연결로 가세요.';

  @override
  String get joinStep3 => '휴대폰으로 이 코드를 스캔하세요.';

  @override
  String get joinWaiting => '휴대폰을 기다리는 중';

  @override
  String get joinPreparing => '코드를 준비하는 중';

  @override
  String get joinPreparingLine => 'Kryfo가 연결하는 중이에요. 이 컴퓨터가 온라인이 되면 바로 코드가 보여요.';

  @override
  String get joinPreparingSlow => '처음 시작할 때는 Tor가 연결되느라 1~2분 걸릴 수 있어요.';

  @override
  String get homeLinkedChatsComing => '채팅이 아직 휴대폰에서 오는 중이에요.';

  @override
  String get joinCodeLife => '코드는 10분 동안 유효해요.';

  @override
  String get joinCompareLine => '휴대폰에도 숫자 여섯 개가 보여요. 같을 때만 계속하세요.';

  @override
  String get joinLinking => '휴대폰에 연결하는 중';

  @override
  String get joinLinkingLine => '끝날 때까지 휴대폰에서 Kryfo를 열어 두세요.';

  @override
  String get joinDone => '휴대폰에 연결됨';

  @override
  String get joinDoneLine => '새 메시지가 이 기기에도 와요. 내 계정의 키 번호:';

  @override
  String get joinOpen => 'Kryfo 열기';

  @override
  String get joinUnreached => '휴대폰에 연결할 수 없어요';

  @override
  String get joinUnreachedLine => '휴대폰이 온라인이고 Kryfo가 열려 있는지 확인한 뒤 새 코드로 다시 시도하세요.';

  @override
  String get devicesNewNotice => '새 기기가 연결됐어요';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$date에 $name 기기가 내 계정에 연결됐어요. 연결된 기기를 열어 확인하세요.';
  }

  @override
  String get devicesNewNoticeMany => '새 기기들이 연결됐어요';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names 기기가 내 계정에 연결됐어요. 연결된 기기를 열어 확인하세요.';
  }

  @override
  String get devicesNewNoticeOpen => '열기';

  @override
  String get settingsLinkedToLine => '휴대폰에 연결됨. 백업과 초대는 휴대폰에 남아요.';

  @override
  String get devicesYourPhone => '내 휴대폰';

  @override
  String get desktopLockTitle => 'Kryfo가 잠겨 있어요';

  @override
  String get desktopLockBody => '이 컴퓨터의 암호 문구를 입력하세요.';

  @override
  String get desktopLockNewTitle => '이 컴퓨터에서 Kryfo 잠그기';

  @override
  String get desktopLockNewBody => 'Kryfo는 시작할 때마다 이 암호 문구를 물어요. 이 컴퓨터에 있는 메시지, 사진, 음성 메모, 파일, 연락처, 키를 잠가요.';

  @override
  String get desktopLockHonest => 'Kryfo 폴더를 복사한 사람은 자기 컴퓨터에서 가능한 한 빠르게 암호 문구를 시도해 볼 수 있어요. 무작위 단어 네 개 이상이면 버텨요. 짧은 암호 문구는 못 버텨요.';

  @override
  String get desktopLockForgot => '암호 문구가 없으면 여기 있는 메시지, 파일, 키를 아무것도 열 수 없어요. 우리도 못 열어요.';

  @override
  String get desktopLockField => '암호 문구';

  @override
  String get desktopLockRepeat => '같은 암호 문구 한 번 더';

  @override
  String get desktopLockSet => '이 암호 문구로 잠그기';

  @override
  String get desktopLockOpen => 'Kryfo 열기';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString자 이상';
  }

  @override
  String get desktopLockMismatch => '두 암호 문구가 같지 않아요';

  @override
  String get desktopLockWrong => '암호 문구가 아니에요';

  @override
  String get desktopLockFailed => 'Kryfo가 여기서 잠금을 열 수 없었어요. 다시 시작해 보세요.';

  @override
  String get desktopTrayQuit => 'Kryfo 종료';

  @override
  String get desktopTrayTip => 'Kryfo가 실행 중이고 메시지를 받고 있어요';

  @override
  String get desktopTrayLockedTip => '메시지를 받으려면 Kryfo를 여세요';

  @override
  String get desktopTrayStillRunning => 'Kryfo는 트레이에서 계속 실행 중이에요. 종료하려면 트레이 아이콘을 쓰세요.';

  @override
  String get desktopRunSection => '이 컴퓨터에서';

  @override
  String get desktopTrayHint => '창을 닫아도 메시지는 계속 와요.';

  @override
  String get desktopTrayOffLine => '창을 닫으면 Kryfo가 종료돼요.\n다시 열면 메시지가 와요.';

  @override
  String get desktopTrayNoneLine => '이 데스크톱에는 트레이 아이콘이 없어요.\n창을 닫으면 Kryfo가 종료돼요.';

  @override
  String get desktopStartRow => '컴퓨터와 함께 시작';

  @override
  String get desktopStartHint => '이 컴퓨터에 로그인하면 Kryfo가 트레이에서 시작해요.';

  @override
  String get desktopStartRefused => '이 컴퓨터가 Kryfo를 함께 시작하지 못하게 했어요.\n직접 시작하면 Kryfo가 열려요.';

  @override
  String get desktopStartHeldOff => 'Windows 시작 앱에서 Kryfo가 꺼져 있어요.\nWindows 설정, 앱, 시작 프로그램에서 켜세요.';

  @override
  String get desktopMicBlocked => '설정, 개인 정보 및 보안, 마이크에서 Windows가 데스크톱 앱의 마이크 사용을 허용하면 Kryfo가 녹음할 수 있어요.';

  @override
  String get desktopMicNone => '음성 메모를 녹음하려면 마이크를 연결하세요.';

  @override
  String get desktopNoCamera => 'Kryfo는 아직 이 컴퓨터에서 카메라를 쓸 수 없어요. 대신 링크나 코드를 쓰세요.';

  @override
  String get desktopAlreadyOpen => 'Kryfo가 이미 이 컴퓨터에서 열려 있어요.';

  @override
  String get desktopFolderNotYours => 'Kryfo 폴더가 이 컴퓨터의 다른 계정 것이라서 Kryfo가 열지 않아요.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo가 자기 폴더를 나만 쓸 수 있게 만들지 못해서 열지 않아요.';

  @override
  String get desktopLockOtherVersion => '이 잠금은 다른 버전의 Kryfo가 만든 것이라서 이 버전은 읽을 수 없어요.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo는 실행하는 동안 메모리에 비공개 폴더가 필요한데, 이 컴퓨터가 제공하지 않아서 열지 않아요.';

  @override
  String get inviteNotYet => '이 초대는 아직 유효하지 않아요. 휴대폰의 시간을 확인하세요.';

  @override
  String get inviteNotYetDesk => '이 초대는 아직 유효하지 않아요. 컴퓨터의 시간을 확인하세요.';

  @override
  String get inviteExpired => '이 초대는 만료됐어요. 새 초대를 부탁하세요.';

  @override
  String get inviteDamaged => '이 초대는 손상됐어요. 새 초대를 부탁하세요.';

  @override
  String get helloSent => '요청을 보냈어요. 상대가 온라인이 되면 보게 돼요.';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6 이상이 필요해요.';

  @override
  String get helloSentOld => '요청을 보냈어요. 상대가 이전 버전 Kryfo를 쓴다면 먼저 업데이트해야 해요.';

  @override
  String get modesPickHow => '메시지가 가는 방법을 고르세요. 언제든 바꿀 수 있어요.';

  @override
  String get modesPrivate => '비공개';

  @override
  String get modesPrivateTag => 'Tor · 필요하면 브리지';

  @override
  String get modesPrivateLine => '아무도 내 IP 주소나 내가 누구인지 몰라요. 우리 서버도요. 차단을 피해 가는 길을 스스로 찾아요.';

  @override
  String get modesDefault => '기본';

  @override
  String get modesFastTag => '우리 서버로 바로';

  @override
  String get modesFastLine => 'Tor를 건너뛰어서 메시지가 더 빨리 오고 배터리도 덜 써요. 우리 서버는 연결된 동안에만 내 IP 주소를 보고, 절대 기록하거나 보관하지 않아요. 연락처는 그걸 절대 보지 못해요. 내 네트워크에는 내가 Kryfo에 연결하는 게 보여요.';

  @override
  String get modesFastConnected => '빠름 · 연결됨';

  @override
  String get modesFastConnecting => '빠름 · 연결 중';

  @override
  String get modesFastDown => '빠름 · 우리 서버가 응답하지 않아요';

  @override
  String get modesBackupReady => '예비 서버가 늘 준비되어 있어서, 하나가 멈춰도 연결이 유지돼요.';

  @override
  String get modesDetails => '자세히';

  @override
  String get modesBothLine => '둘 다 모든 메시지를 종단 간 암호화해요. 달라지는 건 누가 내 IP 주소를 볼 수 있는지뿐이에요.';

  @override
  String get modesConnectionBridges => '연결과 브리지';

  @override
  String get modesWhatServersSee => '우리 서버가 볼 수 있는 것';

  @override
  String get serversTitle => '빠름 서버';

  @override
  String get serversLine => '모든 메시지가 두 서버로 동시에 가요. 먼저 응답한 쪽이 전달하고, 하나가 멈추면 다른 쪽이 이어받아요.';

  @override
  String get serversOne => '서버 1';

  @override
  String get serversTwo => '서버 2 · 다른 업체';

  @override
  String get serversConnected => '연결됨';

  @override
  String get serversConnecting => '연결 중';

  @override
  String get serversNotAnswering => '응답 없음';

  @override
  String serversMs(int ms) {
    return '${ms}ms';
  }

  @override
  String get serversQuicker => '더 빠름';

  @override
  String get serversBackups => '공개 릴레이';

  @override
  String get serversBackupsLine => '서버 1이 멈춘 동안에만, 그리고 Tor로만 쓰기 때문에 내 IP 주소를 절대 볼 수 없어요.';

  @override
  String get serversStandingBy => '대기 중';

  @override
  String get serversInUse => '사용 중';

  @override
  String get homeMergedTitle => '릴레이와 빠름이 이제 하나예요';

  @override
  String get homeMergedLine => '빠름을 쓰고 있어요. 예비 서버가 늘 준비되어 있어서, 하나가 멈춰도 연결이 유지돼요. 우리 서버에는 내 IP 주소가 보이지만, 내가 하는 말은 절대 보이지 않아요.';

  @override
  String get homeMergedGotIt => '알겠어요';

  @override
  String get homeMergedUsePrivate => '대신 비공개 쓰기';

  @override
  String get homeOursDownTitle => '우리 서버가 응답하지 않아요';

  @override
  String get homeOursDownLine => '몇 분 뒤 Tor가 연결되면 메시지는 공개 릴레이로도 가고, 우리 서버 중 하나가 응답하면 바로 다시 그쪽으로 돌아와요.';

  @override
  String get homeUsePrivate => '비공개 쓰기';

  @override
  String get homeSwitchedToPrivate => '비공개로 바꿨어요';

  @override
  String get homeUseFast => '빠름 쓰기';

  @override
  String get homeSwitchedToFastRoute => '빠름으로 바꿨어요';

  @override
  String get bridgesBridgeFirstFastSeen => '통하는 브리지를 Kryfo가 찾게 하세요. 빠름도 되지만, 이 네트워크에는 내가 Kryfo에 연결하는 게 보여요.';

  @override
  String get appServersNotAnswering => '서버가 응답하지 않아요';

  @override
  String get settingsPrivateTor => '비공개 · Tor';

  @override
  String get seenOurServers => '우리 서버';

  @override
  String get seenOurServersCould => '우리 서버가 볼 수도 있는 것';

  @override
  String get seenIpWhy => '비공개에서는 모든 것이 Tor로 나가서 우리 서버에는 출구 노드가 보일 뿐, 내가 보이지 않아요. 빠름에서는 우리 두 서버로 바로 연결돼요. 연결된 동안 내 IP 주소를 보지만 기록은 남기지 않아요. 첫 번째 서버가 멈춘 동안에는 빠름도 공개 릴레이를 쓰는데, 그건 Tor로만 써요.';

  @override
  String get chatAlbumItDisappearsWithNo => '모두에게서 삭제돼요.';

  @override
  String get groupChatAlbumItDisappearsWithNo => '모두에게서 삭제돼요.';

  @override
  String get homeInviteSomeone => '친구를 Kryfo에 초대하기';

  @override
  String get onboardingInviteHeadline => '이제 *누군가 초대*하세요.';

  @override
  String get onboardingInviteLead => '어떤 메신저로든 링크를 보내세요.\nKryfo가 열리거나, 받을 곳을 알려 줘요.';

  @override
  String get onboardingInviteSomeone => '누군가 초대하기 →';

  @override
  String get onboardingInviteGettingReady => '링크를 준비하는 중…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Kryfo에서 나를 추가해 주세요. Kryfo에서 쓰는 내 이름: $myId\n\n눌러서 추가하기:\n$link\n\n아직 Kryfo가 없다면 여기서 받으세요:\n$download\n\nKryfo는 비공개 메신저예요. 전화번호도, 이메일도 필요 없어요.';
  }

  @override
  String get inviteNotReady => '링크가 거의 준비됐어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get photoCropTitle => '이동 및 크기 조절';

  @override
  String get photoCropUse => '사진 사용';

  @override
  String get photoCropLabel => '원 안의 내 사진. 두 손가락으로 확대·축소, 끌어서 이동';

  @override
  String get photoCouldNotUse => '다른 사진으로 해 보세요. 이 사진은 읽을 수 없었어요.';

  @override
  String get photoTake => '사진 찍기';

  @override
  String get photoChoose => '갤러리에서 고르기';

  @override
  String get photoPickFace => '프로필 그림 고르기';

  @override
  String get photoView => '사진 보기';

  @override
  String get photoRemove => '사진 삭제';

  @override
  String get photoYourPhoto => '내 사진';

  @override
  String get photoYourPhotoLine => '내 연락처만 볼 수 있고, 종단 간 암호화돼요.';

  @override
  String get photoSetTheirs => '사진 설정';

  @override
  String get photoChangeTheirs => '사진 바꾸기';

  @override
  String get photoOnlyHere => '이 휴대폰에만';

  @override
  String get photoOnlyHereDesk => '이 컴퓨터에만';

  @override
  String photoForThem(Object name) {
    return '$name님의 사진';
  }

  @override
  String get photoOnlyHereLine => '나만 볼 수 있어요. 이 휴대폰에만 남아요.';

  @override
  String get photoOnlyHereLineDesk => '나만 볼 수 있어요. 이 컴퓨터에만 남아요.';

  @override
  String photoOf(Object name) {
    return '$name님의 사진';
  }

  @override
  String get groupPhotoTitle => '그룹 사진';

  @override
  String get groupPhotoLine => '그룹의 모두가 볼 수 있고, 종단 간 암호화돼요.';

  @override
  String get historyChatStaysShots => '이 채팅은 스크린샷이 막혀 있어서 내 휴대폰에 남아요.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name님은 이전 버전 Kryfo를 써요. 상대가 업데이트할 때까지 휴대폰에서 답장하세요.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name님은 아직 이 컴퓨터에서 보낸 메시지를 받을 수 없어요. 휴대폰에서 답장하세요.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return '$name님의 앱이 이 컴퓨터를 알아보기를 기다리는 중이에요. 지금은 휴대폰에서 답장하세요.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name님이 한동안 메시지를 보내지 않았어요. 지금은 휴대폰에서 답장하세요.';
  }

  @override
  String get linkedClearHereOnly => '여기 있는 모든 메시지가 이 컴퓨터에서만 지워져요. 휴대폰에는 남아요.';

  @override
  String get linkedDeleteHereOnly => '모든 메시지와 연락처가 이 컴퓨터에서만 사라져요. 휴대폰에는 채팅이 남아요.';

  @override
  String get linkedBlockHereOnly => '상대의 메시지가 이 컴퓨터에는 더 이상 오지 않아요. 상대에게는 알리지 않아요. 휴대폰에서도 막으려면 휴대폰에서도 차단하세요.';

  @override
  String get historyCopyTitle => '채팅 기록';

  @override
  String get historyCopyMaking => '채팅을 준비하는 중';

  @override
  String get historyCopyMakingLine => '휴대폰이 복사할 것을 모으고 있어요. 곧 시작해요.';

  @override
  String get historyCopyGoing => '채팅을 복사하는 중';

  @override
  String get historyCopyGoingLine => '끝날 때까지 두 기기 모두 온라인으로 두세요.';

  @override
  String historyCopySize(Object size) {
    return '모두 $size';
  }

  @override
  String get historyCopyWaiting => '다른 기기를 기다리는 중';

  @override
  String get historyCopyWaitingLine => '두 기기가 모두 온라인이 되면 복사가 저절로 이어져요.';

  @override
  String get historyCopyPaused => '복사가 잠깐 쉬는 중이에요';

  @override
  String get historyCopyPausedLine => '1분 뒤에 이어져요.';

  @override
  String get historyCopyWhole => '모든 메시지와 파일이 옮겨졌어요';

  @override
  String get historyCopyWholeLine => '빠진 게 없어요.';

  @override
  String get historyCopyRows => '연락처와 그룹이 옮겨졌어요';

  @override
  String get historyCopyRowsLine => '메시지 없이 옮겨졌어요. 이제부터 새 메시지는 이 기기에 표시돼요.';

  @override
  String get historyCopyGaps => '채팅 대부분이 옮겨졌어요';

  @override
  String get historyCopyGapsLine => '이 채팅들은 새 기기에 휴대폰보다 적게 있어요.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return '메시지: $got / $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return '파일: $got / $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString개 항목이 휴대폰에 남았어요',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => '너무 크거나 읽을 수 없어서 복사할 수 없어요.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채팅 $countString개가 휴대폰에 남았어요',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => '복사가 멈췄어요';

  @override
  String get historyCopyEndedLine => '더 이상 옮겨지지 않아요. 새로 복사하려면 기기를 다시 연결하세요.';

  @override
  String get historyCopyFailed => '복사를 끝낼 수 없었어요';

  @override
  String get historyCopyFailedLine => '새로 복사하려면 기기를 다시 연결하세요.';

  @override
  String get historyCopyStays => '휴대폰에 남은 것';

  @override
  String get historyCopySee => '복사 상태 보기';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '숫자 $countString자리',
      zero: '숫자 없음',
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
      other: '$countString자',
      zero: '문자 없음',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => '백업 진행률';

  @override
  String get a11yRestoreProgress => '복원 진행률';

  @override
  String get a11yExportProgress => '내보내기 진행률';

  @override
  String get a11yLockFileProgress => '잠금 진행률';

  @override
  String get a11yCleanProgress => '정리 진행률';

  @override
  String get a11yMessageActions => '메시지 작업';

  @override
  String get a11yRecordVoiceNote => '음성 메모 녹음';

  @override
  String get a11yRecording => '녹음 중';

  @override
  String a11yPhotoOn(String date) {
    return '사진, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return '$name님이 보낸 사진, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return '동영상, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return '$name님이 보낸 동영상, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $countString개',
      one: '새 메시지',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => '채팅 선택';

  @override
  String get wideSelectChatLine => '목록에서 채팅을 골라 쓰기 시작하세요.';

  @override
  String get wideListWidth => '채팅 목록 너비';

  @override
  String transferDoneOf(String done, String total) {
    return '$done/$total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => '1분 미만 남음';

  @override
  String transferLeftMinutes(String n) {
    return '약 $n분 남음';
  }

  @override
  String transferLeftHours(String n) {
    return '약 $n시간 남음';
  }

  @override
  String transferSending(String detail) {
    return '보내는 중 · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return '받는 중 · $detail';
  }

  @override
  String transferBoth(String detail) {
    return '주고받는 중 · $detail';
  }

  @override
  String get transferPause => '일시 중지';

  @override
  String get transferPauseDownload => '다운로드 일시 중지';

  @override
  String get transferDownload => '다운로드';

  @override
  String get transferResume => '계속';

  @override
  String get transferOnWifi => 'Wi-Fi에서 다운로드';

  @override
  String transferPausedAt(String detail) {
    return '일시 중지 · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fi를 기다리는 중 · $detail';
  }

  @override
  String get transferTapToDownload => '눌러서 받기';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => '파일 전송';

  @override
  String get transferChannel => '파일 전송';

  @override
  String get transferChannelLine => '파일을 보내거나 다운로드하는 동안 표시돼요. 채팅이나 파일 이름은 절대 보여 주지 않아요.';

  @override
  String get autoGetTitle => '자동 다운로드';

  @override
  String get autoGetLine => '여기 설정대로 파일이 누르지 않아도 와요. 기다리는 파일은 파일 서버에 최대 일주일 동안 남아 있어요.';

  @override
  String get autoGetPhotos => '사진';

  @override
  String get autoGetVideos => '동영상';

  @override
  String get autoGetFiles => '파일';

  @override
  String get autoGetAlways => 'Wi-Fi와 모바일 데이터';

  @override
  String get autoGetWifi => 'Wi-Fi에서만';

  @override
  String get autoGetNever => '안 함, 눌러서 다운로드';

  @override
  String get autoGetVoice => '음성 메모는 항상 다운로드돼요.';

  @override
  String get settingsFiles => '파일';

  @override
  String get desktopLockAccountBody => 'Kryfo가 이 컴퓨터에 보관하는 모든 것은 암호화되어 있어요. 컴퓨터 계정으로 열려요.';

  @override
  String get desktopLockAddPassphrase => '암호 문구 추가';

  @override
  String get desktopLockWithoutPassphrase => '암호 문구가 없으면 내 컴퓨터 계정을 쓰는 누구나 Kryfo를 열 수 있어요.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo가 이 컴퓨터의 키링에 키를 보관할 수 없었어요. 대신 암호 문구를 추가하세요.';

  @override
  String get desktopKeyMissing => '이 컴퓨터 계정에는 Kryfo 데이터의 키가 없어요. Kryfo 백업이 있으면 모든 걸 되돌릴 수 있어요. Kryfo 폴더를 옮겼다면, 원래 컴퓨터 계정에서 암호 문구를 추가한 뒤 다시 복사하세요.';

  @override
  String get desktopKeyUnreachable => 'Kryfo가 지금 이 컴퓨터의 키에 접근할 수 없어요. 컴퓨터가 요청하면 키링 잠금을 풀고 다시 시도하세요.';

  @override
  String get desktopPassRow => '이 컴퓨터의 암호 문구';

  @override
  String get desktopPassWindowsAccount => 'Windows 계정으로 잠김';

  @override
  String get desktopPassKeyring => '키링으로 잠김';

  @override
  String get desktopPassOffBody => 'Kryfo가 컴퓨터 계정으로 열려요.';

  @override
  String get desktopPassOnBody => 'Kryfo가 시작할 때마다 이 암호 문구를 물어요.';

  @override
  String get desktopPassChange => '암호 문구 바꾸기';

  @override
  String get desktopPassRemove => '암호 문구 없애기';

  @override
  String get desktopPassCurrent => '현재 암호 문구';

  @override
  String get desktopPassNew => '새 암호 문구';

  @override
  String get desktopPassStays => '이 컴퓨터에는 Kryfo가 쓸 수 있는 키링이 없어서 암호 문구는 그대로 있어요.';

  @override
  String get desktopPassAdded => '암호 문구를 추가했어요';

  @override
  String get desktopPassRemoved => '암호 문구를 없앴어요';

  @override
  String get desktopPassChanged => '암호 문구를 바꿨어요';

  @override
  String get desktopPassRemoveBody => '없애려면 암호 문구를 입력하세요. 그다음부터 Kryfo는 컴퓨터 계정으로 열려요.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo가 지금 이 컴퓨터의 보안 칩에 있는 키에 접근할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get desktopLockAccountRefused => 'Kryfo가 Windows 계정에 키를 보관할 수 없었어요. 대신 암호 문구를 추가하세요.';

  @override
  String get desktopPassStaysWindows => 'Kryfo가 Windows 계정에 키를 보관할 수 없어서 암호 문구는 그대로 있어요.';

  @override
  String get desktopBackupCardTitle => '가끔 백업하세요';

  @override
  String get desktopBackupCardLine => '무슨 일이 생겨도 백업이 있으면 모든 걸 되돌릴 수 있어요.';

  @override
  String get desktopBackupHint => '이 컴퓨터가 초기화되더라도 모든 걸 되돌려요.';

  @override
  String chatHealRestored(Object name) {
    return '$name님이 Kryfo를 다시 설정했어요';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$name님의 기기가 새 보안 세션을 시작했어요';
  }

  @override
  String chatHealHeldLine(Object name) {
    return '전에 $name님을 확인했어요. 번호를 확인하거나 계속 채팅을 고를 때까지 아무것도 보내지 않아요. 상대의 메시지는 계속 와요.';
  }

  @override
  String get chatKeepChatting => '계속 채팅';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '계속 채팅하려면 $name님이 Kryfo를 업데이트해야 해요';
  }

  @override
  String get restoreOlderTitle => '일부 채팅이 멈춰요';

  @override
  String restoreOlderOne(Object name) {
    return '$name님은 이전 버전 Kryfo를 써요. 상대가 업데이트할 때까지 그 채팅은 멈춰요.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first님과 $second님은 이전 버전 Kryfo를 써요. 그 사람들이 업데이트할 때까지 그 채팅은 멈춰요.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명',
    );
    return '$first님, $second님 외 $_temp0은 이전 버전 Kryfo를 써요. 그 사람들이 업데이트할 때까지 그 채팅은 멈춰요.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · 알파';
  }

  @override
  String get settingsDeskInTray => '트레이에서 실행 중';

  @override
  String get settingsDeskWhileOpen => 'Kryfo가 열려 있는 동안';

  @override
  String get onboardingDeskRunTitle => 'Kryfo는 계속 *실행*돼요.';

  @override
  String get onboardingDeskRunLead => '창을 닫으면 Kryfo는 트레이에서 기다려요.\n메시지는 계속 와요.\n둘 다 설정의 알림에서 바꿀 수 있어요.';

  @override
  String get savedLongPressAnyMessageDesk => '메시지를 오른쪽 클릭하고 저장을 고르면 여기에 남겨 둘 수 있어요.';

  @override
  String get chatFailedTapToRetryDesk => '실패 · 클릭해서 다시 시도';

  @override
  String get groupChatTapToRetryDesk => '! 클릭해서 다시 시도';

  @override
  String get chatDropHereToSend => '여기에 놓아 보내기';

  @override
  String get chatDropHereToAdd => '여기에 놓아 추가';

  @override
  String trayRemove(String name) {
    return '$name 빼기';
  }

  @override
  String trayReadyToSend(Object count) {
    return '보낼 준비 완료: $count';
  }

  @override
  String get trayPastedPicture => '붙여넣은 사진';

  @override
  String get voiceSeeTranscription => '받아쓰기 보기';

  @override
  String get voiceTranscribing => '받아쓰는 중…';

  @override
  String get voiceHideTranscription => '숨기기';

  @override
  String get voiceShowOriginalOnly => '원본만 보기';

  @override
  String get voiceCouldNotTranscribe => '말을 알아들을 수 없었어요';

  @override
  String get voiceNoSpeech => '이 메시지에는 말소리가 없어요';

  @override
  String get voiceTxNoMemory => '지금은 여유 메모리가 부족해요';

  @override
  String get voiceTranscriptLabel => '받아쓰기';

  @override
  String get voiceSettingsTitle => '음성 받아쓰기';

  @override
  String get voiceOnRow => '음성 메시지 받아쓰기';

  @override
  String get voiceOnHint => '모든 음성 메시지 아래에 제안해요';

  @override
  String get voiceOffDeletes => '끄면 저장된 받아쓰기가 삭제돼요.';

  @override
  String get voiceModelTitle => '음성 모델';

  @override
  String voiceModelLine(Object size) {
    return '약 $size 한 번만 다운로드하면 모든 언어에 쓸 수 있어요.';
  }

  @override
  String get voiceModelPrivacy => 'Tor로 다운로드해서 이 휴대폰에 보관해요. 음성 메시지는 절대 휴대폰 밖으로 나가지 않아요.';

  @override
  String get voiceModelPrivacyDesk => 'Tor로 다운로드해서 이 컴퓨터에 보관해요. 음성 메시지는 절대 컴퓨터 밖으로 나가지 않아요.';

  @override
  String get voiceModelFailNoTor => 'Tor가 아직 연결되지 않았어요. 모델은 Tor로만 다운로드하니, 연결되면 다시 시도하세요.';

  @override
  String get voiceModelRemoveTitle => '음성 모델을 없앨까요?';

  @override
  String get voiceModelRemoveLine => '이미 만든 받아쓰기는 남아요. 새로 받아쓰려면 모델이 다시 필요해요.';

  @override
  String get voiceKeptNote => '받아쓰기는 채팅과 함께 이 휴대폰에 암호화되어 보관되고, 채팅과 함께 삭제돼요.';

  @override
  String get voiceKeptNoteDesk => '받아쓰기는 채팅과 함께 이 컴퓨터에 암호화되어 보관되고, 채팅과 함께 삭제돼요.';

  @override
  String get voiceNotNow => '나중에';

  @override
  String get linkCheckWaitLine => '이 컴퓨터가 연결된 게 확인될 때까지 보내기는 기다려요.';

  @override
  String get unlinkedTitle => '이 기기는 연결이 해제됐어요';

  @override
  String get unlinkedRemovedLine => '휴대폰이 이 기기를 내 계정에서 제거해서, Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedUnusedLine => '30일 동안 열지 않아서, Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedSilentLine => '30일 동안 휴대폰에서 아무 소식이 없어서, Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedClockLine => '시계가 과거로 돌려져서, 채팅을 지키려고 Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedBrokenLine => '마지막으로 언제 열었는지 알 수 없어서, 채팅을 지키려고 Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedSelfLine => '내가 연결을 해제해서, Kryfo가 여기 보관하던 모든 걸 완전히 지웠어요.';

  @override
  String get unlinkedAgainLine => '채팅은 휴대폰에 그대로 있어요. 여기서 다시 Kryfo를 쓰려면 이 기기를 휴대폰에 연결하세요.';

  @override
  String get unlinkedClose => 'Kryfo 닫기';

  @override
  String get devicesLeave => '이 기기 연결 해제';

  @override
  String get devicesLeaveTitle => '이 기기의 연결을 해제할까요?';

  @override
  String get devicesLeaveLine => 'Kryfo가 휴대폰에 알리고 여기 보관하던 모든 걸 완전히 지워요. 채팅은 휴대폰에 남아요.';

  @override
  String get devicesLeaveYes => '연결 해제하고 지우기';

  @override
  String get devicesGoneNotice => '기기가 제거됐어요';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$date에 $name 기기가 내 계정에서 제거됐어요.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name 기기를 30일 동안 쓰지 않아서 $date에 내 계정에서 제거됐어요.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$date에 $name 기기가 스스로 연결을 해제하고 보관하던 걸 지웠어요.';
  }

  @override
  String get devicesChangedNotice => '기기가 바뀌었어요';

  @override
  String get devicesChangedLine => '무엇이 바뀌었는지 연결된 기기에서 확인하세요.';

  @override
  String get devicesUnknownNotice => '다른 곳에서 연결된 기기';

  @override
  String get devicesUnknownLine => '다른 Kryfo가 내 계정에 기기를 연결했어요. 이 휴대폰이 그 기기를 목록에서 뺐어요.';

  @override
  String get albumPrevious => '이전';

  @override
  String get albumNext => '다음';

  @override
  String get notesHoldHintDesk => '메모를 오른쪽 클릭하면 복사하거나 삭제할 수 있어요.';

  @override
  String get pinsNothingPinnedHereYetDesk => '아직 고정된 게 없어요. 메시지를 오른쪽 클릭하고 고정을 고르면, 채팅의 모두를 위해 여기에 놓여요.';

  @override
  String get chatGalleryDesk => '사진';

  @override
  String get groupChatGalleryDesk => '사진';

  @override
  String get photoChooseDesk => '사진 파일 고르기';

  @override
  String get wallpaperFromYourPhotosDesk => '사진 파일에서';

  @override
  String get notificationsSoundAndVibrationDesk => '소리';

  @override
  String get notificationsDeskSound => '알림음';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo 소리';

  @override
  String get notificationsDeskSoundSystem => '시스템 소리';

  @override
  String get notificationsPlaySoundHint => '이 컴퓨터의 알림마다';

  @override
  String bridgesShareBridgeN(String n) {
    return '브리지 $n 공유';
  }

  @override
  String get bridgesShareThisBridge => '이 브리지 공유';

  @override
  String get bridgesShareItPrivately => '믿을 수 있는 사람에게만 조용히 공유하세요. 공개 페이지에 올리지 않은 브리지가 더 오래 작동해요.';

  @override
  String get bridgesCopyBridge => '브리지 복사';

  @override
  String get bridgesBridgeCopied => '브리지 복사됨';

  @override
  String get bridgesSendBridgeTo => '브리지를 보낼 사람';

  @override
  String get linkedAddOnPhone => '사람은 휴대폰에서 추가하세요. 여기에도 표시돼요.';

  @override
  String get linkedGroupOnPhone => '그룹은 휴대폰에서 만드세요. 여기에도 표시돼요.';

  @override
  String get linkedLinkOnPhone => '이 링크는 휴대폰에서 여세요.';

  @override
  String get linkedDoOnPhone => '휴대폰에서 하세요.';

  @override
  String get linkedAskSent => '휴대폰으로 보냈어요. 휴대폰에서 추가하면 여기에도 표시돼요.';

  @override
  String linkedAskAdded(String name) {
    return '$name님이 이제 연락처에 있어요.';
  }

  @override
  String get linkedGroupAskSent => '휴대폰으로 보냈어요. 휴대폰에서 그룹을 만들면 여기에도 표시돼요.';

  @override
  String get linkedChangeAskSent => '휴대폰으로 보냈어요. 휴대폰에서 변경하면 여기에도 표시돼요.';

  @override
  String linkedGroupMade(String name) {
    return '$name 그룹이 만들어졌어요.';
  }

  @override
  String get linkedRemoveOnPhone => '사람 내보내기는 휴대폰에서 하세요.';

  @override
  String get groupMadeFromComputer => '컴퓨터에서 만들었어요.';

  @override
  String groupMadeFromNamed(String name) {
    return '$name에서 만들었어요.';
  }

  @override
  String get tipsTitle => 'Kryfo 후원';

  @override
  String get tipsHeadline => 'Kryfo를 *모두에게 무료*로';

  @override
  String get tipsLine => '광고도, 투자자도, 계정도 없어요. 팁은 서버와 Kryfo 작업 비용에 보태져요.';

  @override
  String get tipsLeave => '팁 보내기';

  @override
  String get tipsYours => '보유 중';

  @override
  String get tipsAsking => 'Google Play에 가격을 묻는 중';

  @override
  String get tipsBadgeOnly => '팁으로 받는 건 서포터 배지뿐이에요. 배지가 있든 없든 Kryfo의 모든 것은 모두에게 계속 무료예요.';

  @override
  String get tipsThroughPlay => '결제는 Google Play로 해요. 우리는 카드 정보도, 이름도 절대 보지 못해요.';

  @override
  String get tipsBadgeStays => '배지는 이 휴대폰에 있어요. ‘나’에서 배지를 보일지, 연락처에게 보여 줄지 고를 수 있어요.';

  @override
  String get tipsRestore => '내 배지 복원';

  @override
  String get tipsRestoreLine => '전에 팁을 보냈나요? 같은 Google 계정으로 로그인한 휴대폰이라면 어디서든 배지가 돌아와요.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '서포터 배지가 돌아왔어요',
        'patron': '후원자 배지가 돌아왔어요',
        'guardian': '수호자 배지가 돌아왔어요',
        'other': '서포터 배지가 돌아왔어요',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => '이 Google 계정으로는 아직 팁이 없어요';

  @override
  String get tipsUnavailable => '팁은 Google Play로 보내요. 이 휴대폰에서 Google Play가 작동하면 여기에 나와요.';

  @override
  String get tipsSoon => '곧 여기서 팁을 보낼 수 있어요.';

  @override
  String get tipsPending => 'Google Play가 아직 결제를 마무리하고 있어요. 결제가 끝나면 바로 배지가 와요.';

  @override
  String get tipsFailed => 'Google Play에서 결제가 끝나지 않았어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get tipsThanks => '고마워요';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '이제 서포터 배지가 있어요. 다른 건 열리지 않아요. Kryfo의 모든 것은 모두에게 계속 무료예요.',
        'patron': '이제 후원자 배지가 있어요. 다른 건 열리지 않아요. Kryfo의 모든 것은 모두에게 계속 무료예요.',
        'guardian': '이제 수호자 배지가 있어요. 다른 건 열리지 않아요. Kryfo의 모든 것은 모두에게 계속 무료예요.',
        'other': '이제 서포터 배지가 있어요. 다른 건 열리지 않아요. Kryfo의 모든 것은 모두에게 계속 무료예요.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': '팁 고마워요. 더 높은 서포터 배지는 그대로예요.',
        'patron': '팁 고마워요. 더 높은 후원자 배지는 그대로예요.',
        'guardian': '팁 고마워요. 더 높은 수호자 배지는 그대로예요.',
        'other': '팁 고마워요. 더 높은 서포터 배지는 그대로예요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => '팁으로 Kryfo의 독립을 지켜 주세요';

  @override
  String chatDeviceLinked(Object name) {
    return '$name님이 새 기기를 연결했어요';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name님이 기기를 제거했어요';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$name님의 기기 목록을 확인할 수 없었어요';
  }

  @override
  String get notesDropToKeep => '여기에 놓아 보관';

  @override
  String get notesKeepAnything => '글, 사진, 파일을 여기에 보관하세요. 내 모든 기기에 보여요.';

  @override
  String get notesGoneEverywhere => '내 모든 기기에서 영영 사라져요.';

  @override
  String get notesDeleteAllEverywhere => '모든 메모가 내 모든 기기에서 영영 사라져요.';

  @override
  String get notesDeleteAllHereOnly => '모든 메모가 이 기기에서만 사라져요. 휴대폰에는 남아요.';

  @override
  String get notesAddItem => '사진이나 파일 추가';

  @override
  String get notesVoiceNotKept => '음성 메모가 보관되지 않았어요';

  @override
  String get handleOlderKryfo => '상대가 이전 버전 Kryfo를 써요. 업데이트해 달라고 한 다음 추가하세요.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name님은 이전 버전 Kryfo를 써요. 여기서 메시지를 받으려면 업데이트해야 해요.';
  }

  @override
  String get groupMembersNeedUpdate => '이전 버전 Kryfo를 쓰는 멤버가 있어요. 여기서 메시지를 받으려면 업데이트해야 해요.';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfo가 닫혀 있을 때도 메시지가 오도록, Android에는 계속 떠 있는 무음 알림이 하나 필요해요.';

  @override
  String get toolsSendToAChat => '채팅으로 보내기';

  @override
  String get toolsOneFileAtATime => '한 번에 파일 하나';

  @override
  String get toolsLockThisFile => '이 파일 잠그기';

  @override
  String get toolsLockThisFileLine => 'Kryfo가 비밀번호로 잠글 수 있어서, 비밀번호를 아는 사람만 열 수 있어요.';

  @override
  String get toolsDropHere => '파일을 여기에 놓으면 도구에서 열려요';

  @override
  String get toolsCopyPicture => '사진 복사';

  @override
  String get toolsPictureCopied => '사진 복사됨';

  @override
  String get toolsCouldNotCopy => '사진을 복사할 수 없어요';

  @override
  String get cleanNotYetHere => '이 사진은 아직 여기서 정리할 수 없어요';

  @override
  String get cleanNotYetHereLine => '곧 나올 업데이트에서 이런 사진도 컴퓨터에서 정리할 수 있게 돼요. 사진은 원래 그대로예요.';

  @override
  String get deskLinkRowHint => '휴대폰의 Kryfo를 여기서 쓰기';

  @override
  String get deskLinkHead => '휴대폰의 Kryfo를 여기서 쓰기';

  @override
  String get deskLinkLine => '그러면 이 컴퓨터에 휴대폰의 채팅과 연락처가 보이고, 나로서 보내요.';

  @override
  String get deskLinkGoesTitle => '먼저 이 컴퓨터가 완전히 지워져요';

  @override
  String get deskLinkGoesLine => '이 컴퓨터의 자체 신원, 채팅, 연락처가 지워져요. 숨긴 채팅, 위장, 나에게 쓰는 메모도 사라져요. 내 폴더에 저장한 파일은 남아요.';

  @override
  String get deskLinkBackupRow => '먼저 백업';

  @override
  String get deskLinkBackupHint => '이 컴퓨터의 채팅을 12자 이상의 암호 문구로 파일에 보관해요';

  @override
  String get deskLinkConfirmLine => '이 컴퓨터의 신원과 채팅이 완전히 지워져요. 그다음 Kryfo가 스캔할 코드와 함께 다시 열려요.';

  @override
  String get deskLinkConfirmYes => '지우고 연결';

  @override
  String get deskLinkReplace => '이 컴퓨터의 신원 바꾸기';

  @override
  String get deskLinkErasing => '이 컴퓨터를 지우는 중';

  @override
  String get deskLinkErasingLine => '곧 Kryfo가 스캔할 코드와 함께 다시 열려요.';

  @override
  String get deskLinkNotStarted => '연결을 시작할 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String get settingsLinkedToYourPhone => '휴대폰에 연결됨';

  @override
  String get settingsLinkedPhoneHint => '백업과 초대는 휴대폰에 남아요';

  @override
  String get settingsUnlinkComputer => '이 컴퓨터 연결 해제';

  @override
  String get settingsUnlinkComputerTitle => '이 컴퓨터의 연결을 해제할까요?';

  @override
  String get settingsUnlinkComputerLine => '이 컴퓨터의 채팅은 지워져요. 휴대폰에는 모든 게 남아요.';

  @override
  String get metaReaderColourProfileName => '색 프로필 이름';

  @override
  String get cleanPixelMarksStay => '이미지 생성기가 숨겨 넣는 워터마크처럼 픽셀 자체에 숨겨진 표시와, 사진에 보이는 것은 그대로 남아요.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language 다운로드할까요? ($size)';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$language 다운로드 중…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return '$language 다운로드를 위해 Wi-Fi를 기다리는 중';
  }

  @override
  String translateLineNotYet(Object language) {
    return '$language 메시지 번역은 아직 지원되지 않아요';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fi를 기다리는 중이에요. 이 휴대폰이 Wi-Fi에 연결되면 다운로드가 저절로 시작돼요.';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fi를 기다리는 중이에요. 이 컴퓨터가 Wi-Fi에 연결되면 다운로드가 저절로 시작돼요.';

  @override
  String get translateWaitsWifiShort => 'Wi-Fi를 기다리는 중';

  @override
  String get translateWaitingTor => 'Tor를 기다리는 중';

  @override
  String get translateStalled => '1분 동안 받은 게 없어요. 계속 시도하는 중이에요.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return '메시지는 이 휴대폰 안에서 번역되고 밖으로 나가지 않아요. 그러려면 $language와 $other 언어 팩(합쳐서 약 $size)을 Tor로 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return '메시지는 이 컴퓨터 안에서 번역되고 밖으로 나가지 않아요. 그러려면 $language와 $other 언어 팩(합쳐서 약 $size)을 Tor로 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return '메시지는 이 휴대폰 안에서 번역되고 밖으로 나가지 않아요. 그러려면 $language와 $other 언어 팩(합쳐서 약 $size)을 우리 서버에서 한 번 다운로드해야 해요.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return '메시지는 이 컴퓨터 안에서 번역되고 밖으로 나가지 않아요. 그러려면 $language와 $other 언어 팩(합쳐서 약 $size)을 우리 서버에서 한 번 다운로드해야 해요.';
  }

  @override
  String get translateLanguagesHint => '한 번 다운로드하면 그다음부터 이 휴대폰 안에서 번역해요';

  @override
  String get translateLanguagesHintDesk => '한 번 다운로드하면 그다음부터 이 컴퓨터 안에서 번역해요';

  @override
  String get translateSuggested => '추천';

  @override
  String get translateMoreLanguages => '다른 언어';

  @override
  String get translateWaysBoth => '영어와 서로 번역';

  @override
  String get translateWaysInto => '영어로만 번역';

  @override
  String get translateWaysFrom => '영어에서만 번역';

  @override
  String get translateGet => '다운로드';

  @override
  String get translateRemove => '삭제';

  @override
  String translateRemoveTitle(Object language) {
    return '$language를 삭제할까요?';
  }

  @override
  String translateRemoveLine(Object size) {
    return '$size 공간이 비워져요. 이 언어로 저장된 번역도 삭제돼요. 언제든 다시 다운로드할 수 있어요.';
  }

  @override
  String get translateResumeShort => '계속';

  @override
  String get translateTagApp => '앱 언어';

  @override
  String get translateTagRead => '읽는 언어';

  @override
  String get chatInboxAnswerFromPhone => '이 채팅은 휴대폰에서 답장하세요.';

  @override
  String get chatInboxSendsWhenPhoneOnline => '휴대폰이 온라인이 되면 보내져요.';

  @override
  String get chatInboxFilesFromPhone => '파일은 휴대폰에서 보내세요.';

  @override
  String get devicesManyAnswersNotice => '컴퓨터를 확인하세요';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name 기기가 한 시간에 $count개가 넘는 답장을 보내려고 했어요. 내가 한 게 아니라면 제거하세요.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name 기기가 한 시간에 $count개가 넘는 메시지를 삭제하려고 했어요. 내가 한 게 아니라면 제거하세요.';
  }

  @override
  String get fileViewInKryfo => 'Kryfo에서 보기';

  @override
  String get fileOpenWith => '다른 앱으로 열기…';

  @override
  String get fileOpenWithNote => '다른 앱이 이 파일을 볼 수 있게 돼요. 그 전까지 Kryfo는 암호화해서 보관해요.';

  @override
  String get fileOtherAppKeepsCopy => '다른 앱에 사본이 남아요.';

  @override
  String fileFrom(String name) {
    return '보낸 사람: $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n줄',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => '이 파일은 텍스트가 아니에요. 저장하거나 다른 앱으로 열 수 있어요.';

  @override
  String fileShowsFirst(String size) {
    return '처음 $size만 보여요. 전부 읽으려면 파일을 저장하세요.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n쪽',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return '$page쪽';
  }

  @override
  String get fileSearchIn => '파일에서 검색';

  @override
  String get fileSearchHint => '이 PDF에서 단어 찾기';

  @override
  String get fileCopyOutside => '사본이 Kryfo 밖에 저장돼요.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n개 시트',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n개 슬라이드',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => '이 파일에서 찾기';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n행',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => '표로 보기';

  @override
  String get fileShowText => '텍스트로 보기';

  @override
  String fileTableRow(String n) {
    return '$n행';
  }

  @override
  String fileTableShowsRows(String n) {
    return '처음 $n행만 보여요. 다른 앱으로 모두 열 수 있어요.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return '처음 $n열만 보여요. 다른 앱으로 모두 열 수 있어요.';
  }

  @override
  String get filePictureNotHere => 'Kryfo가 이 이미지를 여기서 표시할 수 없어요. 저장하거나 다른 앱으로 열 수 있어요.';

  @override
  String get fileSvgSimple => '간단한 형태로 보여요. 다른 앱에서는 모든 세부 사항을 볼 수 있어요.';

  @override
  String get fileZoomIn => '확대';

  @override
  String get fileZoomOut => '축소';

  @override
  String get filePdfLocked => '이 PDF에는 비밀번호가 있어요. 읽으려면 다른 앱으로 여세요.';

  @override
  String get filePdfUnreadable => 'Kryfo가 이 PDF를 표시할 수 없어요. 저장하거나 다른 앱으로 열 수 있어요.';

  @override
  String get soundOpenPlayer => '플레이어 열기';

  @override
  String get soundSpeed => '재생 속도';

  @override
  String get soundClosePlayer => '플레이어 닫기';

  @override
  String get soundPlayingInKryfo => 'Kryfo에서 재생 중';

  @override
  String get soundBack15 => '15초 뒤로';

  @override
  String get soundForward15 => '15초 앞으로';

  @override
  String get soundRepeat => '반복';

  @override
  String get soundUpNext => '다음 재생';

  @override
  String soundVoiceFrom(String name) {
    return '$name님의 음성 메시지';
  }

  @override
  String get sendSheetTo => '보낼 사람';

  @override
  String get sendSheetCleaned => '보내기 전에 정리됨';

  @override
  String get sendSheetCleanedSome => '사진과 동영상은 정리돼요';

  @override
  String get sendSheetFiles => '파일';

  @override
  String get sendSheetRecent => '최근';

  @override
  String get sendSheetChoosePhotos => '사진과 동영상 고르기';

  @override
  String get sendSheetBrowseFiles => '이 휴대폰의 모든 파일 보기';

  @override
  String get sendSheetNoRecent => '채팅에서 주고받은 파일이 여기에 보여요.';

  @override
  String sendSheetChosen(String n) {
    return '선택됨, $n번째';
  }

  @override
  String get sendSheetAsFile => '파일로 보내기';

  @override
  String get sendSheetAsFileLine => '원본 화질, 압축 없음';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n개 보내기',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return '$name님과 공유한 것';
  }

  @override
  String sharedIn(String name) {
    return '$name에서 공유한 것';
  }

  @override
  String get sharedTabMedia => '미디어';

  @override
  String get sharedTabFiles => '파일';

  @override
  String get sharedTabVoice => '음성';

  @override
  String get sharedTabLinks => '링크';

  @override
  String get sharedNoPhotos => '이 채팅에서 보낸 사진이 여기에 보여요.';

  @override
  String get sharedNoFiles => '이 채팅에서 보낸 파일이 여기에 보여요.';

  @override
  String get sharedNoVoice => '이 채팅에서 보낸 음성 메시지가 여기에 보여요.';

  @override
  String get sharedNoLinks => '이 채팅에서 보낸 링크가 여기에 보여요.';

  @override
  String get sharedYourVoice => '내 음성 메시지';

  @override
  String get sharedOpensLink => '다른 앱에서 링크를 열어요';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return '재생 속도 $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at / $total';
  }

  @override
  String get chatReactHeart => '하트로 반응';

  @override
  String get homeDraftLabel => '임시 저장:';

  @override
  String homeDraftA11y(String text) {
    return '임시 저장: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle 사용 가능, 이걸로 하기';
  }

  @override
  String get notifRequestsChannel => '메시지 요청';

  @override
  String get notifRequestsChannelLine => '아직 추가하지 않은 사람의 첫 메시지';

  @override
  String get notifRequestPopups => '메시지 요청 팝업';

  @override
  String get notifRequestPopupsHint => '켜면 새 요청이 소리와 함께 팝업으로 떠요. 끄면 알림 안에서 조용히 기다려요.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => '채팅 열기';

  @override
  String bannerOpenWith(String name) {
    return '$name님과의 채팅 열기';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => '소리 없이 보내기';

  @override
  String get composerSendHoldHint => '길게 눌러 더 많은 옵션';

  @override
  String get homeGroupShotsLine => '메시지';

  @override
  String get autoGetFilesWait => '파일은 누를 때 다운로드돼요.';

  @override
  String fileSetGetAll(String size) {
    return '모두 받기 · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$total개 중 $done개 받는 중';
  }

  @override
  String fileUntil(String date) {
    return '$date까지';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보낼 파일 $n개',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => '파일을 길게 누르면 이름을 바꿀 수 있어요. 모든 파일은 보내기 전에 정리돼요.';

  @override
  String get trayHintSome => '파일을 길게 누르면 이름을 바꿀 수 있어요. 사진과 동영상은 정리돼요. 다른 파일은 그대로 보내져요.';

  @override
  String get trayTimeSoon => 'Tor로 1분 미만';

  @override
  String trayTimeMinutes(String n) {
    return 'Tor로 약 $n분';
  }

  @override
  String get trayTimeSoonDirect => '1분 미만';

  @override
  String trayTimeMinutesDirect(String n) {
    return '약 $n분';
  }

  @override
  String get torNeedsTrying => 'Tor 연결이 필요해요. 연결 중…';

  @override
  String trayMost(String size) {
    return '파일당 최대 $size';
  }

  @override
  String get trayRenameHint => '길게 눌러 이름 바꾸기';

  @override
  String get trayRenameTitle => '파일 이름 바꾸기';

  @override
  String get traySpoiler => '스포일러';

  @override
  String get filesSearchHint => '이름으로 파일 검색';

  @override
  String get filesClearSearch => '검색 지우기';

  @override
  String get filesAllTypes => '모든 종류';

  @override
  String get filesTypeTitle => '보여 줄 파일 종류';

  @override
  String get filesTypeDocs => '문서';

  @override
  String get filesTypeCode => '코드와 텍스트';

  @override
  String get filesTypeAudio => '오디오';

  @override
  String get filesTypeVideo => '동영상';

  @override
  String get filesTypeArchives => '압축 파일';

  @override
  String get filesTypeOther => '기타 파일';

  @override
  String get filesFromAnyone => '모든 사람';

  @override
  String filesFrom(String name) {
    return '보낸 사람: $name';
  }

  @override
  String get filesFromTitle => '보낸 사람별로 파일 보기';

  @override
  String get filesSomeone => '멤버';

  @override
  String get filesNewest => '최신순';

  @override
  String get filesOldest => '오래된순';

  @override
  String get filesLargest => '큰 순서';

  @override
  String get filesOrderTitle => '파일 정렬';

  @override
  String get filesOnPhone => '이 휴대폰에 있음';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $n개',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => '다른 이름이나 필터로 해 보세요.';

  @override
  String get filesOpen => '열기';

  @override
  String get filesShowInChat => '채팅에서 보기';

  @override
  String get spoilerLabel => '스포일러 사진';

  @override
  String get spoilerTapToSee => '눌러서 보기';

  @override
  String get selectStart => '선택';

  @override
  String get selectDone => '선택 끝내기';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => '다운로드 삭제';

  @override
  String get filesRemoveDownloadLine => '이 휴대폰의 공간이 비워져요. 메시지는 남아요. 파일은 다시 다운로드할 수 없으니, 필요하면 다시 보내 달라고 하세요.';

  @override
  String get filesRemoveDownloadYes => '삭제';

  @override
  String get fileNotHere => '이 휴대폰에서 삭제됨';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $n개를 버릴까요?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => '아직 아무것도 보내지 않았어요.';

  @override
  String get sendSheetDiscard => '버리기';

  @override
  String get sendSheetKeep => '그대로 두기';

  @override
  String get fileDocUnreadable => '이 문서는 여기서 볼 수 없어요. 저장하거나 다른 앱으로 열 수 있어요.';

  @override
  String get fileDocCut => '이 문서의 나머지는 너무 길어서 여기서 보여 줄 수 없어요.';

  @override
  String get mediaProgressPreparingNow => '준비 중';

  @override
  String get mediaProgressFinishing => '마무리 중';

  @override
  String archiveMore(String n) {
    return '+ $n개 더';
  }

  @override
  String archiveUnpacked(String size) {
    return '압축 해제 시 $size';
  }

  @override
  String get archiveProtected => '보호됨';

  @override
  String get settingsShareMenu => '공유 메뉴에 채팅 표시';

  @override
  String get settingsShareMenuHint => '다른 앱에서 공유할 때 최근 채팅이 이름과 함께 보여요.';

  @override
  String get settingsShareMenuHintLocked => '최근 채팅은 Kryfo 잠금이 풀려 있을 때만 다른 앱의 공유 메뉴에 이름과 함께 보여요.';

  @override
  String get settingsShareMenuDisguised => 'Kryfo가 다른 아이콘을 쓰는 동안에는 채팅이 공유 메뉴에 나오지 않아요.';

  @override
  String get connCheckTitle => '내 연결 확인';

  @override
  String get connCheckLine => '공유되는 건 이게 전부예요. 여기서 Tor가 어떻게 나가는지, 얼마나 걸렸는지, 무엇이 통하지 않았는지. IP 주소, 위치, 브리지 줄, 내 기기를 알아볼 수 있는 건 없어요. 복사하거나 보내기 전까지는 아무것도 나가지 않아요.';

  @override
  String get connCheckEnglish => '어디서나 똑같이 읽히도록 확인 결과는 영어로 되어 있어요.';

  @override
  String get connCheckAgain => '다시 확인';

  @override
  String get connCheckSend => 'Marios에게 보내기';

  @override
  String get storyRow => '내 이야기 나누기';

  @override
  String get storyHint => 'Kryfo를 쓰는 이유를 내 말로. 이야기는 동의가 있을 때만 공유돼요.';

  @override
  String get storyHintAnon => 'Kryfo를 쓰는 이유를 내 말로. 익명으로 써도 되고, 이야기는 동의가 있을 때만 공유돼요.';

  @override
  String get storyTemplate => 'Kryfo를 쓰는 이유:\n\n내가 사는 곳에서 막혀 있는 것:\n\n지역(선택):\n';

  @override
  String get chatFindingMessage => '메시지를 찾는 중';

  @override
  String get chatMessageGone => '그 메시지는 이제 없어요.';

  @override
  String get gifFavTab => '즐겨찾기';

  @override
  String get gifFavAdd => '즐겨찾기에 추가';

  @override
  String get gifFavAdded => '즐겨찾기에 추가했어요';

  @override
  String get gifFavCouldNotAdd => '즐겨찾기에 추가할 수 없어요. 다시 시도해 주세요.';

  @override
  String get gifFavRemove => '즐겨찾기에서 빼기';

  @override
  String get gifFavRemoved => '즐겨찾기에서 뺐어요';

  @override
  String get gifFavEdit => '즐겨찾기 편집';

  @override
  String get gifFavEditTitle => '내 *즐겨찾기*';

  @override
  String get gifFavEditHint => '길게 눌러 끌면 순서가 바뀌어요. X를 누르면 빠져요.';

  @override
  String get gifFavKept => '이 휴대폰에 암호화되어 보관돼요. GIF 검색 없이도 쓸 수 있어요.';

  @override
  String get gifFavKeptDesk => '이 컴퓨터에 암호화되어 보관돼요. GIF 검색 없이도 쓸 수 있어요.';

  @override
  String get gifFavEmptyTitle => '아직 즐겨찾기가 없어요';

  @override
  String get gifFavEmptyLine => '채팅이나 GIF에서 GIF를 길게 누르면 여기에 추가돼요.';

  @override
  String get gifFavMoveEarlier => '앞으로 이동';

  @override
  String get gifFavMoveLater => '뒤로 이동';

  @override
  String gifFavTileA11y(String number) {
    return '즐겨찾기 GIF $number';
  }

  @override
  String get groupPhotoRowHint => '그룹의 모두가 볼 수 있어요';

  @override
  String get groupPhotoYouChanged => '그룹 사진을 바꿨어요';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name님이 그룹 사진을 바꿨어요';
  }

  @override
  String get groupPhotoYouRemoved => '그룹 사진을 삭제했어요';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name님이 그룹 사진을 삭제했어요';
  }

  @override
  String get docTraceNames => '작성자 이름';

  @override
  String get docTraceDates => '날짜';

  @override
  String get docTraceApp => '앱과 기기 이름';

  @override
  String get docTraceHistory => '편집 기록';

  @override
  String get docTracePaths => '폴더 경로';

  @override
  String get docTracePreview => '미리보기 사진';

  @override
  String get docTraceTags => '노래 정보';

  @override
  String get docTracePhotoDetails => '사진 정보';

  @override
  String get docTraceOther => '기타 숨은 정보';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return '보내기 전에 정리됨: $list';
  }

  @override
  String get docSendAsItIsTitle => '그대로 보낼까요?';

  @override
  String get docCantCleanLine => 'Kryfo가 이 파일을 정리할 수 없어요. 원래 그대로 보내져요.';

  @override
  String get docCantCleanLocked => '비밀번호로 보호되어 있어서 Kryfo가 정리할 수 없어요. 원래 그대로 보내져요.';

  @override
  String get docCantCleanSigned => '서명이 되어 있어서, 정리하면 서명이 깨져요. 원래 그대로 보내져요.';

  @override
  String get docCantCleanPhoto => 'Kryfo가 이 사진을 정리할 수 없어요. 원래 그대로 보내져요.';

  @override
  String get docSendAsItIs => '그대로 보내기';

  @override
  String get deskBarMinimize => '최소화';

  @override
  String get deskBarMaximize => '최대화';

  @override
  String get deskBarRestore => '이전 크기로 복원';

  @override
  String get appearanceSystemBar => '시스템 제목 표시줄 사용';

  @override
  String get appearanceSystemBarHint => '다음에 Kryfo를 시작할 때 적용돼요';

  @override
  String get reactHeart => '하트';

  @override
  String get reactThumbsUp => '좋아요';

  @override
  String get reactLaughing => '웃음';

  @override
  String get reactSurprised => '놀람';

  @override
  String get reactSad => '슬픔';

  @override
  String get reactFire => '불';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, 내 반응';
  }

  @override
  String get reactHoldHint => '큰 효과 재생';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, 내 반응 포함. 누르면 취소';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. 누르면 나도 추가';
  }

  @override
  String get fmtBarLabel => '서식';

  @override
  String get fmtBold => '굵게';

  @override
  String get fmtItalic => '기울임꼴';

  @override
  String get fmtUnderline => '밑줄';

  @override
  String get fmtStrike => '취소선';

  @override
  String get fmtCode => '코드';

  @override
  String get fmtSpoiler => '스포일러';

  @override
  String get fmtLink => '링크';

  @override
  String get fmtQuote => '인용';

  @override
  String get fmtList => '목록';

  @override
  String get fmtLinkHint => '링크를 붙여넣거나 입력하세요';

  @override
  String get fmtLinkAdd => '링크 추가';

  @override
  String get fmtLinkCancel => '글자는 그대로 두기';

  @override
  String get fmtLinkSheetTitle => '이 링크를 열까요?';

  @override
  String fmtLinkSheetLine(String words) {
    return '글자에는 “$words”라고 쓰여 있어요. 실제로 가는 곳은 여기예요:';
  }

  @override
  String get fmtLinkOpen => '열기';

  @override
  String get fmtLinkCopy => '주소 복사';

  @override
  String get fmtLinkCopied => '주소 복사됨';

  @override
  String get fmtSpoilerHidden => '숨겨진 글자, 눌러서 보기';

  @override
  String get fmtCodeLabel => '코드';

  @override
  String get fmtCopy => '복사';

  @override
  String get fmtCopied => '복사됨';

  @override
  String get fmtCopyCode => '코드 복사';

  @override
  String get reactHoldPill => '❤️ 🔥 😂 또는 Fokia를 길게 누르면 큰 효과';

  @override
  String get fmtTipLead => '글자를 선택해 서식을 넣거나, 이렇게 입력하세요';

  @override
  String get fmtTipSamples => '**굵게** _기울임_ ||스포일러||';

  @override
  String get backupTipPill => '무슨 일이 생길 때를 대비해 가끔 백업하세요';

  @override
  String get linkCheckPillChecking => '연결 확인 중…';

  @override
  String get linkCheckPillRetrying => '확인 못 함, 다시 시도 중';

  @override
  String get sendSheetOpenInGallery => '갤러리에서 열기';

  @override
  String get pickNotOnPhone => '사진이 들어오지 않았어요. 클라우드에만 있다면 먼저 Google 포토에서 열어 주세요.';

  @override
  String get settingsBlockAi => 'AI와 스크린샷 막기';

  @override
  String get settingsBlockAiLine => '스크린샷을 막고 Gemini와 다른 어시스턴트가 Kryfo를 읽지 못하게 해요.';

  @override
  String get settingsBlockAiLineDesk => 'Kryfo 창의 스크린샷과 화면 녹화를 막고, Windows Recall에 남지 않게 해요.';

  @override
  String get shareOfflineRow => 'Kryfo 오프라인으로 공유';

  @override
  String get shareOfflineRowHint => '인터넷 필요 없음';

  @override
  String get shareNoKryfoYet => '아직 Kryfo가 없나요?';

  @override
  String get shareGiveOffline => '오프라인으로, 휴대폰에서 휴대폰으로 건네요';

  @override
  String get sharePickTitle => 'Kryfo 공유';

  @override
  String get sharePickHead => '인터넷이 없나요?\n*건네주세요.*';

  @override
  String get sharePickLine => '옆에 있는 사람에게 Kryfo를 주세요. 앱 스토어도, 인터넷도, 중간에 누구도 필요 없어요.';

  @override
  String get shareHow => '방법';

  @override
  String get sharePhoneToPhone => '휴대폰에서 휴대폰으로';

  @override
  String get shareBest => '추천';

  @override
  String get sharePhoneHint => '내 휴대폰이 작은 Wi-Fi를 만들어요. 상대가 스캔하고 다운로드해요.';

  @override
  String get sharePhoneHintOwn => '핫스팟을 켜세요. 상대가 스캔하고 다운로드해요.';

  @override
  String get shareSendFileHint => 'Quick Share, 블루투스 또는 다른 앱';

  @override
  String get shareUsb => 'USB 메모리나 SD 카드에 저장';

  @override
  String get shareUsbHint => '나중에 만날 사람을 위해';

  @override
  String get shareYourWords => '내 Kryfo의 4단어';

  @override
  String get shareTheirsShowSame => '상대의 Kryfo도 설치하면 같은 4단어를 보여줘요.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · Android 휴대폰용. iPhone은 App Store에서만 설치할 수 있어요.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => '2단계 중 1단계 · 상대 휴대폰';

  @override
  String get shareMakingWifi => '작은 Wi-Fi를 만드는 중';

  @override
  String get shareMakingWifiLine => '이 휴대폰과 상대 휴대폰만 쓰는 거예요. 몇 초면 돼요.';

  @override
  String get shareScanToJoin => '스캔해서 내 Wi-Fi에 연결';

  @override
  String get shareQrJoinLabel => 'Wi-Fi 연결 QR 코드';

  @override
  String get shareNetwork => '네트워크';

  @override
  String get sharePassword => '비밀번호';

  @override
  String get shareOnlyTheseTwo => '이 휴대폰과 상대 휴대폰만 쓰는 거예요. 인터넷에는 연결되어 있지 않아요.';

  @override
  String get shareLeftWifi => '이걸 위해 휴대폰이 원래 Wi-Fi 연결을 끊었어요. 공유를 멈출 때까지 Kryfo는 모바일 데이터를 써요.';

  @override
  String get shareTheyreConnected => '상대가 연결했어요';

  @override
  String get shareStepOneHotspot => '2단계 중 1단계 · 내 핫스팟';

  @override
  String get shareTurnOnHotspot => '핫스팟을 켜세요';

  @override
  String get shareOwnLine => '이 Android 버전에서는 Kryfo가 직접 Wi-Fi를 만들 수 없어요. 설정에서 스위치 하나면 돼요.';

  @override
  String get shareOpenHotspotSettings => '핫스팟 설정 열기';

  @override
  String get shareOwnStep2 => 'Wi-Fi 핫스팟 켜기';

  @override
  String get shareOwnStep3 => 'Kryfo로 돌아오기';

  @override
  String get shareHotspotOn => '핫스팟이 켜졌어요';

  @override
  String get shareWaitingHotspot => '핫스팟을 기다리는 중';

  @override
  String get shareOwnJoinLine => '상대는 자기 Wi-Fi 설정에서, 내 설정에 보이는 이름과 비밀번호로 연결해요. 모바일 데이터가 켜져 있으면 연결된 동안 상대도 쓸 수 있어요.';

  @override
  String get shareStepTwo => '2단계 중 2단계 · 상대 카메라';

  @override
  String get shareScanToDownload => '스캔해서 다운로드';

  @override
  String get shareQrPageLabel => 'Kryfo 다운로드 QR 코드';

  @override
  String shareOrOpen(String link) {
    return '또는 열기: $link';
  }

  @override
  String get shareWhileOpen => '이 코드는 이 화면이 열려 있는 동안만 작동해요.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '건 다운로드 완료',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '다운로드 중 · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => '다음 사람 준비 완료';

  @override
  String get shareWaitingThem => '상대를 기다리는 중';

  @override
  String get shareTheirsWillShow => '상대의 Kryfo에 보일 단어';

  @override
  String get shareCheckTogether => '함께 확인';

  @override
  String get shareKeepOpen => '상대가 끝낼 때까지 이 화면을 열어 두세요.';

  @override
  String get shareStop => '공유 멈추기';

  @override
  String get shareCheckTitle => '4단어 확인';

  @override
  String get shareSameWords => '같은 *4단어인가요?*';

  @override
  String get shareSameOk => '4단어로 뒤바뀐 사본을 알아챌 수 있어요. 진짜인지 확실히 하려면 내 Wi-Fi나 케이블로 공유하세요.';

  @override
  String get shareSameBad => '다른 단어: 쓰지 말고 지우라고 알려 주세요.';

  @override
  String get shareBackToSharing => '공유로 돌아가기';

  @override
  String get shareDoneHead => 'Kryfo를 *건넸어요*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명이 나에게서 받았어요.',
    );
    return '$_temp0 쓰기 전에 4단어를 확인하라고 알려 주세요.';
  }

  @override
  String get shareDoneOwn => '공유가 꺼졌어요. 핫스팟은 아직 켜져 있으니 다 쓰면 꺼 주세요.';

  @override
  String get shareNothingKept => '누가 다운로드했는지는 아무것도 남지 않아요.';

  @override
  String get shareWifiOffKept => '작은 Wi-Fi가 다시 꺼졌어요. 누가 다운로드했는지는 아무것도 남지 않아요.';

  @override
  String shareCheckVersionLine(String version) {
    return '상대 화면에도 Kryfo $version 버전이 보여야 해요. 더 오래된 버전인가요? 지워 달라고 하세요.';
  }

  @override
  String shareRxVersionLine(String version) {
    return '이 사본은 Kryfo $version 버전이에요. 친구 화면에도 같은 버전이 보여야 해요.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Kryfo $version 버전이에요. 처음 열면 같은 버전이 보여요.';
  }

  @override
  String get sharePageAfter => '설치한 뒤에는 다운로드한 파일을 지우고 저장된 이 Wi-Fi도 삭제하세요.';

  @override
  String get shareDeskOwnUnchecked => '아직 공식 배포본과 대조하지 않았어요. Tor가 연결되면 Kryfo가 확인해요.';

  @override
  String get shareDeskOwnOther => '공식 배포본과 달라서 Kryfo가 넘겨주지 않아요.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo는 확인한 설치 프로그램만 넘겨줘요';

  @override
  String get shareWifiOffKryfoKept => '작은 Wi-Fi가 다시 꺼졌어요. Kryfo는 누가 다운로드했는지 아무것도 남기지 않아요.';

  @override
  String get shareShowMyQr => '내 QR 보여주고 추가받기';

  @override
  String get shareStopped => '공유를 멈췄어요';

  @override
  String get shareStoppedZero => '이번에는 아무도 다운로드하지 않았어요. 작은 Wi-Fi가 다시 꺼졌어요.';

  @override
  String get shareStoppedZeroOwn => '이번에는 아무도 다운로드하지 않았어요. 핫스팟은 아직 켜져 있어요. 원할 때 설정에서 꺼 주세요.';

  @override
  String get shareStoppedLeft => '공유 화면을 떠나서 Kryfo가 공유를 멈췄어요. 진행 중이던 다운로드는 2분 동안 마칠 수 있었어요.';

  @override
  String get shareStoppedLock => 'Kryfo가 잠겨서 공유를 멈췄어요. 진행 중이던 다운로드는 2분 동안 마칠 수 있었어요.';

  @override
  String get shareStoppedGuess => '누군가 잘못된 링크를 너무 많이 시도해서 안전을 위해 Kryfo가 멈췄어요. 다시 시작하면 새 코드가 생겨요.';

  @override
  String get shareStartAgain => '다시 시작';

  @override
  String get shareFailedHead => '휴대폰이 Wi-Fi를 시작하지 않았어요';

  @override
  String get shareFailedLine => '핫스팟이나 다른 Wi-Fi 공유가 이미 켜져 있으면 이렇게 돼요. 끄고 다시 시도하세요.';

  @override
  String get shareFileInstead => '대신 앱 파일 보내기';

  @override
  String shareSignedSize(String size) {
    return '$size · Kryfo 서명';
  }

  @override
  String get shareFileLine => 'Quick Share와 블루투스는 인터넷 없이 돼요. 설치한 뒤 4단어를 함께 확인하세요.';

  @override
  String get shareChooseApp => '앱 고르기';

  @override
  String get shareUsbLine => 'USB 메모리를 꽂거나 카드를 넣은 뒤 골라 주세요. Kryfo가 앱 파일과 4단어가 적힌 짧은 메모를 저장해요.';

  @override
  String get shareUsbNoteHint => '4단어와 확인하는 방법';

  @override
  String get shareChooseWhere => '저장 위치 고르기';

  @override
  String get shareUsbPlace => 'USB 메모리나 카드';

  @override
  String get shareSaveToUsb => 'USB에 저장';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo 복사 중: $place';
  }

  @override
  String get shareKeepPlugged => '끝날 때까지 꽂아 두세요.';

  @override
  String shareSavedTo(String place) {
    return '저장 완료: *$place*';
  }

  @override
  String get shareSavedLater => '나중에 받는 사람: 앱을 설치하고, 4단어가 메모와 같은지 확인하세요.';

  @override
  String shareNoSpace(String place) {
    return '공간 부족: $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return '필요한 공간: $need. 남은 공간: $free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo가 거기에 저장하지 못했어요';

  @override
  String get shareSaveFailedLine => 'USB 메모리나 카드가 빠졌을 수 있어요. 다시 시도하거나 다른 곳을 고르세요.';

  @override
  String get shareChooseAnother => '다른 곳 고르기';

  @override
  String shareNoteTitle(String version) {
    return 'Android용 Kryfo $version';
  }

  @override
  String shareNoteHow(String file) {
    return '$file 파일을 설치하고 여세요. Kryfo는 처음 열 때 4단어를 보여줘요. 이 단어여야 해요:';
  }

  @override
  String get shareNoteSame => 'F-Droid, GitHub, kryfo.app의 모든 사본이 같은 단어를 보여줘요. 다른 단어라면 쓰지 말고 지우세요.';

  @override
  String shareWordsSaid(String words) {
    return '4단어: $words';
  }

  @override
  String get sharePageFriend => '누군가 Kryfo를 공유하고 있어요. 인터넷이 필요 없어요.';

  @override
  String sharePageDownload(String size) {
    return 'Kryfo 다운로드 · $size';
  }

  @override
  String get sharePageForAndroid => 'Android 휴대폰용';

  @override
  String get sharePageForAndroidNewer => 'Android 휴대폰용. 이 파일은 최신 휴대폰용이에요. 오래된 휴대폰에서 ‘앱이 설치되지 않았습니다’라고 나오면 나중에 kryfo.app이나 F-Droid에서 Kryfo를 받으세요.';

  @override
  String get sharePageThen => '그다음';

  @override
  String get sharePageStep1 => '브라우저가 물어보면 ‘유지’를 누르세요';

  @override
  String get sharePageStep2 => '파일을 열고 이 브라우저에서 설치를 허용하세요';

  @override
  String get sharePageStep3 => 'Kryfo를 열고 공유한 사람과 4단어를 확인하세요';

  @override
  String get sharePageWordsLabel => '공유한 사람의 Kryfo는 이 4단어를 보여줘요';

  @override
  String get sharePageWordsLine => 'Kryfo를 처음 열면 보여요. 다른 단어라면 쓰지 말고 지우세요.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifier가 있나요? 지문 시작: $start, 끝: $end.';
  }

  @override
  String get sharePageIosA => '이 페이지에는 Android 휴대폰용 Kryfo가 있어요.';

  @override
  String get sharePageIosB => 'iPhone은 App Store에서만 앱을 설치할 수 있어요.';

  @override
  String get shareRxIsReal => '진짜 Kryfo인가요?';

  @override
  String get shareRxCompare => '이 *4단어*를 비교하세요';

  @override
  String get shareRxLine => '공유한 사람에게도 같은 4단어가 보여요. 이 단어로 뒤바뀐 사본을 알아챌 수 있어요. 진짜인지 확실히 하려면 친구 자신의 Wi-Fi나 케이블로 받으세요.';

  @override
  String get shareRxSigned => 'F-Droid, GitHub, kryfo.app의 모든 Android 사본에 같은 단어가 나와요';

  @override
  String get shareRxDifferent => '다른 단어인가요? 쓰지 마세요. 지우고 Kryfo를 다시 받으세요.';

  @override
  String get shareRxTheyDont => '다르다';

  @override
  String get shareRxTheyMatch => '같다';

  @override
  String get shareRxWelcome => '*Kryfo*에 오신 걸 환영해요';

  @override
  String get shareRxWelcomeLine => '단어가 같아요. 설정해 볼까요.';

  @override
  String get shareRxSetUp => 'Kryfo 설정';

  @override
  String get shareGiveOfflinePc => '이 컴퓨터에서 오프라인으로 주기';

  @override
  String get shareKryfoWindows => 'Windows용 Kryfo';

  @override
  String get shareKryfoLinux => 'Linux용 Kryfo';

  @override
  String get shareKryfoAndroid => 'Android 휴대폰용 Kryfo';

  @override
  String get shareDeskPickLine => '이 컴퓨터에서 바로 가까이 있는 사람에게 Kryfo를 주세요. 앱 스토어도, 중간에 끼는 사람도 없어요.';

  @override
  String get shareDeskSmallWifi => '작은 Wi-Fi 만들기';

  @override
  String get shareDeskSmallHintWin => '이 컴퓨터와 상대만 쓰는 거라 공공장소에서 가장 안전해요. Windows가 못 만들면 핫스폿 설정을 열어 드려요.';

  @override
  String get shareDeskSmallHintLinux => '이 컴퓨터와 상대만 쓰는 거라 공공장소에서 가장 안전해요.';

  @override
  String get shareDeskLan => '이 Wi-Fi나 네트워크에서';

  @override
  String get shareDeskLanHint => '다른 컴퓨터용이에요. 링크를 열고 다운로드해요.';

  @override
  String get shareDeskLanPhones => 'Android 휴대폰은 작은 Wi-Fi나 USB 메모리로 받아요. 그래서 이 네트워크의 누구도 파일을 바꿔치기할 수 없어요.';

  @override
  String get shareDeskLanPhonesUsb => 'Android 휴대폰은 USB 메모리로 받아요. 그래서 이 네트워크의 누구도 파일을 바꿔치기할 수 없어요.';

  @override
  String get sharePageAndroidLan => '이 컴퓨터는 Android용 Kryfo를 자기 Wi-Fi나 USB 메모리로만 줘요. 그래서 공유 네트워크의 누구도 파일을 바꿔치기할 수 없어요. 친구에게 둘 중 하나를 부탁하세요.';

  @override
  String get shareDeskReplaceHead => '같은 이름의 파일을 바꿀까요?';

  @override
  String get shareDeskReplaceLine => '이 폴더에 같은 이름의 파일이 이미 있어요. Kryfo의 사본이 그 자리를 대신해요.';

  @override
  String get shareDeskReplace => '바꾸기';

  @override
  String get shareDeskUsb => 'USB 메모리나 폴더에 저장';

  @override
  String get shareDeskWhat => '이 컴퓨터가 공유하는 것';

  @override
  String get shareDeskReady => '준비됨';

  @override
  String get shareDeskNoCopy => '이 컴퓨터에 아직 설치 프로그램 사본이 없어요';

  @override
  String get shareDeskAndroidRow => 'Android 휴대폰';

  @override
  String get shareDeskAndroidGet => '아직 이 컴퓨터에 없어요. Tor로 한 번만 받으면 돼요.';

  @override
  String get shareDeskMakingLine => '이 컴퓨터와 상대 휴대폰만 쓰는 거예요. 몇 초면 돼요.';

  @override
  String get shareDeskOnlyTwo => '이 컴퓨터와 상대 휴대폰만 쓰는 거예요. 인터넷에는 연결되어 있지 않아요.';

  @override
  String get shareDeskOnlineLine => '이 컴퓨터와 상대 휴대폰만 쓰는 거예요. 연결되어 있는 동안 상대가 이 컴퓨터의 인터넷을 쓸 수 있어요.';

  @override
  String get shareDeskLeftWifi => '이 컴퓨터가 이걸 위해 원래 Wi-Fi에서 나왔어요. 공유를 멈추면 다시 연결돼요.';

  @override
  String get shareDeskStepWin => '1/2단계 · Windows 핫스폿';

  @override
  String get shareDeskTurnOnWin => 'Windows에서 모바일 핫스폿 켜기';

  @override
  String get shareDeskWinLine => '이 컴퓨터의 Wi-Fi로는 Kryfo용 네트워크를 만들 수 없어요. Windows는 스위치 하나로 만들 수 있어요.';

  @override
  String get shareDeskWinStep2 => '모바일 핫스폿 켜기';

  @override
  String get shareDeskWinOn => '모바일 핫스폿이 켜졌어요';

  @override
  String get shareDeskWinWaiting => '모바일 핫스폿을 기다리는 중';

  @override
  String get shareDeskWinJoin => '상대는 Windows가 거기 보여 주는 이름과 비밀번호로 연결해요. 이 컴퓨터가 온라인이면 연결된 동안 그 인터넷을 쓸 수 있어요.';

  @override
  String get shareDeskOnWifi => '이 Wi-Fi에서';

  @override
  String get shareDeskFirewall => 'Windows가 Kryfo의 이 네트워크 접근을 허용할지 물어요. 개인 네트워크를 선택하세요.';

  @override
  String get shareDeskOnlyNetwork => '이 네트워크에서만요. 인터넷에서는 접근할 수 없어요.';

  @override
  String get shareDeskOnlySmall => '이 작은 Wi-Fi에서만요.';

  @override
  String get shareDeskNewLink => '이 화면을 열 때마다 링크가 새로 바뀌어요.';

  @override
  String get shareDeskPublicHint => '카페 같은 공용 Wi-Fi에서는 작은 Wi-Fi를 만들거나 USB 메모리를 쓰세요.';

  @override
  String get shareDeskPublicHintUsb => '카페 같은 공용 Wi-Fi에서는 USB 메모리를 쓰세요.';

  @override
  String get shareDeskCanGet => '상대가 받을 수 있는 것 · 4단어를 확인하세요';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command 결과는 $hex로 시작해요';
  }

  @override
  String get shareDeskSameAndroid => 'F-Droid, GitHub, kryfo.app의 모든 Android 사본에 같은 단어가 나와요';

  @override
  String shareDeskPhonesSee(String name) {
    return '링크를 연 휴대폰에는 \"이 컴퓨터에는 $name만 있어요\"라고 보여요.';
  }

  @override
  String get shareDeskKeepOpen => '상대가 끝낼 때까지 이 창을 열어 두세요.';

  @override
  String get shareDeskBlockedHead => '다른 기기가 이 컴퓨터에 연결되지 않아요';

  @override
  String get shareDeskBlockedWin => '같은 Wi-Fi에 있는지 확인하세요. Windows가 Kryfo에 대해 물었다면 개인 네트워크에서 허용하세요.';

  @override
  String get shareDeskBlockedLinux => '이 컴퓨터의 방화벽이 Kryfo를 막고 있을 수 있어요. 허용하거나 USB 메모리를 쓰세요.';

  @override
  String get shareDeskUseUsb => '대신 USB 메모리 쓰기';

  @override
  String get shareDeskUseUsbShort => 'USB 메모리 쓰기';

  @override
  String get shareDeskPublicHead => '이 네트워크로는 공유할 수 없어요';

  @override
  String get shareDeskPublicLine => '여기서는 인터넷에서 이 컴퓨터에 접근할 수 있어서 Kryfo가 페이지를 열지 않아요. 작은 Wi-Fi를 만들거나 USB 메모리를 쓰세요.';

  @override
  String get shareDeskPublicLineUsb => '여기서는 인터넷에서 이 컴퓨터에 접근할 수 있어서 Kryfo가 페이지를 열지 않아요. USB 메모리를 쓰세요.';

  @override
  String get shareDeskOfflineHead => '이 컴퓨터는 어떤 네트워크에도 없어요';

  @override
  String get shareDeskOfflineLine => 'Wi-Fi에 연결하거나, 작은 Wi-Fi를 만들거나, USB 메모리를 쓰세요.';

  @override
  String get shareDeskOfflineLineUsb => 'Wi-Fi나 네트워크에 연결하거나 USB 메모리를 쓰세요.';

  @override
  String get shareDeskFailedHead => '이 컴퓨터가 Wi-Fi를 시작하지 못했어요';

  @override
  String get shareDeskFailedLine => 'Wi-Fi가 사용 중이거나 꺼져 있을 수 있어요. 다시 시도하거나 이 Wi-Fi에서 공유하세요.';

  @override
  String get shareDeskNoPageHead => 'Kryfo가 페이지를 열지 못했어요';

  @override
  String get shareDeskNoPageLine => '다시 시도하세요. 계속 그러면 USB 메모리를 쓰세요.';

  @override
  String get shareDeskPageOff => '페이지가 꺼졌고 포트도 닫혔어요.';

  @override
  String get shareDeskWinOffLine => 'Kryfo 페이지가 꺼졌어요. 다 끝나면 Windows 설정에서 모바일 핫스폿을 끄세요.';

  @override
  String get shareDeskStoppedZero => '이번에는 아무도 다운로드하지 않았어요. 페이지가 꺼졌고 포트도 닫혔어요.';

  @override
  String get shareDeskUsbLine => '저장할 것을 고르고, 그다음 USB 메모리나 폴더를 고르세요. 4단어가 적힌 짧은 메모도 함께 들어가요.';

  @override
  String get shareDeskNoteHint => '4단어와 해시 명령';

  @override
  String get shareDeskTotal => '합계';

  @override
  String get shareDeskChooseFolder => '폴더 선택';

  @override
  String get shareDeskOpenFolder => '폴더 열기';

  @override
  String get shareDeskSavedLater => '나중에 받는 사람은 실행하기 전에 파일의 4단어나 해시를 메모와 비교하세요.';

  @override
  String get shareDeskSpaceFewer => '파일 하나를 선택 해제하거나 다른 곳을 고르세요.';

  @override
  String get shareDeskSpaceOther => '다른 곳을 고르세요.';

  @override
  String get shareDeskPickFewer => '파일 줄이기';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, 오프라인으로 전달';
  }

  @override
  String get shareDeskNoteCheck => '실행하거나 설치하기 전에 파일을 확인하세요. 컴퓨터용 파일의 SHA-256 해시는 아래와 같은 글자로 시작해요. Android용 파일은 Kryfo를 처음 열 때 4단어를 보여 줘요.';

  @override
  String get shareDeskNoCopyHead => '이 컴퓨터에 아직 설치 프로그램 사본이 없어요';

  @override
  String get shareDeskNoCopyWin => '설치 파일로 설치하면 Kryfo가 사본을 하나 남겨 둬요. zip이나 예전 설치에는 없어요.';

  @override
  String get shareDeskNoCopyLinux => '받은 tar.gz를 install.sh에 넘기면 Kryfo가 사본을 하나 남겨 둬요.';

  @override
  String get shareDeskStillAndroid => '그래도 Android 휴대폰용 Kryfo는 줄 수 있어요.';

  @override
  String get shareDeskGetAndroidLine => 'Tor로 받고 나면 Android 휴대폰용 Kryfo를 줄 수 있어요.';

  @override
  String get shareDeskGetAndroid => 'Android 버전 받기';

  @override
  String get shareDeskOtherTitle => '다른 버전 받기';

  @override
  String get shareDeskOtherHead => '*Tor로* 받기';

  @override
  String get shareDeskOtherHeadRunning => '*Tor로* 받는 중';

  @override
  String get shareDeskOtherLine => 'Kryfo 릴리스 페이지에서 받아요. 모든 파일은 남기기 전에 Kryfo의 체크섬과 서명 키로 확인해요.';

  @override
  String get shareDeskOtherKeep => '그동안 Kryfo를 계속 쓸 수 있어요.';

  @override
  String get shareDeskOtherTor => '이 Kryfo 버전의 파일만요. 저절로 시작되지 않아요.';

  @override
  String shareDeskAlready(String size) {
    return '이미 이 컴퓨터에 있음 · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · 대부분의 휴대폰';

  @override
  String get shareDeskAndroidOlder => 'Android · 오래된 휴대폰';

  @override
  String get shareDeskMostHint => '더 작은 파일, 대부분의 휴대폰용';

  @override
  String get shareDeskChecked => '확인됨';

  @override
  String get shareDeskNext => '다음';

  @override
  String get shareDeskNotKept => '남기지 않음';

  @override
  String get shareDeskConnecting => 'Tor로 연결하는 중';

  @override
  String shareDeskOf(int done, String total) {
    return '$done / $total';
  }

  @override
  String get shareDeskFetchSig => 'Kryfo가 서명하지 않아 삭제했어요';

  @override
  String get shareDeskFetchHash => 'Kryfo 체크섬과 맞지 않아 삭제했어요';

  @override
  String get shareDeskFetchSpace => '이 컴퓨터에 공간이 부족해요';

  @override
  String get shareDeskFetchNet => '연결이 끊겼어요. 다시 시도하면 멈춘 곳부터 이어 받아요.';

  @override
  String get shareDeskStoppedGetting => '멈췄어요. 다시 시도하면 멈춘 곳부터 이어 받아요.';

  @override
  String get shareDeskGetThem => '받기';

  @override
  String get shareDeskStopGetting => '받기 멈추기';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name 다운로드 · $size';
  }

  @override
  String get sharePageAlsoHere => '여기에도 있어요:';

  @override
  String get sharePageBeforeRun => '실행하기 전에';

  @override
  String get sharePageCheckPs => 'PowerShell에서 파일을 확인하세요:';

  @override
  String get sharePageCheckTerm => '터미널에서 파일을 확인하세요:';

  @override
  String sharePageHashStarts(String hex) {
    return '해시는 $hex로 시작해요. 친구 화면에도 같은 내용이 이 4단어와 함께 보여요:';
  }

  @override
  String get sharePageSmartScreen => 'Windows가 PC를 보호했다고 할 수 있어요. \'추가 정보\'를 누른 다음 \'실행\'을 고르세요.';

  @override
  String get sharePageDiffStart => '시작이 다른가요? 실행하지 말고 삭제하세요.';

  @override
  String sharePageOnlyComputer(String name) {
    return '이 컴퓨터에는 $name만 있어요.';
  }

  @override
  String get sharePageAskAndroid => '친구에게 먼저 Android 버전을 받거나 다른 방법으로 앱 파일을 보내 달라고 하세요.';

  @override
  String get shareRxBadHead => '이 사본은 쓰지 마세요';

  @override
  String get shareRxBadLine => '지금 지우세요. 그다음 kryfo.app, F-Droid 또는 믿을 수 있는 사람에게서 Kryfo를 받으세요.';

  @override
  String get shareRxDelete => '이 앱 지우기';

  @override
  String get shareRxCompareAgain => '다시 비교';

  @override
  String get shareRxRedHead => '이 사본은 Kryfo가 서명하지 않았어요';

  @override
  String get shareRxRedLine => '이 4단어는 Kryfo의 단어가 아니에요. 쓰지 마세요. 지우고 Kryfo를 다시 받으세요.';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo의 단어: $words. F-Droid, GitHub, kryfo.app의 모든 사본에서 같아요.';
  }

  @override
  String get shareAppFile => '앱 파일 보내기';

  @override
  String get shareWordsAskLine => '상대의 Kryfo에 보이는 4단어를 읽어 달라고 하세요. 이건 내 단어예요.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $n장을 저장했어요',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '동영상 $n개를 저장했어요',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진과 동영상 $n개를 저장했어요',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$total개 중 $saved개를 저장했어요. 나머지는 뷰어에서 열어 저장할 수 있어요.';
  }

  @override
  String photoQualityAbout(String size) {
    return '약 $size';
  }

  @override
  String get voiceHowTitle => '작동 방식';

  @override
  String get voiceHowWhat => '음성 메시지가 글자로 바뀌어 각 메시지 바로 아래에서 읽을 수 있어요.';

  @override
  String get voiceHowHere => '모든 과정이 이 휴대폰에서 이루어지고 인터넷이 없어도 돼요. 듣는 내용은 어디에도 보내지지 않아요.';

  @override
  String get voiceHowHereDesk => '모든 과정이 이 컴퓨터에서 이루어지고 인터넷이 없어도 돼요. 듣는 내용은 어디에도 보내지지 않아요.';

  @override
  String voiceHowSize(String size) {
    return '음성 모델 Whisper는 약 $size예요. 덕분에 인터넷 없이도 여러 언어를 알아들어요. 한 번만 내려받고, 바꾸지 않으면 Wi-Fi에서만 받아요.';
  }

  @override
  String voiceHowDelete(String model) {
    return '지우려면 $model 옆의 휴지통을 누르세요. 이미 만든 텍스트는 남아 있어요.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $n개',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채팅 $c개에 새 메시지 $m개',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => '창을 닫으면';

  @override
  String get desktopCloseKeep => '계속 실행';

  @override
  String get desktopCloseQuit => 'Kryfo 종료';

  @override
  String get desktopCloseKeepLine => 'Kryfo가 트레이에 남아 있고 메시지가 계속 도착해요.';

  @override
  String get desktopCloseQuitLine => 'Kryfo가 종료돼요. 다시 열면 메시지가 도착해요.';

  @override
  String get desktopStartRowWindows => 'Windows와 함께 Kryfo 시작';

  @override
  String get shareInChat => 'Kryfo 채팅으로 보내기';

  @override
  String get shareInChatHint => '최신 Kryfo를 쓰고 건네줄 수 있는 연락처에게';

  @override
  String get shareChatLimit => '파일은 50 MB까지예요. Kryfo의 앱 파일만 그보다 클 수 있어요.';

  @override
  String shareChatAppTitle(String version) {
    return 'Android용 Kryfo $version';
  }

  @override
  String get shareChatAppPlain => 'Android용 Kryfo';

  @override
  String get shareChatNeedsLatest => '최신 Kryfo가 필요해요';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '받는 사람($name)에게 최신 Kryfo가 필요해요. 업데이트한 뒤 다시 시도하세요.';
  }

  @override
  String get shareChatUnknown => '상대가 메시지를 보내면 Kryfo가 버전을 알 수 있어요';

  @override
  String shareChatUnknownLine(String name) {
    return '$name에게서 메시지가 오면 Kryfo가 버전을 알 수 있어요. 그 뒤 다시 시도하세요.';
  }

  @override
  String get shareChatCantTake => '상대의 Kryfo는 앱 파일을 받을 수 없어요';

  @override
  String get shareChatOnPhone => '휴대폰에서 여세요';

  @override
  String get shareChatNotSent => '이 사본의 서명을 확인할 수 없어서 여기에 그대로 둬요.';

  @override
  String shareChatSending(int done, int total) {
    return '보내는 중 · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return '다운로드 · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return '공간이 부족해요. 필요한 공간 $need, 남은 공간 $free.';
  }

  @override
  String shareChatWords(String words) {
    return '4단어: $words';
  }

  @override
  String get shareChatSave => '저장';

  @override
  String get shareChatPass => '건네주기';

  @override
  String get shareChatInstallLine => '저장한 파일은 파일 앱에서 설치해요.';

  @override
  String get shareChatRefused => 'Kryfo가 서명한 파일이 아니어서 Kryfo가 삭제했어요.';

  @override
  String get linkConfirmTitle => '휴대폰에서 확인하세요';

  @override
  String get linkConfirmLine => '휴대폰에서 Kryfo를 여세요. 이 컴퓨터가 아직 연결돼 있다고 확인되면 여기서 메시지가 보내져요.';

  @override
  String get devicesLinkOwnWarning => '내 것이고 지금 눈앞에 있는 컴퓨터만 연결하세요. 연결한 사람은 누구든 내 모든 메시지를 읽고 보낼 수 있어요.';

  @override
  String get devicesNewComputerNotice => '새 컴퓨터가 연결됐어요';

  @override
  String get devicesNewComputerShade => '이 컴퓨터는 내 메시지를 읽고 보낼 수 있어요. 내 것이 아니면 Kryfo를 열어 제거하세요.';

  @override
  String get notesSyncedWithDevices => '내 기기와 동기화됨';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version 준비 완료';
  }

  @override
  String get pcUpdateReadyLine => '다운로드하고 확인했어요. 업데이트하려면 Kryfo가 다시 시작돼요.';

  @override
  String get pcUpdateNow => '업데이트';

  @override
  String get pcUpdateLater => '나중에';

  @override
  String get pcUpdateRefused => '이 다운로드가 서명된 릴리스와 일치하지 않아 아무것도 설치하지 않았어요. 다운로드 페이지에서 Kryfo를 받으세요.';

  @override
  String get pcUpdateNoFolder => '여기서는 Kryfo가 자기 폴더를 업데이트할 수 없어요. 새 버전은 다운로드 페이지에 있어요.';

  @override
  String get pcUpdateCouldNotStart => '업데이트를 시작하지 못했어요. 잠시 후 다시 시도하세요.';

  @override
  String get findNameRow => '@name으로 찾기';

  @override
  String get findNameRowLine => '공개 이름으로 사람을 찾습니다';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => '글자나 숫자를 3개 이상 입력하세요';

  @override
  String get settingsCantStop => 'Kryfo가 막을 수 없는 것';

  @override
  String get cantStopLede => 'Kryfo의 모든 기능은 설명한 그대로 작동해요. 여기에는 각 기능이 어디까지인지 적혀 있어요.';

  @override
  String get cantStopShotsHead => '채팅, 그룹, 방의 스크린샷 차단';

  @override
  String get cantStopShotsA11y => '화면 읽기를 허용한 앱(접근성 앱)은 여전히 채팅을 읽을 수 있어요.';

  @override
  String get cantStopShotsMod => '루팅되거나 변경된 휴대폰, 또는 차단을 무시하도록 변경된 Kryfo.';

  @override
  String get cantStopShotsDesk => 'Linux 컴퓨터에서는 스크린샷을 막을 수 없어요. Windows에서는 AI와 스크린샷 막기가 막아 줘요.';

  @override
  String get cantStopAiHead => 'AI와 스크린샷 막기';

  @override
  String get cantStopAiA11y => 'Android 8~13에서는 화면 접근을 허용한 앱(접근성)이 여전히 Kryfo를 읽을 수 있어요. Android 14부터는 TalkBack 같은 실제 접근성 도구만 읽을 수 있어요.';

  @override
  String get cantStopAiGemini => 'Gemini의 새로운 화면 자동화(Android 16, 일부 Pixel 및 Galaxy 휴대폰)는 직접 고른 앱에서만 작동하고, Kryfo는 거기에 포함되지 않아요. 아직 테스트해 보지 못했어요.';

  @override
  String get cantStopAiKeyboard => '키보드 앱은 다른 모든 앱에서처럼 Kryfo에서도 입력하는 내용을 봐요. 믿을 수 있는 키보드를 쓰세요.';

  @override
  String get cantStopAiDesk => 'Windows에서는 Recall과 화면 캡처가 차단돼요. Linux에서는 막을 수 없어요.';

  @override
  String get cantStopIconHead => '앱 아이콘 숨기기';

  @override
  String get cantStopIconApps => '휴대폰의 다른 앱은 여전히 Kryfo가 설치된 것을 볼 수 있어요.';

  @override
  String get cantStopIconAndroid => 'Android 자체의 대화상자와 안내 창에 앱 이름이 나올 수 있어요.';

  @override
  String get cantStopDeviceHead => '연결된 기기 삭제';

  @override
  String get cantStopDeviceKept => '누군가 손댄 기기에는 이미 받은 메시지가 남아 있을 수 있어요.';

  @override
  String get cantStopCleanHead => '사진과 동영상 정리';

  @override
  String get cantStopCleanMarks => '보이지 않는 워터마크와 카메라 센서 고유의 지문은 사진에 남아요.';

  @override
  String get cantStopCleanShown => '사진에 보이는 것(얼굴, 장소, 반사)도 그대로 남아요.';

  @override
  String get cantStopPassHead => '컴퓨터의 암호 문구';

  @override
  String get cantStopPassGuess => 'Kryfo 폴더를 복사한 사람은 자기 컴퓨터에서 암호 문구를 시도해 볼 수 있어요. 무작위 단어 4개 이상이면 버티지만, 짧은 암호 문구는 버티지 못해요.';

  @override
  String get cantStopOnSite => 'kryfo.app에서 읽기';

  @override
  String get trayVideoDeskLine => '컴퓨터에서는 동영상이 원본 화질로 전송됩니다.';

  @override
  String get fileNeedsTor => '큰 파일은 Tor로 보냅니다. Tor가 연결되면 눌러서 보내세요.';

  @override
  String get shareKryfoOlder => '오래된 휴대폰용 Kryfo';

  @override
  String get sharePickFirst => '먼저 첫 번째를 고르세요. 설치되지 않으면 다른 하나를 써 보세요.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return '먼저 받기 · $size';
  }

  @override
  String get shareOlderHint => '첫 번째가 설치되지 않는 휴대폰용';

  @override
  String get shareFetchSpacePhone => '이 휴대폰에 공간이 부족합니다';

  @override
  String shareGetFirstAbout(String size) {
    return '먼저 받기 · 약 $size';
  }

  @override
  String get nameOfferTitle => '@name 받기';

  @override
  String get nameOfferLine => '이름으로 나를 추가할 수 있어요';

  @override
  String get nameOfferYours => '내 @name';

  @override
  String handleRemoveLock(Object handle) {
    return '30일 동안 아무도 @$handle을 등록할 수 없어요.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle을 없앴어요';
  }

  @override
  String get handleListOff => '끔: 정확한 @name을 입력하면 여전히 나를 추가할 수 있어요.';

  @override
  String get handleListOn => '켬: 검색에서 일부만 입력해도 내 @name이 나타나요.';

  @override
  String get handleTakeBack => '최근에 놓아준 이름이에요. 되찾을 수 있는 건 나뿐이에요.';

  @override
  String get contactWhoTheyAre => '이 사람은';

  @override
  String get contactWordsAreTheirs => '이 사람의 세 단어. 안전 번호로 본인임을 확인할 수 있습니다.';
}
