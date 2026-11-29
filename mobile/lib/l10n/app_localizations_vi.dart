// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get atmosphereNone => 'Không có';

  @override
  String get atmosphereEmber => 'Than hồng';

  @override
  String get atmosphereDusk => 'Hoàng hôn';

  @override
  String get atmosphereMoss => 'Rêu';

  @override
  String get atmosphereRose => 'Hồng';

  @override
  String get atmosphereDots => 'Chấm bi';

  @override
  String get atmosphereGrid => 'Lưới';

  @override
  String get atmosphereWaves => 'Sóng';

  @override
  String get atmosphereDoodle => 'Nét vẽ';

  @override
  String get atmosphereRain => 'Mưa';

  @override
  String get atmosphereLateNight => 'Đêm khuya';

  @override
  String get atmosphereWarmAfternoon => 'Chiều ấm';

  @override
  String get atmosphereSnow => 'Tuyết';

  @override
  String get atmosphereDesert => 'Sa mạc';

  @override
  String get atmospherePaper => 'Giấy';

  @override
  String get accentYellow => 'Vàng';

  @override
  String get accentGrey => 'Xám';

  @override
  String get accentPurple => 'Tím';

  @override
  String get accentLime => 'Xanh chanh';

  @override
  String get accentVelvet => 'Đỏ nhung';

  @override
  String get accentBlue => 'Xanh dương';

  @override
  String get appearancePreview => 'Xem trước các cuộc trò chuyện của bạn với màu này';

  @override
  String get appearanceSampleIn => 'Tối nay vẫn hẹn chứ?';

  @override
  String get appearanceSampleOut => 'Ừ. Tám giờ, chỗ cũ.';

  @override
  String get appearanceSampleButton => 'Trả lời';

  @override
  String get appearanceAccentHint => 'Các nút, tin nhắn của bạn và liên kết sẽ mang màu này. Biểu tượng ứng dụng vẫn màu vàng.';

  @override
  String get appearanceChatWallpaper => 'Hình nền trò chuyện';

  @override
  String get appearanceEveryChat => 'Mọi cuộc trò chuyện';

  @override
  String get appearanceWallpaperHint => 'Hình nền riêng của một cuộc trò chuyện, chọn từ menu của nó, được ưu tiên. Ảnh ở lại trên điện thoại này, được mã hóa cùng các cuộc trò chuyện của bạn.';

  @override
  String get appearanceWallpaperHintDesk => 'Hình nền riêng của một cuộc trò chuyện, chọn từ menu của nó, được ưu tiên. Ảnh ở lại trên máy tính này, được mã hóa cùng các cuộc trò chuyện của bạn.';

  @override
  String get backupThatPassphraseDoesNot => 'Cụm mật khẩu đó không mở được tệp này';

  @override
  String get backupThatFileIsNot => 'Tệp đó không phải bản sao lưu Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Bản sao lưu này đến từ một bản Kryfo mới hơn. Hãy cập nhật ứng dụng rồi thử lại';

  @override
  String get backupThisFileIsDamaged => 'Tệp này bị hỏng và không thể đọc được';

  @override
  String get backupTheRestoreStoppedPartway => 'Khôi phục đã dừng giữa chừng';

  @override
  String get backupCouldNotMakeThe => 'Không tạo được khóa';

  @override
  String get contactCardMessageMeOn => 'Nhắn tôi trên';

  @override
  String get contactCardScanToAdd => 'Quét mã bằng Kryfo để thêm tôi.\nNgoài ba từ đó, thẻ này không biết gì về bạn.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Nhắn tôi trên Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Đã chặn';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Đã xác minh khóa trực tiếp';

  @override
  String get contactStatusWaitingInRequests => 'Đang chờ ở mục yêu cầu';

  @override
  String get deliveryModeAlwaysOn => 'Luôn bật';

  @override
  String get deliveryModeCheckIns => 'Kiểm tra định kỳ';

  @override
  String get deliveryModeThroughAHelperApp => 'Qua ứng dụng trợ giúp';

  @override
  String get deliveryModeNotYet => 'chưa có';

  @override
  String get deliveryModeJustNow => 'vừa xong';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString phút trước',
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
      other: '$countString giờ trước',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'hôm qua';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ngày trước',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Đã kết nối';

  @override
  String get deliveryModeConnecting => 'Đang kết nối';

  @override
  String get deliveryModeNotConnected => 'Chưa kết nối';

  @override
  String get deliveryModeCheckingNow => 'Đang kiểm tra';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'lần kiểm tra cuối $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'chưa kiểm tra lần nào';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Hiện đã kết nối · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Đang kết nối · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Chưa kiểm tra lần nào';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Kiểm tra lần cuối $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'ứng dụng trợ giúp';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Được $who đánh thức · chưa có lần nào';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Được $who đánh thức · lần cuối $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'ngày mai';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sau $countString ngày',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'sau một giờ';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sau $countString giờ',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'sau vài phút';

  @override
  String get lockStateUnlockKryfo => 'Mở khóa Kryfo';

  @override
  String get appInvalidUri => 'Uri không hợp lệ';

  @override
  String appBundleError(Object e) {
    return 'Lỗi gói: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Đã lưu rồi: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line khung thời gian dài';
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
      other: '$pString trang',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString sự kiện',
    );
    return '$line ($heldString trên $subsString, kết nối ${c}s, $_temp0, $_temp1)';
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
      other: '$pString trang',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString sự kiện',
    );
    return '$line (kết nối ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host ${secs}s bị ngắt';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host ${secs}s';
  }

  @override
  String get appTorWouldNotWake => 'Tor không khởi động được';

  @override
  String get appCheckStarted => 'Đã bắt đầu';

  @override
  String get appTorNotReadyIn => 'Tor chưa sẵn sàng sau 75s';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, không relay nào trả lời';

  @override
  String get appNoRelayReached => 'Không liên lạc được relay nào';

  @override
  String get appOkCapped => 'OK, bị cắt ngang';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, ${secsString}s, do push',
        'other': '$how, ${secsString}s, do tác vụ nền',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Không lưu được một tệp đính kèm trên điện thoại này';

  @override
  String get appAnAttachmentCouldNotDesk => 'Không lưu được một tệp đính kèm trên máy tính này';

  @override
  String get appGroup2 => 'Nhóm';

  @override
  String get appVoiceMessage => 'Tin nhắn thoại';

  @override
  String get appPhoto => 'Ảnh';

  @override
  String get appNewRequest => 'Yêu cầu mới';

  @override
  String get appSomeoneYouHaveNot => 'Một người mà bạn chưa thêm đã nhắn tin cho bạn';

  @override
  String appRequestFrom(String name) {
    return '$name đã nhắn tin cho bạn';
  }

  @override
  String get appSettingUpYourKeys => 'Đang thiết lập khóa của bạn';

  @override
  String get appOpeningYourChats => 'Đang mở các cuộc trò chuyện';

  @override
  String get appStartingTor => 'Đang khởi động Tor';

  @override
  String get appTimedMessagesAreNot => 'Tin nhắn tự hủy không được xóa. Hãy khởi động lại Kryfo';

  @override
  String get appVoiceMessage2 => 'Tin nhắn thoại';

  @override
  String appYou(Object body) {
    return 'Bạn: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Phòng này đã hết hạn';

  @override
  String get appYouAreAlreadyIn => 'Bạn đã ở trong phòng này rồi';

  @override
  String get appCouldNotMakeA => 'Không tạo được khóa phòng';

  @override
  String appJoined(Object linkName) {
    return 'Đã vào $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'Đang chờ vào phòng';

  @override
  String get roomJoinNotAnswering => 'Không phản hồi';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Đang chờ $room cho bạn vào…';
  }

  @override
  String get roomJoinWaitingLine => 'Bạn có thể viết ở đây khi đã vào phòng.';

  @override
  String get roomJoinNoAnswer => 'Phòng này không phản hồi.';

  @override
  String get roomJoinMayHaveEnded => 'Có thể phòng đã kết thúc.';

  @override
  String get roomJoinFullShort => 'Phòng đã đầy';

  @override
  String get roomJoinFull => 'Phòng này đã đầy.';

  @override
  String get roomJoinFullLine => 'Hiện không còn chỗ trống. Hãy thử lại sau, hoặc hỏi người đã chia sẻ liên kết.';

  @override
  String get appBooting => 'Đang khởi động...';

  @override
  String get appSettingUpYourIdentity => 'Đang thiết lập danh tính của bạn...';

  @override
  String get appAddSomeone => 'Thêm người';

  @override
  String get appScanTheirCodeOr => 'Quét mã của họ, hoặc dán thứ họ đưa cho bạn: một liên kết, một @tên người dùng, hoặc một liên kết phòng.';

  @override
  String get appScanTheirCodeOrDesk => 'Dán thứ họ đưa cho bạn: một liên kết, một @tên người dùng, hoặc một liên kết phòng.';

  @override
  String get appScanTheirCode => 'Quét mã của họ';

  @override
  String get appAKryfoLinkA => 'Liên kết Kryfo, liên kết phòng hoặc @name';

  @override
  String get appAddThem => 'Thêm họ';

  @override
  String get appEveryWayToAdd => 'Mọi cách để thêm người';

  @override
  String get appShowYourCodeSend => 'Hiện mã của bạn, gửi liên kết, đăng ký tên người dùng';

  @override
  String get appHelloFromTheOther => 'Xin chào từ phía bên kia';

  @override
  String get appIdentityRestored => 'Đã khôi phục danh tính';

  @override
  String get appIdentityCreated => 'Đã tạo danh tính';

  @override
  String get appStartingTor30s => 'Đang khởi động Tor (~30s)...';

  @override
  String get appScanOrImportA => 'Hãy quét hoặc nhập một peer trước';

  @override
  String get appEncryptingSending30s => 'Đang mã hóa + gửi (~30s)...';

  @override
  String get appTapStartListeningFirst => 'Hãy chạm “Bắt đầu nghe” trước';

  @override
  String get appYourKryfo => 'Kryfo của bạn';

  @override
  String get appUriCopied => 'Đã sao chép uri';

  @override
  String get appCopyUri => 'Sao chép uri';

  @override
  String get appAddAKryfo => 'Thêm một Kryfo';

  @override
  String get appScanQr => 'Quét QR';

  @override
  String get appPairingCode => 'Mã ghép nối';

  @override
  String get appOrPaste => '- Hoặc dán -';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get appImport => 'Nhập';

  @override
  String get appDev => 'Dev';

  @override
  String get appYourKryfo2 => 'Kryfo của bạn:';

  @override
  String get appRestoredFromDisk => 'Đã khôi phục từ bộ nhớ';

  @override
  String get appStartListening => 'Bắt đầu nghe';

  @override
  String get appListening => 'Đang nghe';

  @override
  String get appShowMyQr => 'Hiện QR của tôi';

  @override
  String get appImportPeer => 'Nhập peer';

  @override
  String get appPeer => 'Peer:';

  @override
  String get appMessageWillBeEncrypted => 'Tin nhắn (sẽ được mã hóa)';

  @override
  String get appEncryptSend => 'Mã hóa + gửi';

  @override
  String appStatus(Object status) {
    return 'Trạng thái: $status';
  }

  @override
  String get appSpeedPrivacy => 'Tốc độ & riêng tư →';

  @override
  String get appDisableAppLock => 'Tắt khóa ứng dụng?';

  @override
  String get appThePinWillBe => 'Mã PIN sẽ bị gỡ bỏ. Bất kỳ ai có điện thoại của bạn cũng sẽ thấy Kryfo khi họ mở nó.';

  @override
  String get appDisable => 'Tắt';

  @override
  String get appAppLockOn => 'Khóa ứng dụng · bật →';

  @override
  String get appAppLockOff => 'Khóa ứng dụng · tắt →';

  @override
  String get appTorIsOff => 'Tor đang tắt';

  @override
  String get appConnectedRoutedThrough3 => 'Đã kết nối · định tuyến qua 3 relay';

  @override
  String get appReadyToChatAddressFinishing => 'Sẵn sàng trò chuyện · địa chỉ đang hoàn tất';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor đang tắt. Hãy bật lên để kết nối riêng tư.';

  @override
  String get appTheFirstConnectionTakes => 'Lần kết nối đầu tiên mất một hai phút trong lúc Tor dựng một tuyến đường riêng tư. Sau đó tuyến này được lưu lại, nên những lần mở Kryfo sau sẽ nhanh hơn nhiều.';

  @override
  String get appTorNoRelayYet => 'Tor đã chạy, nhưng chưa có relay nào phản hồi. Kryfo vẫn tiếp tục thử, và tin nhắn sẽ chờ ở đây cho đến khi có relay phản hồi.';

  @override
  String get appRelayAndFastModes => 'Nhanh bỏ qua Tor nên nhanh hơn. Nằm trong cài đặt, mục tốc độ và quyền riêng tư, và có nói rõ cái giá phải trả.';

  @override
  String get appOffline => 'Ngoại tuyến';

  @override
  String get appTorOff => 'Tor tắt';

  @override
  String get appTorReady => 'Tor sẵn sàng';

  @override
  String get appConnecting2 => 'Đang kết nối';

  @override
  String get appWaitingForARelay => 'Đang chờ relay';

  @override
  String appStartingTorPct(Object pct) {
    return 'Đang khởi động Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Đang nhận tin nhắn mới';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Tạm dừng · $count trên $count2 · đang chờ phần còn lại';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Đang nhận tệp · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Hủy gửi';

  @override
  String get metaReaderEndsBeforeItShould => 'kết thúc sớm bất thường';

  @override
  String get metaReaderCouldNotBeRead => 'không đọc được';

  @override
  String get metaReaderExifThatCannotBe => 'exif không đọc được';

  @override
  String get metaReaderSamsungTrailer => 'phần đuôi samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'khối $type';
  }

  @override
  String get metaReaderExifFlagSet => 'có cờ exif';

  @override
  String get metaReaderXmpFlagSet => 'có cờ xmp';

  @override
  String metaReaderAppBlock(Object id) {
    return 'khối app $id';
  }

  @override
  String get metaReaderUuidBox => 'hộp uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'hộp $printable';
  }

  @override
  String get metaReaderAttachedData => 'dữ liệu đính kèm';

  @override
  String metaReaderItem(Object printable) {
    return 'mục $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Đã được phép chạy nền';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Cho phép Kryfo chạy nền';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Điện thoại của bạn tạm dừng các ứng dụng để tiết kiệm pin. Nếu không có ngoại lệ, Kryfo không thể nhận tin nhắn khi đang đóng.';

  @override
  String get commonAllow => 'Cho phép';

  @override
  String get commonSkip => 'Bỏ qua';

  @override
  String get miuiAutostartOpenSettings => 'Mở cài đặt';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Không mở được. Hãy tìm mục tự khởi động trong cài đặt điện thoại';

  @override
  String get batteryGuideHuawei => 'Huawei và Honor đóng các ứng dụng do chúng tự quản lý. Ở màn hình tiếp theo, hãy tìm Kryfo, tắt Quản lý tự động, rồi để bật Tự khởi chạy, Khởi chạy phụ và Chạy trong nền.';

  @override
  String get batteryGuideOppo => 'Oppo và Realme dừng các ứng dụng chạy nền. Ở màn hình tiếp theo, hãy tìm Kryfo và cho phép Tự khởi chạy. Trong phần Pin, hãy cho phép cả hoạt động nền của nó.';

  @override
  String get batteryGuideVivo => 'Vivo dừng các ứng dụng chạy nền. Ở màn hình tiếp theo, hãy tìm Kryfo và cho phép nó khởi động trong nền. Trong phần Pin, hãy cho phép cả mức dùng điện cao khi chạy nền.';

  @override
  String get batteryGuideSamsung => 'Samsung cho ngủ các ứng dụng mà nó cho là không dùng đến. Ở màn hình tiếp theo, hãy mở Giới hạn sử dụng nền và thêm Kryfo vào Ứng dụng không bao giờ ngủ.';

  @override
  String get batteryGuideOnePlus => 'OnePlus dừng các ứng dụng chạy nền. Ở màn hình tiếp theo, hãy tìm Kryfo và cho phép Tự khởi chạy. Trong phần Pin, hãy chọn Không tối ưu hóa.';

  @override
  String get batteryGuideXiaomiTitle => 'Giữ Kryfo luôn chạy';

  @override
  String get batteryGuideXiaomi => 'Xiaomi dừng các ứng dụng chạy nền, kể cả khi đã bật tự khởi chạy. Để tin nhắn vẫn đến:';

  @override
  String get batteryGuideXiaomiStep1 => 'Tự khởi chạy: bật cho Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Trình tiết kiệm pin: đặt Kryfo thành “Không hạn chế”.';

  @override
  String get batteryGuideXiaomiStep3 => 'Ứng dụng gần đây: nhấn giữ Kryfo rồi chạm vào ổ khóa, để “Xóa tất cả” và tính năng dọn dẹp của điện thoại không tắt nó.';

  @override
  String get batteryGuideXiaomiAfter => 'Nếu điện thoại vẫn dừng Kryfo, bạn sẽ không nhận được gì cho đến khi mở lại ứng dụng.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Tin nhắn mới từ các liên hệ của bạn, được mã hóa';

  @override
  String get notificationsNewMessage => 'Tin nhắn mới';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Tin nhắn mới từ các liên hệ của bạn, được mã hóa';

  @override
  String get notificationsNewMessage2 => 'Tin nhắn mới';

  @override
  String get notificationsSomeone => 'Ai đó';

  @override
  String get notificationsEncrypted => 'Được mã hóa';

  @override
  String get rooms24h => '24 giờ';

  @override
  String roomsD(Object inDays) {
    return '$inDays ngày';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours giờ';
  }

  @override
  String get rooms24Hours => '24 giờ';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ngày',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'một giờ';

  @override
  String get roomsAboutAnHour => 'khoảng một giờ';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giờ',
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
      other: 'khoảng $countString giờ',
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
      other: '$countString phút',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'một phút';

  @override
  String get roomsExpired => 'Đã hết hạn';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays ngày $h giờ';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours giờ $m phút';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes phút';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Tự nhận là $shown, một cái tên đã có người khác dùng ở đây';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Đừng gửi tiền hay mã cho người bạn chưa từng gặp.';
  }

  @override
  String get scamShieldAsksForSecret => 'Hỏi mã, mã PIN hoặc các từ khôi phục';

  @override
  String get scamShieldAsksForMoneyFast => 'Đòi tiền và hối thúc';

  @override
  String get scamShieldPromisesProfit => 'Hứa hẹn lợi nhuận dễ dàng';

  @override
  String get scamShieldClaimsSupport => 'Tự nhận là Kryfo hoặc đội hỗ trợ';

  @override
  String get scamShieldDismiss => 'Ẩn';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Tên trùng với liên hệ $shown của bạn';
  }

  @override
  String get scamShieldLinksToALookalike => 'Dẫn tới trang nhái một trang web nổi tiếng';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get archivedArchived => 'Đã lưu trữ';

  @override
  String get archivedCount0 => 'Không';

  @override
  String get archivedCount1 => 'Một';

  @override
  String get archivedCount2 => 'Hai';

  @override
  String get archivedCount3 => 'Ba';

  @override
  String get archivedCount4 => 'Bốn';

  @override
  String get archivedCount5 => 'Năm';

  @override
  String get archivedCount6 => 'Sáu';

  @override
  String get archivedCount7 => 'Bảy';

  @override
  String get archivedCount8 => 'Tám';

  @override
  String get archivedCount9 => 'Chín';

  @override
  String get archivedCount10 => 'Mười';

  @override
  String get archivedChatRestingHereIt => 'Cuộc trò chuyện đang nghỉ ở đây. Nó sẽ im lặng cho đến khi người kia nhắn, rồi trở lại đầu danh sách.';

  @override
  String get archivedChatsRestingHere => 'Cuộc trò chuyện đang nghỉ ở đây. Chúng sẽ im lặng cho đến khi có người nhắn, rồi trở lại đầu danh sách.';

  @override
  String get archivedNothingArchived => 'Chưa lưu trữ gì';

  @override
  String get archivedArchivedChatsAreStill => 'Cuộc trò chuyện đã lưu trữ vẫn được mã hóa đầu cuối';

  @override
  String get archivedUnarchive => 'Bỏ lưu trữ';

  @override
  String get avatarPickerThePeopleYouMessage => 'Những người mà bạn nhắn tin cũng thấy khuôn mặt này';

  @override
  String get avatarPickerBackToYourInitial => 'Dùng lại chữ cái đầu';

  @override
  String get avatarPickerThatOneIsYours => 'Bạn đang dùng cái này';

  @override
  String get avatarPickerPickAFace => 'Chọn khuôn mặt';

  @override
  String get commonSave => 'Lưu';

  @override
  String get backupPassphraseMustBeAt => 'Cụm mật khẩu phải có ít nhất 12 ký tự';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ít nhất $countString ký tự';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Cụm mật khẩu không khớp';

  @override
  String get backupBackupSavedKeepThe => 'Đã lưu bản sao lưu · hãy giữ kỹ cụm mật khẩu';

  @override
  String get backupKryfoBackup => 'Bản sao lưu Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Bản sao lưu Kryfo được mã hóa của bạn. Hãy giữ an toàn cả tệp này và cụm mật khẩu. Bạn cần cả hai để khôi phục.';

  @override
  String get backupBackUpKryfo => 'Sao lưu Kryfo';

  @override
  String get backupBackUp => 'Sao lưu';

  @override
  String get backupACopyToKeep => 'Một bản để cất giữ. Điện thoại này vẫn hoạt động như bình thường.';

  @override
  String get backupACopyToKeepDesk => 'Một bản để cất giữ. Máy tính này vẫn hoạt động như bình thường.';

  @override
  String get backupMoveToAnotherDevice => 'Chuyển sang thiết bị khác';

  @override
  String get backupTheFileTakesThis => 'Tệp này mang theo danh tính này. Khi tệp được tạo xong, điện thoại này sẽ ngừng: không có gì mới đến đây nữa, và không gì gửi từ đây đến được với ai.';

  @override
  String get backupTheFileTakesThisDesk => 'Tệp này mang theo danh tính này. Khi tệp được tạo xong, máy tính này sẽ ngừng: không có gì mới đến đây nữa, và không gì gửi từ đây đến được với ai.';

  @override
  String get backupOneEncryptedFileYour => 'Một tệp được mã hóa: danh tính, các liên hệ, mọi tin nhắn, cùng mọi ảnh, tin nhắn thoại và tệp của bạn. Hãy nhập nó trên thiết bị kia bằng cụm mật khẩu. Trước khi làm vậy, bạn vẫn có thể đổi ý và ở lại trên điện thoại này.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Một tệp được mã hóa: danh tính, các liên hệ, mọi tin nhắn, cùng mọi ảnh, tin nhắn thoại và tệp đang có trên điện thoại này của bạn. Những gì nói sau hôm nay sẽ không có trong đó, nên hãy tạo bản khác khi cần. Để khôi phục, bạn cần cả tệp lẫn cụm mật khẩu.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Một tệp được mã hóa: danh tính, các liên hệ, mọi tin nhắn, cùng mọi ảnh, tin nhắn thoại và tệp đang có trên máy tính này của bạn. Những gì nói sau hôm nay sẽ không có trong đó, nên hãy tạo bản khác khi cần. Để khôi phục, bạn cần cả tệp lẫn cụm mật khẩu.';

  @override
  String get backupPassphrase => 'Cụm mật khẩu';

  @override
  String get backupConfirmPassphrase => 'Xác nhận cụm mật khẩu';

  @override
  String backupWriting(Object progress) {
    return 'Đang ghi… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Khi tệp đã sẵn sàng, bạn sẽ chọn nơi lưu tệp.';

  @override
  String get backupSaving => 'Đang lưu…';

  @override
  String backupSavedIn(String place) {
    return 'Đã lưu bản sao lưu vào $place · hãy giữ kỹ cụm mật khẩu';
  }

  @override
  String get backupNotSaved => 'Bản sao lưu chưa được lưu. Tệp vẫn còn đây.';

  @override
  String get backupNotSavedNoSpace => 'Nơi bạn chọn để lưu không đủ dung lượng. Tệp vẫn còn đây, hãy chọn nơi khác hoặc giải phóng dung lượng.';

  @override
  String get backupShareInstead => 'Chia sẻ thay vào đó';

  @override
  String get backupSavedUnchecked => 'Đã lưu bản sao lưu, nhưng Kryfo không kiểm tra được bản sao';

  @override
  String get backupHandedOver => 'Đã chuyển bản sao lưu cho ứng dụng bạn chọn · hãy kiểm tra xem nó đã đến chưa';

  @override
  String get backupMoveReachedTitle => 'Tệp đã tới điện thoại mới của bạn chưa?';

  @override
  String get backupMoveReachedTitleDesk => 'Tệp đã tới thiết bị mới của bạn chưa?';

  @override
  String get backupMoveReachedLine => 'Hãy giữ điện thoại này cho đến khi bạn đã mở tệp ở đó.';

  @override
  String get backupMoveReachedLineDesk => 'Hãy giữ máy tính này cho đến khi bạn đã mở tệp ở đó.';

  @override
  String get backupFinishTheMove => 'Hoàn tất việc chuyển';

  @override
  String get backupNotYet => 'Chưa';

  @override
  String get backupCreating => 'Đang tạo…';

  @override
  String get backupMakeTheFileAnd => 'Tạo tệp và chuyển đi';

  @override
  String get backupCreateBackup => 'Tạo bản sao lưu';

  @override
  String get backupNotMade => 'Không tạo được bản sao lưu. Hãy thử lại.';

  @override
  String get backupNoSpace => 'Điện thoại không đủ dung lượng trống để tạo bản sao lưu. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get backupNoSpaceDesk => 'Máy tính không đủ dung lượng trống để tạo bản sao lưu. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get commonPhoneFull => 'Điện thoại đã hết dung lượng. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get commonPhoneFullDesk => 'Máy tính đã hết dung lượng. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get backupHiddenNotIn => 'Trò chuyện ẩn không có trong tệp này.';

  @override
  String get backupHiddenIncluded => 'Trò chuyện ẩn của bạn cũng có trong tệp này.';

  @override
  String get backupMoveHiddenStay => 'Trò chuyện ẩn ở lại trên điện thoại này và bị xóa cùng với nó.';

  @override
  String get backupMoveHiddenStayDesk => 'Trò chuyện ẩn ở lại trên máy tính này và bị xóa cùng với nó.';

  @override
  String get backupHiddenGone => 'Trò chuyện ẩn của bạn đã đóng khi Kryfo khóa. Hãy mở chúng bằng mã PIN trò chuyện ẩn rồi sao lưu từ đó.';

  @override
  String get blockedBlocked => 'Đã chặn';

  @override
  String get blockedNoOneIsBlocked => 'Không ai bị chặn';

  @override
  String get commonUnblock => 'Bỏ chặn';

  @override
  String get bridgesConnected => 'Đã kết nối';

  @override
  String get bridgesFromTheTorProject => 'Từ Dự án Tor';

  @override
  String get bridgesPasteFromClipboard => 'Dán từ bộ nhớ tạm';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $countString dòng',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Khi bạn xin cầu nối, Dự án Tor sẽ thấy địa chỉ IP của bạn. Điều đó là bình thường: Tor Browser và mọi ứng dụng Tor đều lấy cầu nối theo cách này, và tất cả những gì họ biết được là có ai đó đã xin cầu nối. Không có gì về các cuộc trò chuyện của bạn.';

  @override
  String get cameraNoCameraOnThis => 'Điện thoại này không có máy ảnh';

  @override
  String get cameraCameraNotAvailable => 'Không dùng được máy ảnh';

  @override
  String get cameraCameraPermissionIsOff => 'Quyền máy ảnh đang tắt';

  @override
  String get cameraOpenSettings => 'Mở cài đặt';

  @override
  String get cameraCouldNotStripThat => 'Không làm sạch được ảnh đó nên đã bỏ nó';

  @override
  String get cameraNoPhotoCameOut => 'Không chụp được ảnh';

  @override
  String get cameraCouldNotStartRecording => 'Không bắt đầu quay được';

  @override
  String get cameraTheRecordingWasLost => 'Đoạn quay đã bị mất';

  @override
  String get cameraACopyIsIn => 'Một bản đã vào thư viện ảnh';

  @override
  String get cameraCouldNotSaveA => 'Không lưu được bản sao trên điện thoại này';

  @override
  String get cameraTooLongForA => 'Quá dài cho một tin nhắn · tối đa 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Không bao giờ lưu vào thư viện ảnh';

  @override
  String get cameraNoExifNeverSaved => 'Không có EXIF, không bao giờ lưu vào thư viện ảnh';

  @override
  String get cameraRec => 'Quay';

  @override
  String get cameraSwitchCamera => 'Đổi máy ảnh';

  @override
  String get cameraStopRecording => 'Dừng quay';

  @override
  String get cameraStartRecording => 'Bắt đầu quay';

  @override
  String get cameraTakeAPhoto => 'Chụp ảnh';

  @override
  String get cameraKeepACopy => 'Giữ một bản';

  @override
  String get cameraUseThis => 'Dùng bản này';

  @override
  String get chatYouAreOfflineThis => 'Bạn đang ngoại tuyến · tin này sẽ tự gửi khi bạn kết nối lại';

  @override
  String get chatStillConnectingToTor => 'Vẫn đang kết nối với Tor · tin sẽ tự gửi đi';

  @override
  String chatS(Object seconds) {
    return '$seconds giây';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds phút';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds giờ';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds ngày';
  }

  @override
  String get chat0s => '0s';

  @override
  String chatHM(Object h, Object m) {
    return '${h}h ${m}p';
  }

  @override
  String chatMS(Object m, Object s) {
    return '${m}p ${s}s';
  }

  @override
  String chatS2(Object s) {
    return '${s}s';
  }

  @override
  String get chatNewMessages => 'Tin nhắn mới';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhận $countString tin nhắn trước đó',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Bỏ lưu';

  @override
  String get chatForward => 'Chuyển tiếp';

  @override
  String get commonShare => 'Chia sẻ';

  @override
  String get commonCopied => 'Đã sao chép';

  @override
  String get commonCopy => 'Sao chép';

  @override
  String get chatUnpin => 'Bỏ ghim';

  @override
  String get chatPin => 'Ghim';

  @override
  String get chatStopSending => 'Dừng gửi';

  @override
  String get chatUnsend => 'Thu hồi';

  @override
  String get commonEdit => 'Sửa';

  @override
  String get chatYou => 'Bạn';

  @override
  String get chatUnsendMessage => 'Thu hồi tin nhắn';

  @override
  String get chatItDisappearsWithNo => 'Sẽ bị xóa với mọi người.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cuộc trò chuyện này đã có $countString tin nhắn được ghim',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Bỏ ghim tin nhắn này?';

  @override
  String get chatPinThisMessage => 'Ghim tin nhắn này?';

  @override
  String get chatItLeavesThePinned => 'Tin nhắn sẽ rời khỏi danh sách ghim ở cả hai phía.';

  @override
  String get chatItGoesUnderThe => 'Tin nhắn sẽ nằm ở mục ghim trên đầu cuộc trò chuyện, ở cả hai phía.';

  @override
  String get chatPinIt => 'Ghim';

  @override
  String get chatNotNow => 'Để sau';

  @override
  String get chatEditMessage => 'Sửa tin nhắn';

  @override
  String get chat30Seconds => '30 giây';

  @override
  String get chat1Minute => '1 phút';

  @override
  String get chat5Minutes => '5 phút';

  @override
  String get chat1Hour => '1 giờ';

  @override
  String get chat24Hours => '24 giờ';

  @override
  String get chatGhostTimer => 'Tin nhắn tự hủy';

  @override
  String get chatHowLongAfterReading => 'Tin nhắn sẽ tự hủy sau bao lâu kể từ khi được đọc? Tin của bạn tính từ lúc bạn gửi.';

  @override
  String get chatCamera => 'Máy ảnh';

  @override
  String get chatNoExifNeverSaved => 'Không có exif, không bao giờ lưu vào thư viện ảnh';

  @override
  String get chatGallery => 'Thư viện';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'Gif từ điện thoại';

  @override
  String get chatGifFromPhoneDesk => 'Gif từ máy tính';

  @override
  String get chatFile2 => 'Tệp';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gửi các tệp này?',
      one: 'Gửi tệp này?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Gửi';

  @override
  String get chatCouldNotReadThat => 'Không đọc được tệp đó';

  @override
  String get chatFileEmpty => 'Tệp đó trống';

  @override
  String get chatCouldNotCleanThat => 'Không làm sạch được video đó';

  @override
  String get chatGifTooBig8 => 'Gif quá lớn · tối đa 8 mb';

  @override
  String get chatCouldNotCleanThatGif => 'Không làm sạch được gif đó';

  @override
  String get chatTorIsNotUp => 'Tor chưa kết nối · không có xem trước liên kết';

  @override
  String get chatCouldnTReachIt => 'Không truy cập được trang · không có xem trước liên kết';

  @override
  String get chatNoTitleCameBack => 'Trang này không có tiêu đề · không có xem trước liên kết';

  @override
  String get chatCouldnTFetchIt => 'Không tải được bản xem trước';

  @override
  String get chatNoSignalSessionRe => 'Không có phiên Signal. Hãy ghép nối lại';

  @override
  String get chatMessageUnavailable => 'Tin nhắn không khả dụng';

  @override
  String get chatYou2 => 'Bạn';

  @override
  String get chatThem => 'Họ';

  @override
  String get chatVoiceMessage => 'Tin nhắn thoại';

  @override
  String get chatQuotedPhoto => 'Ảnh';

  @override
  String get chatViewContact => 'Xem liên hệ';

  @override
  String get chatUnmuteNotifications => 'Bật lại thông báo';

  @override
  String get chatMuteNotifications => 'Tắt thông báo';

  @override
  String get chatArchiveChat => 'Lưu trữ trò chuyện';

  @override
  String get chatWallpaper => 'Hình nền';

  @override
  String get chatNoteOnThisContact => 'Ghi chú về liên hệ này';

  @override
  String get chatPinToTop => 'Ghim lên đầu';

  @override
  String get chatBlockContact => 'Chặn liên hệ';

  @override
  String get chatUnpinned => 'Đã bỏ ghim';

  @override
  String get chatPinnedToTop => 'Đã ghim lên đầu';

  @override
  String get chatJustForYouNever => 'Chỉ dành cho bạn. Không bao giờ được gửi, không bao giờ rời khỏi điện thoại này.';

  @override
  String get chatJustForYouNeverDesk => 'Chỉ dành cho bạn. Không bao giờ được gửi, không bao giờ rời khỏi máy tính này.';

  @override
  String get chatAQuietReminder => 'Một lời nhắc nhỏ…';

  @override
  String get chatNoteSaved => 'Đã lưu ghi chú';

  @override
  String get chatEveryMessageHereIs => 'Mọi tin nhắn ở đây sẽ bị xóa khỏi điện thoại này. Việc này chỉ xóa bản của bạn. Không động đến thiết bị của họ.';

  @override
  String get chatEveryMessageHereIsDesk => 'Mọi tin nhắn ở đây sẽ bị xóa khỏi máy tính này. Việc này chỉ xóa bản của bạn. Không động đến thiết bị của họ.';

  @override
  String get chatClear => 'Xóa hết';

  @override
  String get chatClearChatTitle => 'Xóa hết tin nhắn';

  @override
  String chatClearAlsoFor(String name) {
    return 'Xóa cả bên $name';
  }

  @override
  String get chatClearOnlyYou => 'Chỉ xóa bên bạn?';

  @override
  String get chatClearForBoth => 'Xóa ở cả hai bên?';

  @override
  String get chatClearNeedsLatest => 'Cần Kryfo bản mới nhất ở phía người kia';

  @override
  String get chatBlockThisContact => 'Chặn liên hệ này?';

  @override
  String get chatTheirMessagesStopArriving => 'Tin nhắn của họ sẽ không đến nữa và họ biến mất khỏi danh sách trò chuyện của bạn. Họ không bao giờ được báo. Bạn có thể bỏ chặn bất cứ lúc nào trong cài đặt.';

  @override
  String get commonBlock => 'Chặn';

  @override
  String get chatSaved => 'Đã lưu';

  @override
  String get chatRemovedFromSaved => 'Đã bỏ khỏi mục Đã lưu';

  @override
  String get chatForwardTo => 'Chuyển tiếp tới';

  @override
  String get chatNoContactsToForward => 'Không có liên hệ nào để chuyển tiếp';

  @override
  String get chatToday => 'Hôm nay';

  @override
  String get chatYesterday => 'Hôm qua';

  @override
  String get chatThisMessageCanT => 'Không thể hiển thị tin nhắn này';

  @override
  String get chatJumpToTheNewest => 'Đến tin mới nhất';

  @override
  String get chatBuildingAPrivateRoute => 'Đang dựng tuyến đường riêng tư · lần kết nối đầu tiên chậm, các lần sau sẽ nhanh. Mọi thứ bạn gửi lúc này sẽ vào hàng chờ và tự được gửi đi.';

  @override
  String get chatTheNextPhotoYou => 'Ảnh tiếp theo bạn gửi sẽ mở ở chế độ bảo vệ · Kryfo chặn chụp màn hình ảnh này';

  @override
  String get chatPhotoProtectionOff => 'Đã tắt bảo vệ ảnh';

  @override
  String get chatAcceptToReplyThey => 'Chấp nhận để trả lời. Trước khi bạn làm vậy, họ chỉ gửi được thêm một tin nữa.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer đã giới thiệu bạn. Chấp nhận để trả lời.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNames đã giới thiệu hai bạn với nhau. Hãy chào đi. Người kia cũng đã nhận được thẻ của bạn.';
  }

  @override
  String get chatIntroduceTo => 'Giới thiệu với...';

  @override
  String get chatAcceptThemFirst => 'Hãy chấp nhận họ trước';

  @override
  String get chatMessageRequest => 'Yêu cầu nhắn tin';

  @override
  String get chatSeesInRequests => 'Họ sẽ thấy trong mục yêu cầu và có thể chấp nhận.';

  @override
  String get chatWaitingForThemTo => 'Đang chờ họ chấp nhận yêu cầu của bạn';

  @override
  String get chatWaitsToSend => 'Đang chờ gửi';

  @override
  String get chatSendsWhenAccepted => 'Sẽ gửi khi họ chấp nhận';

  @override
  String get chatTheyMayNotKnow => 'Có thể họ chưa biết bạn đã chấp nhận';

  @override
  String get chatYouBlockedThisContact => 'Bạn đã chặn liên hệ này';

  @override
  String get chatSupporter => 'Người ủng hộ';

  @override
  String get chatEncryptedDirect => 'Được mã hóa · trực tiếp';

  @override
  String get chatEncryptedOverTor => 'Được mã hóa · qua Tor';

  @override
  String get chatSearchThisChat => 'Tìm trong cuộc trò chuyện';

  @override
  String get chatContactOptions => 'Tùy chọn liên hệ';

  @override
  String get commonClose => 'Đóng';

  @override
  String get chatFindInConversation => 'Tìm trong cuộc trò chuyện';

  @override
  String get chatNoMatches => 'Không có kết quả';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* trên $countString kết quả',
      one: '*$posString* trên $countString kết quả',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Kết quả trước';

  @override
  String get chatNextMatch => 'Kết quả tiếp';

  @override
  String get chatPhotoUnavailable => 'Ảnh không khả dụng';

  @override
  String get chatDelivered => 'Đã nhận';

  @override
  String get chatEdited => 'Đã sửa';

  @override
  String get chatFailedTapToRetry => 'Thất bại · chạm để thử lại';

  @override
  String get chatReplyingTo => 'Đang trả lời họ';

  @override
  String get chatReplyingToYourself => 'Đang trả lời chính bạn';

  @override
  String get chatReply => 'Trả lời';

  @override
  String get chatSayHi => 'Gửi lời chào.';

  @override
  String get chatTheirWordsComing => 'Tin nhắn của họ đang đến…';

  @override
  String get chatJustTheTwoOf => 'Chỉ hai bạn với nhau, được mã hóa đầu cuối.';

  @override
  String get chatSealLine => 'Được mã hóa đầu cuối';

  @override
  String get chatSayHiSoThey => 'Gửi lời chào để họ thấy bạn';

  @override
  String get chatTheyWonTKnow => 'Họ sẽ không biết bạn đã thêm họ cho đến khi tin nhắn đầu tiên của bạn đến nơi.';

  @override
  String get chatWave => 'Vẫy tay';

  @override
  String get chatMicPermissionNeeded => 'Cần quyền micrô';

  @override
  String get chatTheMicWouldNot => 'Micrô không khởi động được. Hãy thử lại';

  @override
  String get chatReleaseToCancel => 'Thả tay để hủy';

  @override
  String get chatVoiceHiddenSlideTo => 'Giọng đã được che · trượt để hủy';

  @override
  String get chatSlideToCancel => 'Trượt để hủy';

  @override
  String get chatGhostMode => 'Tin nhắn tự hủy';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'tự hủy sau $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Tin nhắn tự hủy';

  @override
  String get chatOpenTheCamera => 'Mở máy ảnh';

  @override
  String get chatMessage => 'Tin nhắn';

  @override
  String get commonSend => 'Gửi';

  @override
  String get chatHoldToRecord => 'Nhấn giữ để ghi tin nhắn thoại';

  @override
  String get chatSecurityCodeChanged => 'Mã bảo mật đã thay đổi';

  @override
  String get chatCompareTitle => 'So sánh số an toàn';

  @override
  String chatCompareLine(Object peerName) {
    return 'Ba từ có thể bị sao chép. Để biết cuộc trò chuyện này đúng là với $peerName, hãy so sánh số an toàn với họ, trực tiếp hoặc qua một cuộc gọi.';
  }

  @override
  String get chatCompareLater => 'Để sau';

  @override
  String get chatCompareNow => 'So sánh';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Bạn đã xác minh $peerName trước đây. Không có gì được gửi cho đến khi bạn kiểm tra số mới hoặc chấp nhận khóa mới. Tin nhắn của họ vẫn đến.';
  }

  @override
  String get chatCheckTheNumber => 'Kiểm tra số';

  @override
  String get chatAcceptNewKey => 'Chấp nhận khóa mới';

  @override
  String get chatAcceptNewKeyTitle => 'Chấp nhận khóa mới của họ?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Khi đó Kryfo sẽ gửi tới khóa mới mà không kiểm tra, và $peerName không còn được đánh dấu đã xác minh. Bạn có thể xác minh lại bất cứ lúc nào.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName có thể đã cài lại ứng dụng, hoặc cũng có thể có người đang mạo danh họ. Hãy so sánh số an toàn để chắc chắn.';
  }

  @override
  String get chatOk => 'OK';

  @override
  String get chatVerify => 'Xác minh';

  @override
  String get cleanKryfoCanTClean => 'Kryfo chưa làm sạch được loại tệp này.';

  @override
  String get cleanThisIsAMotion => 'Đây là ảnh chuyển động.';

  @override
  String get cleanThisPictureIsToo => 'Ảnh này quá lớn để làm sạch ở đây.';

  @override
  String get cleanThisFileIsDamaged => 'Tệp này bị hỏng hoặc bị cắt cụt.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo không làm sạch được tệp này.';

  @override
  String get cleanNotEnoughRoomOn => 'Điện thoại không đủ dung lượng.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Máy tính không đủ dung lượng.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo không mở được tệp đó.';

  @override
  String get cleanItCleansJpegPng => 'Kryfo làm sạch được JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 và MOV. Không có gì bị thay đổi.';

  @override
  String get cleanItHoldsAShort => 'Ảnh này chứa một đoạn video ngắn bên cạnh hình, và Kryfo chưa làm sạch được phần đó. Hãy tắt chế độ chuyển động trong máy ảnh, hoặc gửi ảnh chụp màn hình của nó.';

  @override
  String get cleanPicturesOver64Mb => 'Ảnh trên 64 MB không được làm sạch trên điện thoại. Không có gì bị thay đổi.';

  @override
  String get cleanPicturesOver64MbDesk => 'Ảnh trên 64 MB không được làm sạch trên máy tính. Không có gì bị thay đổi.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo không đọc được tệp đến cuối, nên sẽ không coi là đã sạch. Không có bản sao nào được tạo.';

  @override
  String get cleanSomethingInsideIsOf => 'Bên trong có thứ mà Kryfo không biết cách gỡ bỏ, nên không có bản sao nào được tạo.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Hãy giải phóng bớt dung lượng rồi thử lại. Không có gì bị thay đổi.';

  @override
  String get cleanTheAppThatShared => 'Ứng dụng đã chia sẻ tệp có thể đã lấy lại nó. Hãy thử chia sẻ lại.';

  @override
  String get cleanTheAppThatSharedDesk => 'Có thể tệp đã bị di chuyển, hoặc một ứng dụng khác đang mở nó. Hãy thử chọn lại.';

  @override
  String get cleanNoAppOnThis => 'Không ứng dụng nào trên điện thoại này nhận tệp.';

  @override
  String get cleanCouldNotSaveIt => 'Không lưu được. Hãy kiểm tra xem điện thoại còn dung lượng không.';

  @override
  String get cleanCouldNotSaveItDesk => 'Không lưu được. Hãy kiểm tra xem máy tính còn dung lượng không.';

  @override
  String get cleanTheOriginalIsGone => 'Bản gốc đã bị xóa. Bản sạch vẫn còn.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android không chịu xóa nó. Hãy tự xóa nó khỏi thư viện ảnh.';

  @override
  String get cleanCleanCopy => 'Bản sạch';

  @override
  String get cleanShareCleanCopy => 'Chia sẻ bản sạch';

  @override
  String get cleanSaveToGallery => 'Lưu vào thư viện';

  @override
  String get cleanSaveToGalleryDesk => 'Lưu bản sạch';

  @override
  String get commonStop => 'Dừng';

  @override
  String get cleanReadingTheFile => 'Đang đọc tệp';

  @override
  String get cleanCleaning => 'Đang làm sạch';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize trên $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Mọi thứ đều ở lại trên điện thoại này.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Mọi thứ đều ở lại trên máy tính này.';

  @override
  String get cleanAlreadyClean => 'Đã sạch sẵn.';

  @override
  String get cleanClean => 'Đã sạch.';

  @override
  String get cleanThereWasNothingTo => 'Không có gì để tìm.';

  @override
  String get cleanNothingLeftToFind => 'Không còn gì để tìm.';

  @override
  String get cleanSameVideoSameQuality => 'Vẫn video đó, vẫn chất lượng đó';

  @override
  String get cleanSamePictureSameQuality => 'Vẫn ảnh đó, vẫn chất lượng đó';

  @override
  String get cleanSamePicture => 'Vẫn ảnh đó';

  @override
  String cleanRemoved(Object label) {
    return '$label, đã gỡ bỏ';
  }

  @override
  String get cleanRemoved2 => 'ĐÃ GỠ BỎ';

  @override
  String get cleanWithTheLocationInside => 'kèm vị trí bên trong. Ai có được bản đó sẽ biết con phố của bạn.';

  @override
  String get cleanWithEverythingItKnew => 'kèm mọi thứ nó biết vẫn còn bên trong.';

  @override
  String get cleanOriginal => 'BẢN GỐC';

  @override
  String get cleanClean2 => 'BẢN SẠCH';

  @override
  String get cleanSavedToYourGallery => 'Đã lưu vào thư viện ảnh.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Đã lưu vào nơi bạn chọn.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Bản gốc cũng vẫn còn đó, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'Bản gốc vẫn ở chỗ cũ, $what Kryfo không thể xóa nó từ đây, nên hãy xóa nó trong ứng dụng gốc.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Xóa bản gốc';

  @override
  String get cleanKeepBoth => 'Giữ cả hai';

  @override
  String get commonDone => 'Xong';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID SẼ HỎI BẠN XÁC NHẬN';

  @override
  String get contactYourNameForThem => 'Biệt danh bạn đặt cho họ';

  @override
  String get contactStaysOnThisPhone => 'Ở lại trên điện thoại này. Họ không bao giờ thấy nó.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Ở lại trên máy tính này. Họ không bao giờ thấy nó.';

  @override
  String get contactClear => 'Xóa';

  @override
  String get contactMessage => 'Nhắn tin';

  @override
  String get contactKeysVerified => 'Đã xác minh khóa';

  @override
  String get contactVerifyKeys => 'Xác minh khóa';

  @override
  String get contactVouches => 'Bảo chứng';

  @override
  String get contactUnmute => 'Bật tiếng';

  @override
  String get contactMute => 'Tắt tiếng';

  @override
  String get contactUnpin => 'Bỏ ghim';

  @override
  String get contactPinToTop => 'Ghim lên đầu';

  @override
  String get contactArchive => 'Lưu trữ';

  @override
  String get contactOutOfTheList => 'Ẩn khỏi danh sách cho đến khi họ nhắn lại';

  @override
  String contactBlock(Object name) {
    return 'Chặn $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Tin nhắn của họ sẽ không đến nữa. Họ không được báo.';

  @override
  String get contactDeleteChat => 'Xóa cuộc trò chuyện';

  @override
  String get contactMessagesAndContactGone => 'Tin nhắn và liên hệ, bị xóa khỏi điện thoại này';

  @override
  String get contactMessagesAndContactGoneDesk => 'Tin nhắn và liên hệ, bị xóa khỏi máy tính này';

  @override
  String get contactDeleteThisChat => 'Xóa cuộc trò chuyện này?';

  @override
  String get contactEveryMessageAndThe => 'Mọi tin nhắn và liên hệ này sẽ bị xóa khỏi điện thoại này. Không có gì được gửi cho họ.';

  @override
  String get contactEveryMessageAndTheDesk => 'Mọi tin nhắn và liên hệ này sẽ bị xóa khỏi máy tính này. Không có gì được gửi cho họ.';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get contactDeleted => 'Đã xóa';

  @override
  String get contactToday => 'Hôm nay';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Đã xác minh';

  @override
  String get contactChatting => 'Đã trò chuyện';

  @override
  String get contactNothingSharedYet => 'Chưa chia sẻ gì';

  @override
  String contactSharedMedia(Object count) {
    return 'Tệp đã chia sẻ · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Mở khóa huy hiệu';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Thủ công · không huy hiệu';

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
        'supporter': 'Đã thấy khoản thanh toán bitcoin trước đó của bạn · đã mở khóa huy hiệu người ủng hộ',
        'patron': 'Đã thấy khoản thanh toán bitcoin trước đó của bạn · đã mở khóa huy hiệu nhà bảo trợ',
        'guardian': 'Đã thấy khoản thanh toán bitcoin trước đó của bạn · đã mở khóa huy hiệu người bảo hộ',
        'other': 'Đã thấy khoản thanh toán bitcoin trước đó của bạn · đã mở khóa huy hiệu người ủng hộ',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Ủng hộ';

  @override
  String get donateKeepKryfo => 'Giữ Kryfo *độc lập*';

  @override
  String get donateNoAdsNoInvestors => 'Không quảng cáo, không nhà đầu tư, không bán thứ gì. Kryfo sống nhờ những gì người ủng hộ đóng góp.';

  @override
  String get donateBackItAnonymouslyBadge => 'Ủng hộ ẩn danh. Huy hiệu tùy chọn.\n*Mọi tính năng riêng tư đều miễn phí.*';

  @override
  String get donateAuditTitle => 'Góp phần tài trợ một đợt kiểm định bảo mật';

  @override
  String get donateAuditLine => 'Các khoản ủng hộ tại đây dành cho một đợt kiểm định độc lập. Toàn bộ báo cáo sẽ được công khai.';

  @override
  String get donateCard => 'Thẻ';

  @override
  String get donateCardOneTime => 'Một khoản ủng hộ một lần trong trình duyệt của bạn. Bạn tự chọn số tiền.';

  @override
  String get donateCardMarios => 'Cho đến khi bên bảo trợ tài chính của chúng tôi sẵn sàng, các khoản thanh toán bằng thẻ sẽ chuyển thẳng cho Marios.';

  @override
  String get donateCardSeesName => 'Công ty thanh toán sẽ thấy tên bạn. Tiền mã hóa là lựa chọn riêng tư.';

  @override
  String get donateCardPay => 'Thanh toán bằng thẻ';

  @override
  String get donateNoBitcoinCard => 'Không có bitcoin? Thanh toán bằng thẻ';

  @override
  String get donateCardNoBadge => 'Ủng hộ bằng thẻ không mở khóa huy hiệu.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Địa chỉ $coinName · hãy đối chiếu với ví của bạn';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Đã sao chép địa chỉ · tự xóa sau 60s';

  @override
  String get donateCopyAddress => 'Sao chép địa chỉ';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin được xác minh bằng node của chính chúng tôi, nên huy hiệu của bạn tự mở khóa ngay khi khoản thanh toán đến.';

  @override
  String get donateWeCanTVerify => 'Chúng tôi không thể xác minh chuỗi này mà không hỏi một dịch vụ bên ngoài về bạn, nên chúng tôi không làm. Cứ gửi nếu bạn muốn. Việc này sẽ không mở khóa huy hiệu.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Huy hiệu bitcoin cần Riêng tư';

  @override
  String get donateSwitchToOnion => 'Chuyển sang Riêng tư';

  @override
  String get donatePayWithBitcoin => 'Trả bằng bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Huy hiệu từ \$20';

  @override
  String get donateShowTheAddress => 'Hiện địa chỉ';

  @override
  String donateReviewAmount(String amount) {
    return '$amount bằng bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Huy hiệu mang lại gì';

  @override
  String get donateGivesMark => 'Một dấu bên cạnh tên bạn. Bạn chọn ai được thấy, hoặc không ai cả.';

  @override
  String get donateGivesReceipt => 'Một biên nhận có chữ ký lưu trên điện thoại này. Nó chứng minh huy hiệu mà không cần tài khoản.';

  @override
  String get donateGivesReceiptDesk => 'Một biên nhận có chữ ký lưu trên máy tính này. Nó chứng minh huy hiệu mà không cần tài khoản.';

  @override
  String get donateGivesFree => 'Mọi tính năng riêng tư vẫn miễn phí, dù có huy hiệu hay không.';

  @override
  String get donateAddressOnTap => 'Địa chỉ chỉ được tạo khi bạn chạm vào bên dưới. Nó là của bạn trong một giờ, nên quay lại bạn vẫn nhận đúng địa chỉ đó.';

  @override
  String get donateBitcoinBusy => 'Bitcoin đang bận. Hãy thử lại sau hoặc thanh toán bằng thẻ.';

  @override
  String get donateBusyPlainAddress => 'Bạn vẫn có thể gửi bitcoin đến địa chỉ bên dưới. Địa chỉ này không mở huy hiệu.';

  @override
  String get donateSameAddressAgain => 'Đây là địa chỉ bạn đã mở lúc trước. Nếu đã gửi rồi, hãy chờ ở đây.';

  @override
  String get donateReachingThePaymentService => 'Đang kết nối tới dịch vụ thanh toán qua Tor…';

  @override
  String get donateThisCanTakeUp => 'Có thể mất một đến hai phút';

  @override
  String donateSThisCanTake(Object waited) {
    return '${waited}s · có thể mất một đến hai phút';
  }

  @override
  String get donateUseTheAddressInstead => 'Dùng địa chỉ thay thế';

  @override
  String get donateThePaymentServiceIs => 'Dịch vụ thanh toán là một địa chỉ onion, và chỉ Riêng tư mới tới được. Không có gì được gửi đi.';

  @override
  String get donateTorWasSlowTo => 'Tor kết nối tới dịch vụ thanh toán quá chậm. Bạn có thể ủng hộ qua địa chỉ bên dưới, chỉ là huy hiệu sẽ không tự mở khóa. Hãy thử lại sau để nhận huy hiệu.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'Dịch vụ thanh toán đang gặp trục trặc. Bạn vẫn có thể ủng hộ qua địa chỉ bên dưới, chỉ là huy hiệu sẽ không tự mở khóa. Hãy thử lại sau để nhận huy hiệu.';

  @override
  String get commonTryAgain => 'Thử lại';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Gửi đúng số tiền này · hết hạn sau $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Mở ví';

  @override
  String get donateThisScreenUpdatesItself => 'Màn hình này tự cập nhật ngay khi thấy khoản thanh toán của bạn.\nHãy để mở. Không có gì được lưu, không có gì nhận diện được bạn.';

  @override
  String get donateWatchingTheChainFor => 'Đang theo dõi chuỗi để tìm khoản thanh toán của bạn';

  @override
  String get donateThisInvoiceExpired => 'Hóa đơn này đã hết hạn';

  @override
  String get donateInvoicesTimeOutIf => 'Hóa đơn có thời hạn. Nếu bạn đã gửi thanh toán, hãy để màn hình này mở: chúng tôi sẽ hỏi lại dịch vụ mỗi phút trong một lúc, và cả lần tới khi bạn mở mục ủng hộ. Bạn có thể tạo hóa đơn mới bất cứ lúc nào.';

  @override
  String get donateNewInvoice => 'Hóa đơn mới';

  @override
  String get donateIPaidCheckAgain => 'Tôi đã trả, kiểm tra lại';

  @override
  String get donateNoWallet => 'Không có ứng dụng nào trên điện thoại này mở được liên kết bitcoin. Hãy sao chép địa chỉ.';

  @override
  String get donateChecking => 'Đang kiểm tra…';

  @override
  String get donateNotSeenYet => 'Chưa thấy. Khoản thanh toán có thể mất vài phút mới hiện.';

  @override
  String get donatePaymentConfirmed => 'Đã xác nhận thanh toán';

  @override
  String get donateThankYouForKeeping => 'Cảm ơn bạn đã giúp Kryfo giữ được sự độc lập.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Đã xác minh trên chuỗi. Giờ bạn là người ủng hộ. Không ai có thể lấy đi điều đó.',
        'patron': 'Đã xác minh trên chuỗi. Giờ bạn là nhà bảo trợ. Không ai có thể lấy đi điều đó.',
        'guardian': 'Đã xác minh trên chuỗi. Giờ bạn là người bảo hộ. Không ai có thể lấy đi điều đó.',
        'other': 'Đã xác minh trên chuỗi. Giờ bạn là người ủng hộ. Không ai có thể lấy đi điều đó.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Đã xác minh trên chuỗi. Cảm ơn bạn đã ủng hộ thêm lần nữa. Bạn vẫn giữ huy hiệu người ủng hộ.',
        'patron': 'Đã xác minh trên chuỗi. Cảm ơn bạn đã ủng hộ thêm lần nữa. Bạn vẫn giữ huy hiệu nhà bảo trợ.',
        'guardian': 'Đã xác minh trên chuỗi. Cảm ơn bạn đã ủng hộ thêm lần nữa. Bạn vẫn giữ huy hiệu người bảo hộ.',
        'other': 'Đã xác minh trên chuỗi. Cảm ơn bạn đã ủng hộ thêm lần nữa. Bạn vẫn giữ huy hiệu người ủng hộ.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Đeo huy hiệu của tôi';

  @override
  String get donateJustGladToHelp => 'Vui vì giúp được';

  @override
  String get gettingMessagesAlwaysOn => 'Luôn bật';

  @override
  String get gettingMessagesMostPrivate => 'Riêng tư nhất';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Tốn pin nhất.\nĐến ngay, và không gì rời khỏi Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Tốn pin nhất.\nĐến ngay ở chế độ Nhanh.';

  @override
  String get gettingMessagesCheckIns => 'Kiểm tra định kỳ';

  @override
  String get gettingMessagesLightest => 'Nhẹ nhất';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo kiểm tra mỗi 15 phút, nên tin nhắn có thể đến muộn.\nTiết kiệm pin.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Một thông báo chung, không có người gửi và không có nội dung tin nhắn';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Hiện nội dung tin nhắn trong thông báo, kể cả khi Kryfo đang khóa.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Khi điện thoại nằm yên, Android sẽ giãn các lần kiểm tra thưa hơn. Dòng phía trên cho thấy lần kiểm tra thực tế gần nhất. Khi Kryfo đang mở, ứng dụng luôn giữ kết nối.';

  @override
  String get groupChatJumpToTheNewest => 'Đến tin mới nhất';

  @override
  String get groupChatYou => 'Bạn';

  @override
  String get groupChatVoiceMessage => 'Tin nhắn thoại';

  @override
  String get groupChatQuotedPhoto => 'Ảnh';

  @override
  String get groupChatMessageUnavailable => 'Tin nhắn không khả dụng';

  @override
  String get groupChatTorIsNotUp => 'Tor chưa kết nối · không có xem trước liên kết';

  @override
  String get groupChatCouldnTReachIt => 'Không truy cập được trang · không có xem trước liên kết';

  @override
  String get groupChatNoTitleCameBack => 'Trang này không có tiêu đề · không có xem trước liên kết';

  @override
  String get groupChatCouldnTFetchIt => 'Không tải được bản xem trước';

  @override
  String get groupChatCamera => 'Máy ảnh';

  @override
  String get groupChatGallery => 'Thư viện';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'Gif từ điện thoại';

  @override
  String get groupChatGifFromPhoneDesk => 'Gif từ máy tính';

  @override
  String get groupChatCouldNotReadThat => 'Không đọc được tệp đó';

  @override
  String get groupChatGifTooBig8 => 'Gif quá lớn · tối đa 8 mb';

  @override
  String get groupChatCouldNotCleanThat => 'Không làm sạch được gif đó';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Không làm sạch được video đó';

  @override
  String get groupChatToday => 'Hôm nay';

  @override
  String get groupChatYesterday => 'Hôm qua';

  @override
  String get groupChatYou2 => 'Bạn';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cuộc trò chuyện này đã có $countString tin nhắn được ghim',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Bỏ ghim tin nhắn này?';

  @override
  String get groupChatPinThisMessage => 'Ghim tin nhắn này?';

  @override
  String get groupChatItLeavesThePinned => 'Tin nhắn sẽ rời khỏi danh sách ghim với mọi người ở đây.';

  @override
  String get groupChatItGoesUnderThe => 'Tin nhắn sẽ nằm ở mục ghim trên đầu cuộc trò chuyện, với mọi người ở đây.';

  @override
  String get groupChatUnpin => 'Bỏ ghim';

  @override
  String get groupChatPinIt => 'Ghim';

  @override
  String get groupChatNotNow => 'Để sau';

  @override
  String get groupChatSaved => 'Đã lưu';

  @override
  String get groupChatRemovedFromSaved => 'Đã bỏ khỏi mục Đã lưu';

  @override
  String get groupChatForwardTo => 'Chuyển tiếp tới';

  @override
  String get groupChatNoContactsToForward => 'Không có liên hệ nào để chuyển tiếp';

  @override
  String get groupChatEditMessage => 'Sửa tin nhắn';

  @override
  String get groupChatUnsendMessage => 'Thu hồi tin nhắn';

  @override
  String get groupChatItDisappearsWithNo => 'Sẽ bị xóa với mọi người.';

  @override
  String get groupChatUnsend => 'Thu hồi';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Phòng này và mọi thứ trong đó sẽ biến mất sau $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Tin nhắn tự hủy · tự hủy sau $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Đã tạo nhóm. Gửi lời chào.';

  @override
  String get groupChatNoMessagesYet => 'Chưa có tin nhắn nào.';

  @override
  String get groupChatEveryoneHereReads => 'Mọi người ở đây đều đọc những gì bạn viết.';

  @override
  String get groupChatNobodyHereYet => 'Chưa có ai ở đây.';

  @override
  String get groupChatShareTheRoomLink => 'Hãy chia sẻ liên kết phòng. Ai tham gia sẽ đọc được những gì được viết từ lúc đó.';

  @override
  String get groupChatNobodyToReadIt => 'Không có ai khác ở đây để đọc.';

  @override
  String get groupChatThisMessageCanT => 'Không thể hiển thị tin nhắn này';

  @override
  String groupChatS(Object s) {
    return '$s giây';
  }

  @override
  String groupChatM(Object s) {
    return '$s phút';
  }

  @override
  String groupChatH(Object s) {
    return '$s giờ';
  }

  @override
  String groupChatD(Object s) {
    return '$s ngày';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString người ở đây',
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
      other: '$countString thành viên',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Tìm trong cuộc trò chuyện';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Đang trả lời $name';
  }

  @override
  String get groupChatReplyingToYou => 'Đang trả lời bạn';

  @override
  String get groupChatOpenTheCamera => 'Mở máy ảnh';

  @override
  String get groupChatMessage => 'Tin nhắn';

  @override
  String get groupChatSupporter => 'Người ủng hộ';

  @override
  String get groupChatEdited => 'Đã sửa';

  @override
  String get groupChatTapToRetry => '! Chạm để thử lại';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Đã gửi · $haveString trên $countString người đã nhận',
      zero: 'Đã gửi · đang trên đường',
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
      other: 'Đã gửi · $countString người không nhận được',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Trả lời';

  @override
  String get groupChatPin => 'Ghim';

  @override
  String get groupChatUnsave => 'Bỏ lưu';

  @override
  String get groupChatForward => 'Chuyển tiếp';

  @override
  String get groupInfoGroup => 'Nhóm';

  @override
  String get groupInfoRenameGroup => 'Đổi tên nhóm';

  @override
  String get groupInfoRename => 'Đổi tên';

  @override
  String get groupInfoNoContactsToAdd => 'Không có liên hệ nào để thêm';

  @override
  String get groupInfoCouldNotAdd => 'Không thêm được';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Gỡ $haloId khỏi nhóm?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Họ sẽ không nhận được tin nhắn từ nhóm này nữa.';

  @override
  String get groupInfoResetLink => 'Đặt lại liên kết';

  @override
  String get groupInfoResetTheRoomLink => 'Đặt lại liên kết phòng?';

  @override
  String get groupInfoResetLinkLine => 'Liên kết cũ sẽ không dùng được nữa. Những người trong phòng vẫn ở lại và nhận liên kết mới.';

  @override
  String get groupInfoRemoveRoomLine => 'Họ có thể vào lại bằng liên kết phòng. Hãy đặt lại liên kết để giữ họ ở ngoài. Những người còn trong phòng sẽ nhận liên kết mới.';

  @override
  String get groupInfoRemoveAndResetLink => 'Gỡ và đặt lại liên kết';

  @override
  String get groupInfoCouldNotResetLink => 'Không thể đặt lại liên kết';

  @override
  String get roomLinkNewLinkTheOld => 'Liên kết mới. Liên kết cũ không còn dùng được.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Một nhóm có tối đa $countString người',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Gỡ bỏ';

  @override
  String get groupInfoClearChat => 'Xóa hết tin nhắn?';

  @override
  String get groupInfoEveryMessageHereIs => 'Mọi tin nhắn ở đây sẽ bị xóa khỏi điện thoại này. Việc này chỉ xóa bản của bạn, các thành viên khác vẫn giữ bản của họ.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Mọi tin nhắn ở đây sẽ bị xóa khỏi máy tính này. Việc này chỉ xóa bản của bạn, các thành viên khác vẫn giữ bản của họ.';

  @override
  String get groupInfoClear => 'Xóa hết';

  @override
  String get groupInfoChatCleared => 'Đã xóa hết tin nhắn';

  @override
  String get groupInfoLeaveRoom => 'Rời phòng?';

  @override
  String get groupInfoLeaveGroup => 'Rời nhóm?';

  @override
  String get groupInfoEverythingInItIs => 'Mọi thứ trong đó sẽ bị xóa sạch khỏi điện thoại này ngay bây giờ, và khóa bạn dùng ở đây sẽ mất vĩnh viễn.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Mọi thứ trong đó sẽ bị xóa sạch khỏi máy tính này ngay bây giờ, và khóa bạn dùng ở đây sẽ mất vĩnh viễn.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Bạn đã bị xóa khỏi $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Bạn sẽ không nhận tin nhắn của nhóm nữa, và mọi thứ trong đó sẽ bị xóa khỏi điện thoại này.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Bạn sẽ không nhận tin nhắn của nhóm nữa, và mọi thứ trong đó sẽ bị xóa khỏi máy tính này.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Bạn sẽ không nhận tin nhắn của nhóm nữa, và mọi thứ trong đó sẽ bị xóa khỏi điện thoại này. Bạn là quản trị viên, nên sau khi bạn rời đi sẽ không ai thay đổi được thành viên hay đổi tên nhóm.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Bạn sẽ không nhận tin nhắn của nhóm nữa, và mọi thứ trong đó sẽ bị xóa khỏi máy tính này. Bạn là quản trị viên, nên sau khi bạn rời đi sẽ không ai thay đổi được thành viên hay đổi tên nhóm.';

  @override
  String get groupInfoLeaveRoomMaker => 'Mọi thứ trong đó sẽ bị xóa sạch khỏi điện thoại này ngay bây giờ, và khóa bạn dùng ở đây sẽ mất vĩnh viễn. Bạn đã tạo phòng này, nên liên kết của nó sẽ không cho ai vào nữa.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Mọi thứ trong đó sẽ bị xóa sạch khỏi máy tính này ngay bây giờ, và khóa bạn dùng ở đây sẽ mất vĩnh viễn. Bạn đã tạo phòng này, nên liên kết của nó sẽ không cho ai vào nữa.';

  @override
  String get groupInfoLeave => 'Rời đi';

  @override
  String get groupInfoGroupInfo => 'Thông tin nhóm';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thành viên',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Quản trị viên';

  @override
  String get groupInfoMembers2 => 'Thành viên';

  @override
  String get groupInfoInvite => 'Mời';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get groupInfoYou => 'Bạn';

  @override
  String get groupInfoRemoveFromGroup => 'Gỡ khỏi nhóm';

  @override
  String get groupInfoWallpaper => 'Hình nền';

  @override
  String get groupInfoSharedMedia => 'Tệp đã chia sẻ';

  @override
  String get groupInfoLeaveRoom2 => 'Rời phòng';

  @override
  String get groupInfoLeaveGroup2 => 'Rời nhóm';

  @override
  String get groupInfoAddMembers => 'Thêm thành viên';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Thêm $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Bạn là @$h';
  }

  @override
  String get handlePublicHandle => 'Tên người dùng công khai';

  @override
  String get handleOptionalYourThreeWords => 'Không bắt buộc. Ba từ của bạn vẫn hoạt động dù thế nào.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Một dòng về bạn · không bắt buộc';

  @override
  String get handleClaiming => 'Đang đăng ký…';

  @override
  String get handleClaimThisHandle => 'Đăng ký tên này';

  @override
  String get handleAnyoneWithThisLink => 'Bất kỳ ai có liên kết này đều có thể bắt đầu trò chuyện riêng với bạn. Liên kết chỉ chứa lời mời của bạn, không có gì khác.';

  @override
  String get handleLinkCopied => 'Đã sao chép liên kết';

  @override
  String get handleDeleteThisHandle => 'Gỡ @name của tôi';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Gỡ @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo ngừng gửi nó. Danh bạ của bạn sẽ thấy tên họ đặt cho bạn, hoặc ba từ của bạn, khi điện thoại của họ kiểm tra.';

  @override
  String get handleDeleteYes => 'Gỡ @name của tôi';

  @override
  String get handleDeleting => 'Đang gỡ…';

  @override
  String get handleChecking => 'Đang kiểm tra…';

  @override
  String get handleAvailable => 'Còn trống';

  @override
  String get handleAlreadyTaken => 'Đã có người dùng';

  @override
  String get handleNameRule => 'Từ 5 đến 20 ký tự: a-z, 0-9 hoặc _';

  @override
  String get handleWhatAHandleDoes => 'Tên người dùng để làm gì';

  @override
  String get handleAnyoneWhoKnowsIt => 'Bất kỳ ai biết tên này đều có thể xin nhắn tin cho bạn. Trang này chỉ chứa lời mời của bạn và dòng bạn đã viết, không có gì khác, và không lưu lại ai đã đọc nó. Bạn có thể xóa nó bất cứ lúc nào.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle không thuộc về bạn trên điện thoại này';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle không thuộc về bạn trên máy tính này';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Nơi đăng ký đang giữ tên này dưới một khóa khác, nhiều khả năng là danh tính mà điện thoại này có trước khi khôi phục. Những người thêm @$handle sẽ không liên lạc được với bạn. Không thể nhả hoặc cập nhật tên này từ đây. Hãy chọn tên khác.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Nơi đăng ký đang giữ tên này dưới một khóa khác, nhiều khả năng là danh tính mà máy tính này có trước khi khôi phục. Những người thêm @$handle sẽ không liên lạc được với bạn. Không thể nhả hoặc cập nhật tên này từ đây. Hãy chọn tên khác.';
  }

  @override
  String get handleForgetItOnThis => 'Quên nó trên điện thoại này';

  @override
  String get handleForgetItOnThisDesk => 'Quên nó trên máy tính này';

  @override
  String get homeAddAContact => 'Thêm liên hệ';

  @override
  String get commonSettings => 'Cài đặt';

  @override
  String get homeYourKryfo => 'Kryfo của bạn';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'một giờ';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giờ',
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
      other: '$countString phút',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo đang ngoại tuyến';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor đã không kết nối được trong $howLong. Không gì có thể đến hoặc đi cho đến khi Tor kết nối lại.';
  }

  @override
  String get homeReconnecting => 'Đang kết nối lại';

  @override
  String get homeReconnect => 'Kết nối lại';

  @override
  String get homeWhatIsWrong => 'Có vấn đề gì';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo sẽ kiểm tra mỗi 15 phút';

  @override
  String get homeYourPhoneKeepsStopping => 'Điện thoại của bạn cứ dừng Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Hôm nay nó đã đóng Kryfo ba lần, nên tin nhắn đến muộn hoặc phải chờ. Kiểm tra định kỳ không bị ảnh hưởng: Kryfo thức dậy mỗi 15 phút thay vì luôn giữ kết nối.';

  @override
  String get homeSwitchToCheckIns => 'Chuyển sang kiểm tra định kỳ';

  @override
  String get homeNotNow => 'Để sau';

  @override
  String get homeNotificationsAreOff => 'Thông báo đang tắt';

  @override
  String get homeAndroidIsBlockingThem => 'Android đang chặn thông báo, nên không có gì đến được với bạn khi Kryfo đang đóng. Tin nhắn vẫn đến khi bạn mở ứng dụng.';

  @override
  String get homeCouldnTOpenIt => 'Không mở được. Hãy tìm Kryfo trong cài đặt điện thoại';

  @override
  String get homeTurnThemOn => 'Bật thông báo';

  @override
  String get homeLeaveThemOff => 'Cứ để tắt';

  @override
  String get homeKeepWaiting => 'Tiếp tục chờ';

  @override
  String get homeFirstRunBridgeHint => 'Vẫn đang kết nối? Hãy kết nối một lần qua VPN, hoặc dán cầu nối.';

  @override
  String get homeOffline => 'Ngoại tuyến';

  @override
  String get homeWaiting => 'Đang chờ';

  @override
  String get homeNothingWaitingToSend => 'Không có gì chờ gửi';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString đang chờ · sẽ gửi khi bạn trực tuyến lại',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Các cuộc trò chuyện của bạn sẽ hiện ở đây';

  @override
  String get homeScanTheirCodeSend => 'Quét mã của họ, gửi cho họ một liên kết, hoặc nhập @tên người dùng họ đưa cho bạn.';

  @override
  String get homeScanTheirCodeSendDesk => 'Gửi cho họ một liên kết, hoặc nhập @tên người dùng họ đưa cho bạn.';

  @override
  String get homeAddSomeone => 'Thêm người';

  @override
  String get homeArchived => 'Đã lưu trữ';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cuộc trò chuyện',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Nhóm';

  @override
  String get homeRoom => 'Phòng';

  @override
  String get homeNew => 'Mới';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · phòng đã hết hạn';
  }

  @override
  String get homeMentionedYou => 'Đã nhắc đến bạn';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thành viên',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Người ủng hộ';

  @override
  String get homeUnmute => 'Bật tiếng';

  @override
  String get homeMute => 'Tắt tiếng';

  @override
  String get homeArchive => 'Lưu trữ';

  @override
  String get homeDeleteChat => 'Xóa cuộc trò chuyện';

  @override
  String get homeMessagesAndContactGone => 'Tin nhắn và liên hệ, bị xóa khỏi điện thoại này';

  @override
  String get homeMessagesAndContactGoneDesk => 'Tin nhắn và liên hệ, bị xóa khỏi máy tính này';

  @override
  String get homeDeleteThisChat => 'Xóa cuộc trò chuyện này?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Mọi tin nhắn với $c sẽ bị xóa, và họ không còn là liên hệ nữa. Việc này chỉ xóa trên điện thoại này. Bản của họ vẫn ở chỗ họ. Nếu họ nhắn lại, tin nhắn sẽ vào mục yêu cầu.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Mọi tin nhắn với $c sẽ bị xóa, và họ không còn là liên hệ nữa. Việc này chỉ xóa trên máy tính này. Bản của họ vẫn ở chỗ họ. Nếu họ nhắn lại, tin nhắn sẽ vào mục yêu cầu.';
  }

  @override
  String get homeQueued => 'Đang chờ gửi';

  @override
  String get homeBlocked => 'Đã chặn';

  @override
  String get homeRoomInvite => 'Lời mời vào phòng';

  @override
  String get homeNow => 'Vừa xong';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes phút';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours giờ';
  }

  @override
  String get homeYesterday => 'Hôm qua';

  @override
  String homeD(Object inDays) {
    return '$inDays ngày';
  }

  @override
  String get homeNoteToSelf => 'Ghi chú riêng';

  @override
  String get homeOnlyOnThisPhone => 'Chỉ trên điện thoại này';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Chỉ trên máy tính này';

  @override
  String get homeSaved => 'Đã lưu';

  @override
  String get homeKeptFromEveryChat => 'Giữ lại từ mọi cuộc trò chuyện';

  @override
  String get homeRequests => 'Yêu cầu';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString người muốn liên lạc với bạn',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b đã nhận, nhưng không liên lạc được với $c';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c đã nhận, nhưng không liên lạc được với $b';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b và $c giờ đã có thẻ của nhau';
  }

  @override
  String get introduceCouldNotReachEither => 'Không liên lạc được với ai trong hai người. Hãy thử lại sau';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Giới thiệu $peerName với...';
  }

  @override
  String get introduceBothOfThemGet => 'Cả hai sẽ nhận được thẻ của người kia. Không ai thấy biệt danh bạn đặt cho người kia.';

  @override
  String get introduceNoOneElseTo => 'Chưa có ai khác để giới thiệu. Hãy thêm một liên hệ khác trước.';

  @override
  String get introduceANoteLikeMy => 'Ghi chú, như “em họ tôi” (không bắt buộc)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Còn $leftString trên $maxString lượt giới thiệu trong tuần này',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Hết lượt giới thiệu. Lượt tiếp theo sẽ có $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Giới thiệu';

  @override
  String get keyVerificationSafetyNumber => 'Số an toàn';

  @override
  String get keyVerificationNewNumber => 'Mã bảo mật đã thay đổi trong lúc trang này đang mở. Đây là số mới, hãy so sánh lại.';

  @override
  String get keyVerificationKeyMoved => 'Mã bảo mật vừa thay đổi. Hãy so sánh số mới.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Chưa có khóa của $peerName. Số sẽ hiện ở đây khi họ nhắn cho bạn.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Với $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'So sánh cả 12 nhóm số với $peerName, trực tiếp hoặc qua một cuộc gọi bạn tin tưởng. Nếu nhóm nào cũng khớp, không ai đứng giữa và tin nhắn chỉ dành cho hai người.';
  }

  @override
  String get keyVerificationOtherChannel => 'So sánh bằng văn bản cũng được: hãy gửi qua một kênh ngoài Kryfo, chẳng hạn email hoặc ứng dụng nhắn tin khác.';

  @override
  String get keyVerificationVerified => 'Đã xác minh';

  @override
  String get keyVerificationMarkAsVerified => 'Đánh dấu đã xác minh';

  @override
  String get lockFileThatPasswordDoesNot => 'Mật khẩu đó không mở được tệp.';

  @override
  String get lockFileThisFileIsDamaged => 'Tệp này bị hỏng.';

  @override
  String get lockFileThisFileWasLocked => 'Tệp này được khóa bằng khóa mã hóa, không phải bằng mật khẩu.';

  @override
  String get lockFileThisIsNotA => 'Đây không phải tệp đã khóa.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Hiện không đủ bộ nhớ trống.';

  @override
  String get lockFileStopped => 'Đã dừng.';

  @override
  String get lockFileItNeedsAPassword => 'Cần có mật khẩu.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo không đọc hoặc ghi được tệp.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Hãy kiểm tra chữ hoa và dấu cách. Không ai có thể đặt lại mật khẩu.';

  @override
  String get lockFileItMayHaveBeen => 'Có thể tệp đã bị cắt cụt trên đường gửi. Hãy nhờ gửi lại. Không có gì được lưu.';

  @override
  String get lockFileItOpensWithThe => 'Tệp này mở bằng tệp khóa của người nhận, trong công cụ age trên máy tính. Kryfo mở loại dùng mật khẩu.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo mở các tệp được khóa bằng age. Những tệp đó thường có đuôi .age.';

  @override
  String get lockFileCloseAFewApps => 'Hãy đóng bớt vài ứng dụng rồi thử lại. Việc kiểm tra mật khẩu cần vài trăm megabyte trong chốc lát.';

  @override
  String get lockFileNothingWasSaved => 'Không có gì được lưu.';

  @override
  String get lockFileTypeOneOrLet => 'Hãy tự nhập, hoặc để Kryfo gợi ý bốn từ.';

  @override
  String get lockFileTheAppThatHolds => 'Ứng dụng chứa tệp có thể đã lấy lại nó. Hãy chọn lại.';

  @override
  String get lockFileHidePassword => 'Ẩn mật khẩu';

  @override
  String get lockFileShowPassword => 'Hiện mật khẩu';

  @override
  String get lockFileChangeFile => 'Đổi tệp';

  @override
  String get lockFileChange => 'Đổi';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize trên $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Mọi thứ đều ở lại trên điện thoại này.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Mọi thứ đều ở lại trên máy tính này.';

  @override
  String get lockFileCouldNotMakeOne => 'Không tạo được. Hãy tự nhập.';

  @override
  String get lockFileWriteItDownBefore => 'Hãy ghi lại trước khi khóa tệp';

  @override
  String get lockFileNoAppOnThis => 'Không ứng dụng nào trên điện thoại này nhận tệp.';

  @override
  String get linkNoAppOpens => 'Không có ứng dụng nào trên điện thoại này mở được liên kết này.';

  @override
  String get linkNoAppOpensDesk => 'Không có ứng dụng nào trên máy tính này mở được liên kết này.';

  @override
  String get placeStubLocation => 'Vị trí';

  @override
  String get lockFileSaved => 'Đã lưu';

  @override
  String get lockFileCouldNotSaveIt => 'Không lưu được vào đó. Hãy thử thư mục khác.';

  @override
  String get lockFileLocked => 'Đã khóa';

  @override
  String get lockFileLockAFile => 'Khóa tệp';

  @override
  String get lockFileMixingThePassword => 'Đang trộn mật khẩu';

  @override
  String get lockFileLocking => 'Đang khóa';

  @override
  String get lockFileSaveToFiles => 'Lưu vào Tệp';

  @override
  String get lockFileSaveToFilesDesk => 'Lưu tệp';

  @override
  String get lockFileLockFile => 'Khóa tệp';

  @override
  String get lockFileOnePassword => 'Một mật khẩu.';

  @override
  String get lockFileNothingElseOpensIt => 'Không gì khác mở được nó.';

  @override
  String get lockFileFile => 'Tệp';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · từ Tệp';
  }

  @override
  String get lockFileFromFiles2 => 'Từ Tệp';

  @override
  String get lockFilePassword => 'Mật khẩu';

  @override
  String get lockFileSuggestFourWords => 'Gợi ý bốn từ';

  @override
  String get lockFileTypeItAgain => 'Nhập lại';

  @override
  String get lockFileTheTwoDoNot => 'Hai mật khẩu chưa khớp.';

  @override
  String get lockFileHideTheFileName => 'Ẩn tên tệp';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Tệp sẽ có tên “$name”. Hãy cho họ biết đó là loại tệp gì.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Chỉ riêng cái tên cũng có thể tiết lộ bên trong có gì.';

  @override
  String get lockFileAnyoneWithThePassword => 'Bất kỳ ai có mật khẩu đều mở được tệp, trong Kryfo hoặc trên bất kỳ máy tính nào có công cụ miễn phí age. Quên mật khẩu là mất tệp vĩnh viễn. Không ai có thể đặt lại nó.';

  @override
  String get lockFileLocked2 => 'Đã khóa.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Chỉ mật khẩu mới mở được nó.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · an toàn để gửi email hoặc chép vào USB';
  }

  @override
  String get lockFileNoKryfoOnThe => 'Bên kia không có Kryfo? Trên máy tính:';

  @override
  String get lockFileItAsksForThe => 'Công cụ sẽ hỏi mật khẩu. age miễn phí tại age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Quá nhiều lần thử · ${lockState}s';
  }

  @override
  String get lockNotIt => 'Không đúng';

  @override
  String get lockYourPin => 'Mã PIN của bạn';

  @override
  String get lockUseFingerprint => 'Dùng vân tay';

  @override
  String get lockSetupUnlockWithFingerprint => 'Mở khóa bằng vân tay?';

  @override
  String get lockSetupThePinStillWorks => 'Mã PIN vẫn dùng được bất cứ khi nào bạn muốn. Cách này chỉ nhanh hơn thôi.';

  @override
  String get lockSetupUseFingerprint => 'Dùng vân tay';

  @override
  String get lockSetupTurningOn => 'Đang bật…';

  @override
  String get lockSetupPinOnly => 'Chỉ mã PIN';

  @override
  String get lockSetupOnceMore => 'Thêm lần nữa';

  @override
  String get lockSetupSetAPin => 'Đặt mã PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Hai lần nhập khác nhau. Làm lại từ đầu nhé.';

  @override
  String get lockSetupTheSameFourDigits => 'Nhập lại đúng các chữ số đó';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Bốn chữ số trở lên, bất cứ số nào bạn sẽ nhớ được';

  @override
  String get modesFast => 'Nhanh';

  @override
  String get modesNotChanged => 'Chế độ chưa đổi. Hãy thử lại.';

  @override
  String get modesSwitching => 'Đang chuyển…';

  @override
  String get modesSpeed => 'Tốc độ';

  @override
  String get modesPrivacy => '& riêng tư';

  @override
  String get movedWipeThisPhone => 'Xóa sạch Kryfo khỏi điện thoại này?';

  @override
  String get movedWipeThisPhoneDesk => 'Xóa sạch Kryfo khỏi máy tính này?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Mọi thứ Kryfo lưu ở đây sẽ bị xóa: tin nhắn, liên hệ, khóa. Thiết bị kia vẫn giữ tất cả. Không thể hoàn tác việc này.';

  @override
  String get movedWipeIt => 'Xóa sạch';

  @override
  String get movedNotMovingAfterAll => 'Rốt cuộc không chuyển nữa?';

  @override
  String get movedOnlyDoThisIf => 'Chỉ làm việc này nếu bản sao lưu chưa từng được nhập ở đâu. Nếu đã nhập, hai thiết bị sẽ cùng giữ một danh tính, và tin nhắn sẽ bắt đầu thất lạc trên cả hai.';

  @override
  String get movedIMStayingHere => 'Tôi sẽ ở lại đây';

  @override
  String get movedStayingHere => 'Ở lại đây';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo sẽ đóng ngay bây giờ. Chạm vào biểu tượng để mở lại với tư cách $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo sẽ đóng ngay bây giờ. Hãy khởi động lại để mở với tư cách $myId.';
  }

  @override
  String get movedReopenKryfo => 'Mở lại Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'Kryfo này đã chuyển đi';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId giờ đã ở trên thiết bị khác. Điện thoại này vẫn hiện được những gì đã có ở đây, nhưng sẽ không có gì mới đến nữa, và mọi thứ bạn gửi từ đây sẽ không đến được với ai.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId giờ đã ở trên thiết bị khác. Máy tính này vẫn hiện được những gì đã có ở đây, nhưng sẽ không có gì mới đến nữa, và mọi thứ bạn gửi từ đây sẽ không đến được với ai.';
  }

  @override
  String get movedKeepItToRead => 'Giữ để đọc';

  @override
  String get movedWipeThisPhone2 => 'Xóa sạch Kryfo khỏi điện thoại này';

  @override
  String get movedWipeThisPhone2Desk => 'Xóa sạch Kryfo khỏi máy tính này';

  @override
  String get movedIMNotMoving => 'Rốt cuộc tôi không chuyển nữa';

  @override
  String get myKryfoAHandleIs3 => 'Tên người dùng gồm 3 đến 20 chữ cái, chữ số hoặc _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Đã sao chép lời mời · tự xóa sau 60s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Thêm tôi trên Kryfo';

  @override
  String get myKryfoAddSomeone => 'Thêm người';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo không quét danh bạ của bạn, đó chính là mục đích.';

  @override
  String get myKryfoIfThisLinkEnds => 'Nếu liên kết này lọt tới nơi bạn không định, hãy đặt lại nó trong cài đặt. Khi đó, mọi người đã có liên kết sẽ cần liên kết mới.';

  @override
  String get myKryfoWayQr => 'Hiện mã QR';

  @override
  String get myKryfoWayQrLine => 'Tốt nhất khi hai người ở cạnh nhau';

  @override
  String get myKryfoWayCode => 'Đọc to một mã';

  @override
  String get myKryfoWayCodeLine => 'Tám chữ số, mười phút';

  @override
  String get myKryfoWayLink => 'Gửi một liên kết';

  @override
  String get myKryfoWayLinkLine => 'Qua bất kỳ ứng dụng nhắn tin nào';

  @override
  String get myKryfoWayIntro => 'Nhờ giới thiệu';

  @override
  String get myKryfoWayIntroLine => 'Một người bạn cả hai cùng quen';

  @override
  String get myKryfoWayName => 'Nhập @tên của họ';

  @override
  String get myKryfoWayNameLine => 'Dùng được nếu họ đã đăng ký một tên';

  @override
  String get myKryfoMakeACode => 'Tạo mã';

  @override
  String get myKryfoAlreadyShareAFriend => 'Đã có bạn chung trên Kryfo? Người đó có thể giới thiệu hai bạn từ cuộc trò chuyện của họ, và bạn không cần gửi yêu cầu.';

  @override
  String get myKryfoHandleCopied => 'Đã sao chép tên người dùng';

  @override
  String get myKryfoPointYourPhonesAt => 'Hướng hai điện thoại vào nhau. Không có gì đi qua máy chủ.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'Người kia quét mã này bằng điện thoại của họ. Không có gì đi qua máy chủ.';

  @override
  String get myKryfoScanTheirsInstead => 'Hoặc quét mã của họ';

  @override
  String get myKryfoTheyReadYouA => 'Họ đọc mã cho bạn';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Liên kết của bạn sẽ hiện khi đã kết nối';

  @override
  String get myKryfoTheLinkCarriesYour => 'Liên kết chứa ba từ của bạn, địa chỉ của bạn và các khóa để bắt đầu trò chuyện. Nó dùng được cho đến khi bạn đặt lại trong cài đặt.';

  @override
  String get myKryfoSendTheLink => 'Gửi liên kết';

  @override
  String get myKryfoAsACard => 'Dạng thẻ';

  @override
  String get myKryfoAnImageWithThe => 'Ảnh có mã QR';

  @override
  String get myKryfoAsAFile => 'Dạng tệp';

  @override
  String get myKryfoContactFile => 'Tệp liên hệ';

  @override
  String get myKryfoTheLookupAsksFor => 'Việc tra cứu chỉ gửi đúng tên đó và không gì về bạn. Tin nhắn đầu tiên của bạn vẫn đến họ dưới dạng yêu cầu.';

  @override
  String get myKryfoLooking => 'Đang tìm…';

  @override
  String get myKryfoFindThem => 'Tìm họ';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Địa chỉ của bạn sẽ hiện khi đã kết nối';

  @override
  String get myKryfoAPublicHandle => 'Tên người dùng công khai';

  @override
  String get myKryfoPutItInA => 'Đặt nó vào phần giới thiệu. Ai biết tên này đều có thể tìm thấy bạn.';

  @override
  String get myKryfoANamePeopleCan => 'Một cái tên để mọi người tìm bạn. Tắt cho đến khi bạn đăng ký.';

  @override
  String get newGroupCouldNotCreate => 'Không tạo được';

  @override
  String get newGroupNewGroup => 'Nhóm mới';

  @override
  String get newGroupCreating => 'Đang tạo…';

  @override
  String get newGroupCreate => 'Tạo';

  @override
  String get newGroupGroupName => 'Tên nhóm';

  @override
  String get newGroupMembers => 'Thành viên';

  @override
  String get newGroupPickAtLeastOne => 'Chọn ít nhất một người';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $countString',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Hãy thêm ít nhất một liên hệ trước khi tạo nhóm.';

  @override
  String get newGroupNeedsContacts => 'Nhóm được tạo với các liên hệ của bạn';

  @override
  String get newGroupAddSomeoneFirst => 'Hãy thêm ai đó trước. Phòng không cần liên hệ: ai có liên kết đều có thể vào.';

  @override
  String get notesDeleteThisNote => 'Xóa ghi chú này?';

  @override
  String get notesHoldHint => 'Nhấn giữ một ghi chú để sao chép hoặc xóa.';

  @override
  String get notesMenu => 'Menu ghi chú';

  @override
  String get notesDeleteAll => 'Xóa tất cả ghi chú';

  @override
  String get notesDeleteAllTitle => 'Xóa tất cả ghi chú?';

  @override
  String get notesDeleteAllLine => 'Mọi ghi chú trên điện thoại này sẽ mất vĩnh viễn.';

  @override
  String get notesDeleteAllLineDesk => 'Mọi ghi chú trên máy tính này sẽ mất vĩnh viễn.';

  @override
  String get notesDeleteAllYes => 'Xóa tất cả';

  @override
  String get notesThisWeek => 'Tuần này';

  @override
  String get notesShowMore => 'Xem thêm';

  @override
  String get notesShowLess => 'Thu gọn';

  @override
  String get notesGoneFromThisPhone => 'Ghi chú sẽ bị xóa vĩnh viễn khỏi điện thoại này.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Ghi chú sẽ bị xóa vĩnh viễn khỏi máy tính này.';

  @override
  String get notesNoteToSelf => 'Ghi chú riêng';

  @override
  String get notesOnlyOnThisPhone => 'Chỉ trên điện thoại này';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Chỉ trên máy tính này';

  @override
  String get notesAQuietPlace => 'Một góc yên tĩnh';

  @override
  String get notesJotAnythingDownIt => 'Ghi lại bất cứ điều gì. Nó ở lại trên điện thoại này và không bao giờ rời đi.';

  @override
  String get notesJotAnythingDownItDesk => 'Ghi lại bất cứ điều gì. Nó ở lại trên máy tính này và không bao giờ rời đi.';

  @override
  String get notesJotSomethingDown => 'Ghi lại điều gì đó…';

  @override
  String get notesExportNotes => 'Xuất ghi chú';

  @override
  String get notesExport => 'Xuất';

  @override
  String get notesExportWorking => 'Đang xuất…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ghi chú, cũ nhất trước.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Ảnh và tin nhắn thoại được gói cùng trong một tệp zip.';

  @override
  String get notesExportText => 'Văn bản thuần';

  @override
  String get notesExportTextLine => 'Tệp .txt mở được ở mọi nơi';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Tệp .md có tiêu đề, cho các ứng dụng ghi chú';

  @override
  String get notesExportLock => 'Khóa bằng cụm mật khẩu';

  @override
  String get notesExportLockLine => 'Mở bằng “Mở tệp đã khóa” trong Công cụ, hoặc bằng age trên máy tính';

  @override
  String get notesExportPlainTitle => 'Xuất mà không có cụm mật khẩu?';

  @override
  String get notesExportPlainLine => 'Ai có được tệp này cũng đọc được.';

  @override
  String get notesExportPlainYes => 'Xuất không khóa';

  @override
  String get notesExportKeepLock => 'Giữ cụm mật khẩu';

  @override
  String get notesExportNotSaved => 'Ghi chú chưa được lưu. Tệp vẫn còn đây.';

  @override
  String get notesExportGone => 'Tệp đã bị xóa khi Kryfo khóa. Hãy xuất lại để tạo tệp mới.';

  @override
  String get notesExportHoldsInstaller => 'Bản xuất này có tệp cài đặt ứng dụng nên không thể chia sẻ. Hãy lưu nó vào điện thoại của bạn.';

  @override
  String get notesExportHoldsInstallerDesk => 'Bản xuất này có tệp cài đặt ứng dụng nên không thể chia sẻ. Hãy lưu nó vào máy tính này.';

  @override
  String get notesExportSaved => 'Đã lưu ghi chú';

  @override
  String notesExportSavedIn(String place) {
    return 'Đã lưu ghi chú vào $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Đã lưu ghi chú, nhưng Kryfo không kiểm tra được bản sao';

  @override
  String get notesExportFailed => 'Không xuất được ghi chú. Chưa có gì được lưu.';

  @override
  String get notesExportTooLarge => 'Quá lớn để xuất. Ảnh và tin nhắn thoại cộng lại từ 4 GB trở lên.';

  @override
  String get notesExportSubject => 'Ghi chú Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Riêng tư mặc định';

  @override
  String get onboardingPrivateMessaging => 'Nhắn tin riêng tư,\n*không có cạm bẫy*.';

  @override
  String get onboardingYourNameIsThree => '*Tên bạn là ba từ.*\nKhông số điện thoại, không email, không danh bạ.';

  @override
  String get onboardingNobodyGetsInUnless => '*Không ai vào được trừ khi bạn cho phép.*\nKhông có @tên công khai, không ai tìm được bạn.\nNgười lạ chỉ có thể gõ cửa.';

  @override
  String get onboardingTheFirstConnectionTakes => '*Lần kết nối đầu tiên mất một phút.*\nKryfo dựng một tuyến riêng tư trước. Sau đó sẽ nhanh.';

  @override
  String get onboardingBegin => 'Bắt đầu';

  @override
  String get onboardingHaveABackupRestore => 'Có bản sao lưu? Khôi phục →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo là mã nguồn mở';

  @override
  String get onboardingYourKryfoId => 'Tên của bạn';

  @override
  String get onboardingGeneratedFromAKey => 'Được tạo từ một khóa chỉ nằm trên điện thoại này.\n*Không ai khác có những từ này.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Được tạo từ một khóa chỉ nằm trên máy tính này.\n*Không ai khác có những từ này.*';

  @override
  String get onboardingTryAnother => 'Thử cái khác';

  @override
  String get onboardingUseThisName => 'Dùng tên này →';

  @override
  String get onboardingThreeWords => 'Ba từ. *Của riêng bạn.*';

  @override
  String get onboardingContinue => 'Tiếp tục →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo dựng một tuyến đường riêng tư trước khi gửi bất cứ thứ gì. Khi bạn ngoại tuyến, tin nhắn sẽ chờ và đến khi bạn trực tuyến lại.';

  @override
  String get onboardingYourIdentityLivesOn => 'Danh tính của bạn nằm trên điện thoại này.\nHãy sao lưu trong Cài đặt khi bạn sẵn sàng.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Danh tính của bạn nằm trên máy tính này.\nHãy sao lưu trong Cài đặt khi bạn sẵn sàng.';

  @override
  String get onboardingSilentAndAtThe => 'Im lặng, nằm cuối bảng thông báo';

  @override
  String get onboardingItNeverBuzzesTurn => 'Nó không bao giờ rung.\nTắt nó đi thì tin nhắn sẽ chờ đến khi bạn mở Kryfo.';

  @override
  String get onboardingGotIt => 'Đã hiểu →';

  @override
  String get onboardingEveryWayToAdd => 'Mọi cách để thêm người';

  @override
  String get onboardingShowYourCodeSend => 'Hiện mã của bạn, chia sẻ liên kết, hoặc nhập @tên của họ.';

  @override
  String get onboardingScanTheirs => 'Quét mã của họ';

  @override
  String get onboardingPointTheCameraAt => 'Hướng máy ảnh vào mã của họ';

  @override
  String get onboardingNotNowAddPeople => 'Để sau · thêm người sau';

  @override
  String get openLockedOpened => 'Đã mở';

  @override
  String get openLockedOpenALockedFile => 'Mở tệp đã khóa';

  @override
  String get openLockedCheckingThePassword => 'Đang kiểm tra mật khẩu';

  @override
  String get openLockedOpening => 'Đang mở';

  @override
  String get openLockedFile => 'Tệp';

  @override
  String get openLockedOpenFile => 'Mở tệp';

  @override
  String get openLockedTypeThePassword => 'Nhập mật khẩu.';

  @override
  String get openLockedItOpensOnThis => 'Tệp được mở trên điện thoại này.';

  @override
  String get openLockedItOpensOnThisDesk => 'Tệp được mở trên máy tính này.';

  @override
  String get openLockedLockedFile => 'Tệp đã khóa';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · từ Tệp';
  }

  @override
  String get openLockedFromFiles2 => 'Từ Tệp';

  @override
  String get openLockedPassword => 'Mật khẩu';

  @override
  String get openLockedThePasswordIsChecked => 'Mật khẩu được kiểm tra trước. Chỉ sau đó Kryfo mới hỏi nơi lưu tệp đã mở, và tệp được lưu thẳng vào đó.';

  @override
  String get openLockedOpened2 => 'Đã mở.';

  @override
  String get openLockedSavedWhereYouChose => 'Đã lưu vào nơi bạn chọn.';

  @override
  String get pairCodePairingCode => 'Mã ghép nối';

  @override
  String get pairCodeShowACode => 'Hiện mã';

  @override
  String get pairCodeEnterOne => 'Nhập mã';

  @override
  String get pairCodeLooking => 'Đang tìm…';

  @override
  String get pairCodeNothingThereYetTrying => 'Chưa có gì · đang thử lại';

  @override
  String get pairCodeNothingAtThatCode => 'Không có gì ở mã đó. Có thể mã đã tự hủy, hoặc họ chưa chia sẻ.';

  @override
  String get pairCodeUnreached => 'Không liên lạc được với các relay. Hãy thử lại sau giây lát.';

  @override
  String get pairCodeFailed => 'Không thành công. Hãy thử lại.';

  @override
  String get pairCodeAddThem => 'Thêm họ';

  @override
  String get pairCodeKeyNumber => 'Số khóa';

  @override
  String get pairCodeNotAdded => 'Chưa thêm. Hãy xin họ mã mới.';

  @override
  String get pairCodeEightDigits => 'Tám chữ số';

  @override
  String get pairCodeTypeTheEightDigits => 'Nhập tám chữ số họ đọc cho bạn.';

  @override
  String get pairCodeOldCode => 'Mã đó đến từ một bản Kryfo cũ hơn. Cả hai điện thoại cần Kryfo 0.6 trở lên.';

  @override
  String get pairCodeOldCodeDesk => 'Mã đó đến từ một bản Kryfo cũ hơn. Cả hai thiết bị cần Kryfo 0.6 trở lên.';

  @override
  String get pairCodeBothNeed06 => 'Cả hai điện thoại cần Kryfo 0.6 trở lên.';

  @override
  String get pairCodeBothNeed06Desk => 'Cả hai thiết bị cần Kryfo 0.6 trở lên.';

  @override
  String get pairCodeWaitingForThem => 'Đang chờ họ…';

  @override
  String get pairCodeStillWaiting => 'Vẫn đang chờ. Nếu màn hình của họ báo đã nhập sai mã, hãy cùng nhau kiểm tra lại các chữ số.';

  @override
  String get pairCodeUnanswered => 'Chưa có phản hồi. Hãy kiểm tra lại mã với họ rồi nhập lại.';

  @override
  String get pairCodeTooManyTries => 'Mã này đã được thử ba lần. Hãy xin họ mã mới.';

  @override
  String get pairCodeRanOut => 'Mã đó đã hết hạn. Hãy xin họ mã mới.';

  @override
  String get pairCodeMatched => 'Mã đã khớp. Thêm nhau nhé?';

  @override
  String get pairCodeNotThem => 'Không phải họ';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Đọc to tám chữ số là hai bạn thêm được nhau. Không cần trao đổi gì khác.';

  @override
  String get pairCodePanelOrMakeACode => 'Hoặc tạo một mã để đọc to';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Họ mở Kryfo, chạm Thêm, chọn Mã ghép nối rồi nhập tám chữ số này. Hãy tạo mã mới cho người tiếp theo.';

  @override
  String get pairCodePanelWrongTyped => 'Đã nhập sai mã. Hãy đọc lại thật chậm.';

  @override
  String get pairCodePanelThreeWrong => 'Đã nhập sai mã ba lần nên mã này đã dừng. Hãy tạo mã mới.';

  @override
  String get pairCodePanelNotAdded => 'Chưa thêm. Tạo mã mới khi họ sẵn sàng.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Hai lần nhập khác nhau. Làm lại từ đầu nhé.';

  @override
  String get panicSetupOnceMore => 'Thêm lần nữa';

  @override
  String get panicSetupTheSameFourDigits => 'Nhập lại đúng các chữ số đó';

  @override
  String get photoKnowsEverythingInside => 'Mọi thứ bên trong';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Ảnh';

  @override
  String get photoKnowsVideoCleaner => 'Làm sạch video';

  @override
  String get photoKnowsPhotoCleaner => 'Làm sạch ảnh';

  @override
  String get photoKnowsRemoveAllOfIt => 'Gỡ bỏ tất cả';

  @override
  String get photoKnowsKeepItAsIt => 'Giữ nguyên';

  @override
  String get photoKnowsReadingTheFile => 'Đang đọc tệp';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize trên $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Mọi thứ đều ở lại trên điện thoại này.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Mọi thứ đều ở lại trên máy tính này.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Bản đồ có ghim vị trí. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'VẼ NGOẠI TUYẾN';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Hiện tất cả';
  }

  @override
  String get pinsAppLock => 'Khóa ứng dụng';

  @override
  String get pinsYourPin => 'Mã PIN của bạn';

  @override
  String get commonOn => 'Bật';

  @override
  String get commonOff => 'Tắt';

  @override
  String get pinsOpensKryfoFourDigits => 'Mở Kryfo. Được hỏi mỗi khi Kryfo quay lại màn hình.';

  @override
  String get pinsChangePin => 'Đổi mã PIN';

  @override
  String get pinsSetAPin => 'Đặt mã PIN';

  @override
  String get pinsTurnOff => 'Tắt';

  @override
  String get pinsTurnOffTheApp => 'Tắt khóa ứng dụng?';

  @override
  String get pinsThePinGoesAnd => 'Mã PIN sẽ bị gỡ, kéo theo cả mã PIN xóa sạch và mọi trò chuyện ẩn. Bất kỳ ai cầm điện thoại của bạn đều mở được Kryfo với tư cách là bạn.';

  @override
  String get pinsThePinGoesAndDesk => 'Mã PIN sẽ bị gỡ, kéo theo cả mã PIN xóa sạch và mọi trò chuyện ẩn. Bất kỳ ai ngồi vào máy tính của bạn đều mở được Kryfo với tư cách là bạn.';

  @override
  String get pinsUnlockWithFingerprint => 'Mở khóa bằng vân tay';

  @override
  String get pinsFingerOpensDecoy => 'Tắt khi đã đặt mã PIN ngụy trang: ngón tay chỉ mở phần ngụy trang.';

  @override
  String get pinsWipePin => 'Mã PIN xóa sạch';

  @override
  String get pinsNeedsAPinFirst => 'Cần đặt mã PIN trước';

  @override
  String get pinsSet => 'Đã đặt';

  @override
  String get pinsChangeWipePin => 'Đổi mã PIN xóa sạch';

  @override
  String get pinsRemove => 'Gỡ bỏ';

  @override
  String get pinsRemoveTheWipePin => 'Gỡ mã PIN xóa sạch?';

  @override
  String get pinsTheLockScreenKeeps => 'Màn hình khóa vẫn giữ mã PIN của bạn. Mã PIN xóa sạch sẽ không còn tác dụng gì.';

  @override
  String profileCopied(Object what) {
    return 'Đã sao chép $what';
  }

  @override
  String get profileProfile => 'Hồ sơ';

  @override
  String get profileKryfoId => 'Tên của bạn';

  @override
  String get profileOnionAddress => 'Địa chỉ onion';

  @override
  String get profileSupporterBadge => 'Huy hiệu người ủng hộ';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Bạn là người ủng hộ. Cảm ơn bạn.',
        'patron': 'Bạn là nhà bảo trợ. Cảm ơn bạn.',
        'guardian': 'Bạn là người bảo hộ. Cảm ơn bạn.',
        'other': 'Bạn là người ủng hộ. Cảm ơn bạn.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Hiện huy hiệu của tôi';

  @override
  String get profileOnMyOwnScreens => 'Trên màn hình của tôi';

  @override
  String get profileLetContactsSeeIt => 'Cho các liên hệ thấy';

  @override
  String get profileOffByDefault => 'Mặc định tắt';

  @override
  String get profileShareConnect => 'Chia sẻ & kết nối';

  @override
  String get profileMyKryfoCode => 'Mã Kryfo của tôi';

  @override
  String get profileAddContact => 'Thêm liên hệ';

  @override
  String get profileGiveAgain => 'Ủng hộ thêm';

  @override
  String get profileSupportKryfo => 'Ủng hộ Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo sống nhờ những gì mọi người đóng góp';

  @override
  String get profileKeepKryfoIndependent => 'Giữ Kryfo độc lập';

  @override
  String get qrLink => 'Liên kết';

  @override
  String get qrYourLinkAsTyped => 'Đúng liên kết bạn nhập · không chuyển hướng theo dõi';

  @override
  String get qrText => 'Văn bản';

  @override
  String get qrStaysInTheCode => 'Nằm trong mã · không máy chủ nào giữ nó';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Tạo trên điện thoại này · không trang web nào thấy mật khẩu';

  @override
  String get qrMadeOnThisPhoneDesk => 'Tạo trên máy tính này · không trang web nào thấy mật khẩu';

  @override
  String get qrNetworkName => 'Tên mạng';

  @override
  String get qrPassword => 'Mật khẩu';

  @override
  String get qrContact => 'Liên hệ';

  @override
  String get qrOnlyWhatYouType => 'Chỉ những gì bạn nhập · không lấy gì từ danh bạ';

  @override
  String get qrName => 'Tên';

  @override
  String get qrPhone => 'Điện thoại';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrOpensTheirMailApp => 'Mở ứng dụng thư của họ · không gửi gì từ đây';

  @override
  String get qrTo => 'Đến';

  @override
  String get qrSubject => 'Tiêu đề';

  @override
  String get qrANumberNothingElse => 'Một con số · không gì khác';

  @override
  String get qrNumber => 'Số điện thoại';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Mở ứng dụng tin nhắn của họ · không gửi gì từ đây';

  @override
  String get qrMessage => 'Tin nhắn';

  @override
  String get qrLocation => 'Vị trí';

  @override
  String get qrCoordinatesOnlyNoMap => 'Chỉ tọa độ · không hỏi dịch vụ bản đồ nào';

  @override
  String get qrLatitude => 'Vĩ độ';

  @override
  String get qrLongitude => 'Kinh độ';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Địa chỉ và số tiền · không qua trang thanh toán nào';

  @override
  String get qrAddress => 'Địa chỉ';

  @override
  String get qrAmountInBtc => 'Số tiền (BTC)';

  @override
  String get qrInk => 'Mực';

  @override
  String get qrAmber => 'Hổ phách';

  @override
  String get qrViolet => 'Tím';

  @override
  String get qrCouldNotDrawThe => 'Không vẽ được hình ảnh.';

  @override
  String get qrSavedToYourGallery => 'Đã lưu vào thư viện ảnh';

  @override
  String get qrCouldNotSaveIt => 'Không lưu được. Hãy kiểm tra xem điện thoại còn dung lượng không.';

  @override
  String get qrCouldNotSaveItDesk => 'Không lưu được. Hãy kiểm tra xem máy tính còn dung lượng không.';

  @override
  String get qrNoAppOnThis => 'Không ứng dụng nào trên điện thoại này nhận hình ảnh.';

  @override
  String get qrTooMuchForOne => 'Quá nhiều cho một mã. Hãy rút ngắn lại.';

  @override
  String get qrThisIsALot => 'Nội dung khá nhiều cho một mã. Máy ảnh đời cũ có thể không đọc được.';

  @override
  String get qrPrivateQrCode => 'Mã QR riêng tư';

  @override
  String get qrColour => 'Màu';

  @override
  String get qrCopiedItLeavesThe => 'Đã sao chép. Sẽ tự xóa khỏi bộ nhớ tạm sau một phút';

  @override
  String get qrSecurity => 'Bảo mật';

  @override
  String get qrNone => 'Không có';

  @override
  String get qrSaveImage => 'Lưu ảnh';

  @override
  String qrColour2(Object name) {
    return 'Màu $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Nhập bên dưới và\nmã sẽ tự hiện ra';

  @override
  String get qrQrCode => 'Mã QR';

  @override
  String get qrHidePassword => 'Ẩn mật khẩu';

  @override
  String get qrShowPassword => 'Hiện mật khẩu';

  @override
  String get qrCopyPassword => 'Sao chép mật khẩu';

  @override
  String get requestsSentAnAttachment => 'Đã gửi một tệp đính kèm';

  @override
  String get requestsWantsToConnect => 'Muốn kết nối';

  @override
  String get requestsAccepted => 'Đã chấp nhận';

  @override
  String get requestsDeclinedNotKept => 'Đã từ chối. Tin nhắn mới của họ sẽ không được lưu.';

  @override
  String requestsBlock(Object id) {
    return 'Chặn $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Bạn sẽ không nhận được gì từ họ nữa. Yêu cầu của họ và các tin nhắn trong đó sẽ bị xóa.';

  @override
  String get requestsRequests => 'Yêu cầu';

  @override
  String get requestsNoRequests => 'Chưa có yêu cầu';

  @override
  String get requestsMessagesFromPeopleYou => 'Tin nhắn từ những người mà bạn chưa thêm sẽ hiện ở đây trước.';

  @override
  String get commonAccept => 'Chấp nhận';

  @override
  String get requestsDecline => 'Từ chối';

  @override
  String get restoreThatFileIsNot => 'Tệp đó không phải bản sao lưu Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Tệp này bị hỏng và không thể đọc được';

  @override
  String get restoreTypeThePassphraseThe => 'Nhập cụm mật khẩu đã dùng khi tạo tệp';

  @override
  String get restoreReplaceTheAccountOn => 'Thay thế tài khoản trên điện thoại này?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Thay thế tài khoản trên máy tính này?';

  @override
  String get restoreWhatIsHereNow => 'Những gì đang có ở đây, gồm danh tính, liên hệ và tin nhắn, sẽ bị xóa. Tệp sẽ thế vào chỗ đó. Không thể hoàn tác việc này.';

  @override
  String get restoreReplaceIt => 'Thay thế';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'Không nhả được @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Nơi đăng ký không phản hồi. Nếu bạn tiếp tục, @$mine sẽ vẫn trỏ tới danh tính mà điện thoại này sắp mất. Ai thêm tên đó sẽ nhắn tới hư không, và tên đó không thể đăng ký lại. Tốt hơn là hãy kết nối mạng và thử lại lần nữa.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Nơi đăng ký không phản hồi. Nếu bạn tiếp tục, @$mine sẽ vẫn trỏ tới danh tính mà máy tính này sắp mất. Ai thêm tên đó sẽ nhắn tới hư không, và tên đó không thể đăng ký lại. Tốt hơn là hãy kết nối mạng và thử lại lần nữa.';
  }

  @override
  String get restoreRestoreAnyway => 'Vẫn khôi phục';

  @override
  String get restoreNotYet => 'Chưa';

  @override
  String get restoreRestored => 'Đã khôi phục';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo sẽ đóng ngay bây giờ. Chạm vào biểu tượng để mở lại với tư cách $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo sẽ đóng ngay bây giờ. Hãy khởi động lại để mở với tư cách $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Các cài đặt quyền riêng tư của bạn sẽ quay lại cùng bản sao lưu. Mã PIN không bao giờ đi theo: hãy đặt lại trong Cài đặt.';

  @override
  String get restoreCheckProtections => 'Bản sao lưu không chứa phần cài đặt. Khi Kryfo mở lại, hãy kiểm tra Lớp bảo vệ của bạn trong Cài đặt.';

  @override
  String get restoreReopenKryfo => 'Mở lại Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'Khôi phục chưa hoàn tất. Không có gì bị thay đổi';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Một phần dữ liệu ở đây đã bị thay thế. Kryfo sẽ đóng ngay bây giờ. Hãy mở lại và khôi phục tệp thêm một lần nữa.';

  @override
  String get restoreThisIdentity => 'danh tính này';

  @override
  String get restoreMoveYourKryfoHere => 'Chuyển Kryfo của bạn sang đây';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Bản sao lưu này là $name. Khôi phục nó sẽ chuyển danh tính đó sang thiết bị này.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Bản sao lưu này là $name, tạo ngày $date lúc $time. Khôi phục nó sẽ chuyển danh tính đó sang thiết bị này.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Bản sao lưu chứa $mb ảnh, tin nhắn thoại và tệp. Việc này có thể mất vài phút. Hãy để ứng dụng mở.';
  }

  @override
  String get restoreWhatFollows => 'Những gì đi theo';

  @override
  String get restoreYourNameYourCode => 'Tên, mã của bạn, và mọi liên hệ.';

  @override
  String get restoreEveryConversationBackTo => 'Mọi cuộc trò chuyện, từ lúc bắt đầu.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Ảnh, tin nhắn thoại và tệp của bạn.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ảnh, tin nhắn thoại và tệp của bạn · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Địa chỉ onion của bạn, để những người liên lạc trực tiếp với bạn vẫn tiếp tục liên lạc được.';

  @override
  String get restoreAnythingSentToYou => 'Mọi thứ được gửi cho bạn khi điện thoại cũ đang tắt, trong vòng mười bốn ngày kể từ khi được gửi.';

  @override
  String get restoreAnythingSentToYouDesk => 'Mọi thứ được gửi cho bạn khi thiết bị cũ đang tắt, trong vòng mười bốn ngày kể từ khi được gửi.';

  @override
  String get restoreYourSupporterBadgeIf => 'Huy hiệu người ủng hộ của bạn, nếu có.';

  @override
  String get restoreWhatDoesnT => 'Những gì ở lại';

  @override
  String get restoreTheOldPhoneStops => 'Điện thoại cũ sẽ ngừng nhận ngay khi bạn gửi bất cứ thứ gì từ đây. Tin nhắn đầu tiên bạn gửi từ thiết bị này là tin cuối cùng điện thoại cũ còn theo được, và mọi thứ đến điện thoại cũ sau đó sẽ không đọc được ở đó và cũng không chờ bạn ở đây.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Thiết bị cũ sẽ ngừng nhận ngay khi bạn gửi bất cứ thứ gì từ đây. Tin nhắn đầu tiên bạn gửi từ máy tính này là tin cuối cùng thiết bị cũ còn theo được, và mọi thứ đến thiết bị cũ sau đó sẽ không đọc được ở đó và cũng không chờ bạn ở đây.';

  @override
  String get restoreIfThePhoneThis => 'Nếu điện thoại tạo ra tệp này vẫn đang được dùng, hãy ngừng dùng Kryfo trên đó trước khi tiếp tục. Hai điện thoại dùng chung một Kryfo sẽ mất tin nhắn trên cả hai.';

  @override
  String get restoreIfThePhoneThisDesk => 'Nếu thiết bị tạo ra tệp này vẫn đang được dùng, hãy ngừng dùng Kryfo trên đó trước khi tiếp tục. Hai thiết bị dùng chung một Kryfo sẽ mất tin nhắn trên cả hai.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Cần thiết lập lại thông báo trên thiết bị này.';

  @override
  String get restoreDeletedComeBack => 'Những cuộc trò chuyện bạn xóa sau khi tạo bản sao lưu này sẽ quay lại cùng nó, và những người đó có thể thấy bạn đã cài đặt lại Kryfo.';

  @override
  String get restoreRoomsMayShow => 'Phòng tạm có thể hiện những tin nhắn đã bị xóa, trong vài ngày.';

  @override
  String get restoreMoveItHere => 'Chuyển sang đây';

  @override
  String get restoreNotNow => 'Để sau';

  @override
  String get restoreRestore => 'Khôi phục';

  @override
  String get restoreFromABackupFile => 'Từ tệp sao lưu';

  @override
  String get restoreABackupBringsBack => 'Bản sao lưu mang lại danh tính, các liên hệ của bạn, và những tin nhắn có trên điện thoại lúc tạo tệp. Những gì nói sau đó không có trong đó.';

  @override
  String get restoreABackupBringsBackDesk => 'Bản sao lưu mang lại danh tính, các liên hệ của bạn, và những tin nhắn có trên thiết bị lúc tạo tệp. Những gì nói sau đó không có trong đó.';

  @override
  String get restoreTheFile => 'Tệp';

  @override
  String get restorePickTheBackupFile => 'Chọn tệp sao lưu';

  @override
  String get restoreThePassphrase => 'Cụm mật khẩu';

  @override
  String get restoreTheOneTheFile => 'Cụm đã dùng khi tạo tệp';

  @override
  String get restoreWhatComesBack => 'Những gì được khôi phục';

  @override
  String get restoreChecking => 'Đang kiểm tra…';

  @override
  String get restoreCheckTheFile => 'Kiểm tra tệp';

  @override
  String get restoreReleasingYourHandle => 'Đang nhả tên người dùng…';

  @override
  String restoreMoving(Object progress) {
    return 'Đang chuyển… $progress';
  }

  @override
  String get restoreRestoring => 'Đang khôi phục…';

  @override
  String get restoreNotThisOne => 'Không phải tệp này';

  @override
  String get restoreStopRestore => 'Dừng khôi phục';

  @override
  String get restoreDateUnknown => 'Không rõ ngày';

  @override
  String get restoreAnIdentity => 'Một danh tính';

  @override
  String get restoreMessagesSentOrReceived => 'Tin nhắn gửi hoặc nhận sau ngày đó không có trong tệp này.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Không tạo được phòng';

  @override
  String get roomCreateBurnerRoom => 'Phòng tạm';

  @override
  String get roomCreateARoomThatEnds => 'Một căn phòng có hồi kết. Mọi người tham gia bằng một khóa tạo riêng cho phòng, và khi phòng kết thúc, không còn gì trên bất kỳ điện thoại nào.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Một căn phòng có hồi kết. Mọi người tham gia bằng một khóa tạo riêng cho phòng, và khi phòng kết thúc, không còn gì trên bất kỳ thiết bị nào.';

  @override
  String get roomCreateRoomName => 'Tên phòng';

  @override
  String get roomCreateEndsAfter => 'Kết thúc sau';

  @override
  String get roomCreateMemberCap => 'Số người tối đa';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không ai vào được sau $countString người đầu tiên',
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
      other: 'Tắt. Bất kỳ ai có liên kết, tối đa $countString người',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Phòng này và mọi thứ trong đó sẽ biến mất sau $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Đang tạo...';

  @override
  String get roomCreateCreateRoom => 'Tạo phòng';

  @override
  String get roomLinkSendTheRoomTo => 'Gửi phòng cho';

  @override
  String get roomLinkTheyWillKnowThis => 'Họ sẽ biết phòng này đến từ bạn. Bên trong phòng, họ chỉ là một khóa như mọi người khác.';

  @override
  String get roomLinkNoContactsYet => 'Chưa có liên hệ nào';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Kết thúc sau $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Bất kỳ ai có liên kết này đều có thể tham gia cho đến khi phòng kết thúc. Họ vào bằng một khóa tạo riêng cho phòng này, và không thấy gì được gửi trước khi họ đến.';

  @override
  String get roomLinkRoomLinkCopied => 'Đã sao chép liên kết';

  @override
  String get roomLinkSendToAContact => 'Gửi cho một liên hệ';

  @override
  String get roomLinkCopyRoomLink => 'Sao chép liên kết';

  @override
  String get savedVoiceNote => 'Tin nhắn thoại';

  @override
  String get savedPhoto => 'Ảnh';

  @override
  String get savedSaved => 'Đã lưu';

  @override
  String get savedNothingSavedYet => 'Chưa lưu gì';

  @override
  String get savedChatGone => 'Cuộc trò chuyện đó không còn trên điện thoại này';

  @override
  String get savedChatGoneDesk => 'Cuộc trò chuyện đó không còn trên máy tính này';

  @override
  String get savedLongPressAnyMessage => 'Nhấn giữ một tin nhắn bất kỳ rồi chạm lưu để giữ nó ở đây.';

  @override
  String get savedViewInChat => 'Xem trong trò chuyện';

  @override
  String get savedPhoto2 => 'Ảnh';

  @override
  String get scanThatSNotA => 'Đó không phải mã QR Kryfo · tiếp tục hướng máy ảnh';

  @override
  String get scanScanAKryfoQr => 'Quét mã QR Kryfo';

  @override
  String get scanFlash => 'Đèn flash';

  @override
  String get scanPointAtAKryfo => 'Hướng vào mã QR Kryfo · không có gì rời khỏi điện thoại của bạn';

  @override
  String get scanFromGallery => 'Chọn từ thư viện';

  @override
  String get scanChoosePicture => 'Chọn ảnh';

  @override
  String get scanQrFound => 'Đã tìm thấy mã QR';

  @override
  String get scanPictureNoCode => 'Ảnh này không có mã QR. Hãy thử ảnh khác';

  @override
  String get scanPictureNotKryfo => 'Đó là mã QR, nhưng không phải của Kryfo';

  @override
  String get seenWhatWeCanSee => 'Chúng tôi thấy được gì';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Đây là danh sách, theo từng đường đi, kể cả những điểm yếu. Chạm vào một dòng để xem lý do.';

  @override
  String get seenHonestAboutTheLast => 'Mấy dòng cuối là lý do có khóa ứng dụng, mã PIN xóa sạch và bộ nhớ được mã hóa, và không công cụ nào cứu được bạn khỏi người đang cầm điện thoại đã mở khóa của bạn. Mô hình mối đe dọa đầy đủ nằm trong THREAT_MODEL.md trong kho mã, viết theo LINDDUN. Mã nguồn mở, nên bạn có thể tự kiểm tra tất cả.';

  @override
  String get seenHonestAboutTheLastDesk => 'Mấy dòng cuối là lý do có khóa ứng dụng, mã PIN xóa sạch và bộ nhớ được mã hóa, và không công cụ nào cứu được bạn khỏi người đang ngồi trước máy tính đã mở khóa của bạn. Mô hình mối đe dọa đầy đủ nằm trong THREAT_MODEL.md trong kho mã, viết theo LINDDUN. Mã nguồn mở, nên bạn có thể tự kiểm tra tất cả.';

  @override
  String get seenHidden => 'Ẩn';

  @override
  String get seenNever => 'Không bao giờ';

  @override
  String get seenOnDevice => 'Trên máy';

  @override
  String get seenYours => 'Của bạn';

  @override
  String get seenUnaudited => 'Chưa kiểm định';

  @override
  String get seenWhoYouTalkTo => 'Bạn nói chuyện với ai';

  @override
  String get seenEachConversationGetsIts => 'Mỗi cuộc trò chuyện có địa chỉ riêng, được suy ra từ khóa của cả hai bên. Relay chỉ thấy những điểm thả không liên quan đến nhau, không thấy một cặp người. Ở chế độ Nhanh, máy chủ của chúng tôi thấy địa chỉ IP của bạn trên các điểm thả bạn dùng, và khi cả hai người trong một cuộc trò chuyện dùng Nhanh, thấy hai địa chỉ IP dùng chung một điểm thả.';

  @override
  String get seenWhatYouSay => 'Những gì bạn nói';

  @override
  String get seenEndToEndEncrypted => 'Được mã hóa đầu cuối bằng double ratchet của Signal, rồi được niêm phong thêm lần nữa trong một lớp bọc gift wrap. Chúng tôi không đọc được.';

  @override
  String get seenYourIpAddress => 'Địa chỉ IP của bạn';

  @override
  String get seenYourContactGraph => 'Mạng liên hệ của bạn';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo không quét danh bạ của bạn. Ở đây không có số điện thoại nào để bị lộ. Ở chế độ Nhanh, máy chủ của chúng tôi có thể ghép lại một phần từ việc địa chỉ IP nào dùng chung điểm thả. Chúng không lưu lại điều đó.';

  @override
  String get seenIntroducer => 'Người giới thiệu';

  @override
  String get seenWhenAContactIntroduces => 'Khi một liên hệ giới thiệu bạn với ai đó, liên hệ đó biết hai người giờ đã kết nối. Ngoài ra không ai biết. Relay chỉ thấy bản mã, và không máy chủ nào từng thấy mạng liên hệ.';

  @override
  String get seenTheScamShield => 'Lá chắn chống lừa đảo';

  @override
  String get seenScamShieldRequestsOnly => 'Chạy trên điện thoại của bạn với các quy tắc có sẵn trong ứng dụng. Không dùng mạng, không tải danh sách. Nó chỉ đọc yêu cầu nhắn tin từ người lạ, không bao giờ đọc những gì một liên hệ hoặc nhóm gửi cho bạn.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Chạy trên máy tính của bạn với các quy tắc có sẵn trong ứng dụng. Không dùng mạng, không tải danh sách. Nó chỉ đọc yêu cầu nhắn tin từ người lạ, không bao giờ đọc những gì một liên hệ hoặc nhóm gửi cho bạn.';

  @override
  String get seenBurnerRooms => 'Phòng tạm';

  @override
  String get seenRoomKeys => 'Khóa phòng';

  @override
  String get seenYouJoinARoom => 'Bạn vào phòng bằng một khóa tạo riêng cho phòng đó, nên những người bên trong không biết được gì dùng được ở nơi khác. Người vào muộn không thấy lịch sử. Khi hết hạn, khóa, tin nhắn và tệp đa phương tiện đều bị hủy.';

  @override
  String get seenLinkPreviews => 'Xem trước liên kết';

  @override
  String get seenOverTor => 'Qua Tor';

  @override
  String get seenAPreviewIsFetched => 'Bản xem trước do người gửi tải về, qua Tor, và đi bên trong tin nhắn được mã hóa. Điện thoại nhận không gửi yêu cầu nào. Trang web chỉ biết có ai đó dùng Tor đã yêu cầu một trang, ngoài ra không biết gì. Không bao giờ có hình ảnh nào được tải, và liên kết từ người lạ vẫn chỉ là văn bản thường.';

  @override
  String get seenAPreviewIsFetchedDesk => 'Bản xem trước do người gửi tải về, qua Tor, và đi bên trong tin nhắn được mã hóa. Thiết bị nhận không gửi yêu cầu nào. Trang web chỉ biết có ai đó dùng Tor đã yêu cầu một trang, ngoài ra không biết gì. Không bao giờ có hình ảnh nào được tải, và liên kết từ người lạ vẫn chỉ là văn bản thường.';

  @override
  String get seenASeizedUnlockedPhone => 'Điện thoại bị thu giữ lúc mở khóa';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Máy tính bị thu giữ lúc mở khóa';

  @override
  String get seenIfSomeoneHoldsYour => 'Nếu ai đó cầm điện thoại đang mở khóa của bạn, họ đọc được tin nhắn của bạn. Khóa ứng dụng, mã PIN xóa sạch và bộ nhớ được mã hóa giúp ích trước thời điểm đó, không phải sau đó.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Nếu ai đó ngồi trước máy tính đang mở khóa của bạn, họ đọc được tin nhắn của bạn. Khóa ứng dụng, mã PIN xóa sạch và bộ nhớ được mã hóa giúp ích trước thời điểm đó, không phải sau đó.';

  @override
  String get seenTheCryptoItself => 'Bản thân mật mã';

  @override
  String get seenTheRatchetAndStorage => 'Lớp ratchet và lớp lưu trữ là chuẩn. Lớp nối chúng lại là của chúng tôi và chưa có bên độc lập nào kiểm tra. Đây là bản alpha.';

  @override
  String get seenFast => 'Nhanh';

  @override
  String get settingsWipeKryfo => 'Xóa sạch Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Danh tính, tin nhắn, liên hệ và cài đặt trên điện thoại này. Mất vĩnh viễn trừ khi bạn có bản sao lưu.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Danh tính, tin nhắn, liên hệ và cài đặt trên máy tính này. Mất vĩnh viễn trừ khi bạn có bản sao lưu.';

  @override
  String get commonContinue => 'Tiếp tục';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Nhập “$word” để xác nhận';
  }

  @override
  String get settingsTheLastStepNothing => 'Bước cuối cùng. Không gì còn lại sau bước này.';

  @override
  String get settingsWipeWord => 'xóa';

  @override
  String get settingsWipeKryfo2 => 'Xóa sạch Kryfo';

  @override
  String get settingsYourProtections => 'Lớp bảo vệ của bạn';

  @override
  String get settingsTorRouting => 'Định tuyến Tor';

  @override
  String get settingsOffFastMode => 'Tắt · chế độ nhanh';

  @override
  String get settingsAppLock => 'Khóa ứng dụng';

  @override
  String get settingsCoverTraffic => 'Lưu lượng tin nhắn trống nhẹ';

  @override
  String get settingsCoverTrafficLine => 'Gửi các tin nhắn trống nhỏ vào hộp thư của chính bạn khi bạn đang dùng Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Bị Android chặn';

  @override
  String get settingsSpeedPrivacy => 'Tốc độ & riêng tư';

  @override
  String get settingsFast => 'Nhanh';

  @override
  String get settingsOnion3Hops => 'Onion · 3 chặng';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · ẩn xem trước';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · hiện xem trước';
  }

  @override
  String get settingsRunInBackground => 'Chạy nền';

  @override
  String get settingsSoMessagesArrive => 'Để tin nhắn đến được';

  @override
  String get settingsTransport => 'Truyền tải';

  @override
  String get settingsWhatTheNetworkIs => 'Mạng đang làm gì';

  @override
  String get settingsBlocked => 'Đã chặn';

  @override
  String get settingsAcceptIntroductions => 'Nhận lời giới thiệu';

  @override
  String get settingsFriendsCanIntroduceYou => 'Bạn bè có thể giới thiệu bạn với bạn bè của họ';

  @override
  String get settingsScamShield => 'Lá chắn chống lừa đảo';

  @override
  String get settingsScamShieldHint => 'Chỉ kiểm tra trên điện thoại của bạn, không gì rời khỏi máy';

  @override
  String get settingsScamShieldHintDesk => 'Chỉ kiểm tra trên máy tính của bạn, không gì rời khỏi máy';

  @override
  String get typingNow => 'Đang nhập';

  @override
  String get recordingVoiceNow => 'Đang ghi âm tin nhắn thoại';

  @override
  String get recordingVoiceShort => 'Đang ghi âm';

  @override
  String get settingsTypingIndicator => 'Báo đang nhập';

  @override
  String get settingsTypingIndicatorHint => 'Cả hai đều thấy khi người kia đang nhập hoặc đang ghi âm tin nhắn thoại. Tín hiệu đi thẳng tới họ qua Tor, không bao giờ qua máy chuyển tiếp.';

  @override
  String get settingsTypingOnionOnly => 'Có trên Riêng tư';

  @override
  String get settingsTypingBridgesOff => 'Tắt khi đang dùng cầu nối: ai theo dõi kết nối của bạn có thể khớp các tín hiệu đang nhập. Tự bật lại khi tắt cầu nối.';

  @override
  String get contactTypingPhoneOnly => 'Trạng thái đang nhập chỉ hiện trên điện thoại của bạn.';

  @override
  String get settingsLightTheme => 'Giao diện sáng';

  @override
  String get settingsSameProtectionBrighter => 'Vẫn bảo vệ như vậy, sáng hơn';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsAccentColour => 'Màu nhấn';

  @override
  String get settingsColoursAndWallpaper => 'Màu sắc và hình nền';

  @override
  String get settingsAppLock2 => 'Khóa ứng dụng';

  @override
  String get settingsYourPinAndA => 'Mã PIN và bảo vệ nâng cao';

  @override
  String get settingsPinWipePin => 'PIN · PIN xóa sạch';

  @override
  String get settingsBackUpIdentity => 'Sao lưu danh tính';

  @override
  String get settingsEncryptedFile => 'Tệp được mã hóa';

  @override
  String get settingsRestoreFromBackup => 'Khôi phục từ bản sao lưu';

  @override
  String get settingsReplaceCurrent => 'Thay thế hiện tại';

  @override
  String get settingsWhyKryfo => 'Vì sao chọn Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Cách Kryfo bảo vệ bạn';

  @override
  String get settingsResetMyInviteLink => 'Đặt lại liên kết mời';

  @override
  String get settingsOldLinksAndCodes => 'Liên kết và mã cũ sẽ ngừng hoạt động, với tất cả mọi người';

  @override
  String get settingsResetInviteLink => 'Đặt lại liên kết mời?';

  @override
  String get settingsAnyoneWithAnOld => 'Bất kỳ ai có mã hoặc liên kết cũ sẽ không liên lạc được với bạn nữa, trên mọi đường đi. Những người có nhưng chưa từng dùng sẽ cần bạn gửi mã mới. Liên hệ, cuộc trò chuyện và lịch sử vẫn giữ nguyên.';

  @override
  String get settingsReset => 'Đặt lại';

  @override
  String get settingsInviteResetShareThe => 'Đã đặt lại lời mời · hãy chia sẻ mã mới';

  @override
  String get settingsWhatWeCanSee => 'Chúng tôi thấy được gì';

  @override
  String get settingsTheHonestList => 'Danh sách thật thà';

  @override
  String get settingsVersion => 'Phiên bản';

  @override
  String get settingsReportAnIssue => 'Báo lỗi';

  @override
  String get settingsReportInKryfo => 'Viết trong Kryfo';

  @override
  String get settingsReportInKryfoSub => 'Cuộc trò chuyện với Marios. Bạn có thể viết ẩn danh.';

  @override
  String get settingsReportByEmail => 'Gửi email';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, từ ứng dụng thư của bạn';

  @override
  String get settingsBugOrSecurityFlaw => 'Lỗi hoặc lỗ hổng bảo mật';

  @override
  String get settingsOpenSource => 'Mã nguồn mở';

  @override
  String get settingsLinkCopied => 'Đã sao chép liên kết';

  @override
  String get settingsTheOfflineMapIn => 'Bản đồ ngoại tuyến trong Công cụ được vẽ từ Natural Earth (phạm vi công cộng). Tên địa danh lấy từ GeoNames, geonames.org, theo giấy phép CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Chưa được kiểm định độc lập. Bản alpha: phù hợp để thử nghiệm, chưa dành cho mục đích hệ trọng.';

  @override
  String get settingsFollowTitle => 'Theo dõi GnosiWorks (nhà phát triển)';

  @override
  String get settingsFollowBrowserNote => 'Mở trong trình duyệt của bạn, bên ngoài Kryfo.';

  @override
  String get settingsFollowOpen => 'Mở';

  @override
  String settingsFollowOn(Object name) {
    return 'Theo dõi trên $name, bên ngoài Kryfo';
  }

  @override
  String get settingsDangerZone => 'Vùng nguy hiểm';

  @override
  String get settingsWipeKryfoFromThis => 'Xóa sạch Kryfo khỏi điện thoại này';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Xóa sạch Kryfo khỏi máy tính này';

  @override
  String get toolsMoreTools => 'Thêm công cụ';

  @override
  String get toolsMakeAPrivateQr => 'Tạo mã QR riêng tư';

  @override
  String get toolsLinksWiFiContacts => 'Liên kết, Wi-Fi, liên hệ và nhiều thứ khác. Tạo ngoại tuyến';

  @override
  String get toolsLockAFile => 'Khóa tệp';

  @override
  String get toolsWithAPasswordOpens => 'Bằng mật khẩu. Mở được ở bất cứ đâu có age';

  @override
  String get toolsOpenALockedFile => 'Mở tệp đã khóa';

  @override
  String get toolsAnyAgeFileSomeone => 'Bất kỳ tệp .age nào người khác gửi cho bạn';

  @override
  String get toolsWorksOfflineNoContacts => 'Hoạt động ngoại tuyến · không cần liên hệ nào';

  @override
  String get toolsUsefulFrom => 'Hữu ích ngay từ';

  @override
  String get toolsTheFirstMinute => 'phút đầu tiên.';

  @override
  String get toolsEverythingHereHappensOn => 'Mọi thứ ở đây diễn ra trên điện thoại này. Không có gì được tải lên, và người khác không cần dùng Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Mọi thứ ở đây diễn ra trên máy tính này. Không có gì được tải lên, và người khác không cần dùng Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Làm sạch ảnh';

  @override
  String get toolsRemovesHiddenInfo => 'Xóa thông tin ẩn (siêu dữ liệu) như địa điểm, thời gian và mẫu điện thoại';

  @override
  String get toolsPickAPhotoAnd => 'Chọn một ảnh hoặc video để xem nó để lộ những gì, rồi xóa hết chỉ với một chạm. Bạn cũng có thể chia sẻ từ thư viện sang Kryfo.';

  @override
  String get toolsPickAPhotoAndDesk => 'Chọn một ảnh hoặc video để xem nó để lộ những gì, rồi xóa hết chỉ với một cú nhấp. Bạn cũng có thể thả hoặc dán nó vào đây.';

  @override
  String get toolsPickAPhoto => 'Chọn ảnh';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Truyền tải';

  @override
  String get transportNothingHereLeavesThe => 'Không có gì ở đây rời khỏi điện thoại. Đây chính là trạng thái mà bộ máy dùng để quyết định việc cần làm.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Không có gì ở đây rời khỏi máy tính. Đây chính là trạng thái mà bộ máy dùng để quyết định việc cần làm.';

  @override
  String get transportStayingAlive => 'Duy trì hoạt động';

  @override
  String get transportCanSend => 'Gửi được';

  @override
  String get commonYes => 'Có';

  @override
  String get transportNotYet => 'Chưa';

  @override
  String get transportOnline => 'Trực tuyến';

  @override
  String get transportOffline => 'Ngoại tuyến';

  @override
  String get transportQueuedToSend => 'Chờ gửi';

  @override
  String get transportOnionPublished => 'Đã công bố onion';

  @override
  String transportYes(Object uploads) {
    return 'Có ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Đang thử ${pubFor}s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'Tạm nghỉ ${r}s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lần lỗi',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Đăng ký relay';

  @override
  String get transportLastSent => 'Gửi lần cuối';

  @override
  String get transportNever => 'Chưa bao giờ';

  @override
  String transportSAgo(Object sx) {
    return '${sx}s trước';
  }

  @override
  String get transportLastReceived => 'Nhận lần cuối';

  @override
  String transportSAgo2(Object rx) {
    return '${rx}s trước';
  }

  @override
  String get transportWithNoContactsThe => 'Khi không có liên hệ nào, ứng dụng không đăng ký địa chỉ relay nào, nên không tin nhắn nào đến được với bạn. Hãy quét mã của ai đó để khắc phục.';

  @override
  String get transportWithNoContactsTheDesk => 'Khi không có liên hệ nào, ứng dụng không đăng ký địa chỉ relay nào, nên không tin nhắn nào đến được với bạn. Hãy thêm ai đó để khắc phục.';

  @override
  String get transportSendAnythingWaitingNow => 'Gửi mọi thứ đang chờ, ngay bây giờ';

  @override
  String get transportSending => 'Đang gửi…';

  @override
  String get transportNothingLeftWaiting => 'Không còn gì đang chờ';

  @override
  String transportStillWaiting(Object count) {
    return 'Vẫn đang chờ: $count';
  }

  @override
  String get transportOff => 'Tắt';

  @override
  String get transportStarting => 'Đang khởi động';

  @override
  String get transportBootstrapped => 'Đã khởi tạo xong';

  @override
  String get transportPublishingAddress => 'Đang công bố địa chỉ';

  @override
  String get transportReachable => 'Liên lạc được';

  @override
  String get transportOurRelayOnion => 'Relay của Kryfo (onion)';

  @override
  String get transportNever2 => 'chưa bao giờ';

  @override
  String get transportJustNow => 'Vừa xong';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes phút trước';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours giờ trước';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays ngày trước';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes phút';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours giờ $d phút';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays ngày';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Có · vừa kiểm tra';

  @override
  String transportNoLast(Object ago) {
    return 'Không · lần cuối $ago';
  }

  @override
  String get transportLastMessageIn => 'Tin nhắn đến gần nhất';

  @override
  String get transportBatteryExemption => 'Miễn tối ưu pin';

  @override
  String get transportUnknown => 'Không rõ';

  @override
  String get transportExempt => 'Được miễn';

  @override
  String get transportNotExemptTapTo => 'Chưa được miễn · chạm để sửa';

  @override
  String get transportProcessUp => 'Tiến trình đã chạy';

  @override
  String get transportLastStop => 'Lần dừng cuối';

  @override
  String get transportStopKilled => 'Bị hệ thống buộc dừng';

  @override
  String get transportStopLowMemory => 'Thiếu bộ nhớ';

  @override
  String get transportStopCrashed => 'Bị lỗi';

  @override
  String get transportStopNotResponding => 'Không phản hồi';

  @override
  String get transportStopByYou => 'Bạn đã dừng';

  @override
  String get transportStopByPhone => 'Điện thoại đã dừng';

  @override
  String get transportStopBySecurityApp => 'Ứng dụng bảo mật đã dừng';

  @override
  String get transportStopUpdated => 'Đã cập nhật';

  @override
  String get transportStopBySystem => 'Hệ thống đã dừng';

  @override
  String get transportStopTooMuch => 'Dùng quá nhiều';

  @override
  String get transportStopPermission => 'Quyền đã thay đổi';

  @override
  String get transportStopClosedItself => 'Tự đóng';

  @override
  String get transportStopOther => 'Đã dừng';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · bộ máy $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Lần cuối nhận từ relay';

  @override
  String get transportLastCheckIn => 'Lần kiểm tra cuối';

  @override
  String get transportNoneYet => 'Chưa có';

  @override
  String get transportLastTorReconnect => 'Lần cuối Tor kết nối lại';

  @override
  String get transportCatchUpByRelay => 'Bắt kịp theo relay';

  @override
  String get transportControlPort => 'Cổng điều khiển';

  @override
  String get transportReconnects => 'Kết nối lại';

  @override
  String get transportWhyNetwork => 'Đổi mạng';

  @override
  String get transportWhyHand => 'Thủ công';

  @override
  String get transportWhyRelays => 'Không relay nào trả lời';

  @override
  String get transportWhyStall => 'Khởi động bị kẹt';

  @override
  String get transportWhyTorOff => 'Tor đã tắt';

  @override
  String get transportWhyDialer => 'Không có relay trong 3 phút';

  @override
  String get transportWhyOnion => 'Quay lại Onion';

  @override
  String get transportWhyBridges => 'Đổi cầu nối';

  @override
  String get transportWhyAuto => 'Tự động';

  @override
  String get transportWhyOffline => 'Không có mạng';

  @override
  String get transportWhyCircuits => 'Mạch mới';

  @override
  String get transportWhyOther => 'Khác';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString lần kết nối',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString lần quá giờ',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Lượt chạy tác vụ';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · lần cuối $ago';
  }

  @override
  String get transportQuietStretches => 'Những quãng im lặng';

  @override
  String get transportNone => 'Không có';

  @override
  String get transportClearThisRecord => 'Xóa bản ghi này';

  @override
  String get transportNothingYetThisProcess => 'Chưa có gì trong tiến trình này';

  @override
  String transportM2(Object mins) {
    return '$mins phút';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins giờ $mins2 phút';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t đến $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Được bảo chứng bởi $countString người',
      one: 'Được bảo chứng bởi',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Khung cảnh';

  @override
  String get wallpaperJustForYouThey => 'Chỉ dành cho bạn. Họ thấy hình nền của riêng họ.';

  @override
  String get wallpaperYourPhoto => 'Ảnh của bạn';

  @override
  String get wallpaperDefault => 'Mặc định';

  @override
  String get wallpaperDim => 'Làm tối hình nền';

  @override
  String get wallpaperNotSet => 'Chưa đặt được hình nền. Hãy thử lại.';

  @override
  String get wallpaperFromYourPhotos => 'Từ thư viện ảnh';

  @override
  String get wallpaperKeepIt => 'Giữ lại';

  @override
  String get whyKryfoWhyKryfo => 'Vì sao chọn Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KREE-fo · tiếng Hy Lạp nghĩa là ẩn giấu.\nMột nơi yên tĩnh để trò chuyện, được làm ra để không ai theo dõi.';

  @override
  String get whyKryfoRoutedThroughTor => 'Định tuyến qua Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Theo mặc định, mọi tin nhắn đi qua Tor, một chuỗi các relay. Không ai, kể cả chúng tôi hay bên vận hành mạng của bạn, có thể thấy bạn nói chuyện với ai hay bạn đang ở đâu.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Được mã hóa đầu cuối';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Tin nhắn được mã hóa bằng những khóa mà chỉ bạn và người đang trò chuyện với bạn nắm giữ. Chúng tôi không đọc được.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Không máy chủ nào nắm giữ cuộc sống của bạn';

  @override
  String get whyKryfoNoAccountNoPhone => 'Không tài khoản, không số điện thoại, không máy chủ trung tâm lưu các cuộc trò chuyện của bạn. Chúng nằm trên điện thoại này, được mã hóa khi lưu trữ.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Không tài khoản, không số điện thoại, không máy chủ trung tâm lưu các cuộc trò chuyện của bạn. Chúng nằm trên máy tính này, được mã hóa khi lưu trữ.';

  @override
  String get whyKryfoNothingLeaks => 'Không gì bị lộ';

  @override
  String get whyKryfoNoReceiptsTyping => 'Không có thông báo đã đọc, không tải danh bạ lên. Việc bạn đang nhập chỉ người bạn đang nhắn mới thấy, đi thẳng qua Tor, không bao giờ qua máy chủ. Hầu hết ứng dụng để lộ siêu dữ liệu. Kryfo được làm để không như vậy.';

  @override
  String get whyKryfoVerifyItIsReally => 'Xác minh đúng là họ';

  @override
  String get whyKryfoCompareASafetyNumber => 'So sánh số an toàn trực tiếp hoặc qua một kênh bạn tin tưởng, để biết chắc không ai đang mạo danh liên hệ của bạn.';

  @override
  String get whyKryfoTheHonestPart => 'Phần nói thật';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo đang ở giai đoạn alpha và chưa được kiểm định. Mật mã là thật nhưng chưa chuyên gia bên ngoài nào kiểm tra, nên đừng dựa vào nó khi sự an toàn của bạn phụ thuộc vào đó.';

  @override
  String get cleanerLocation => 'Vị trí';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'đã bị Android xóa trắng';

  @override
  String get cleanerPhoneModel => 'Mẫu điện thoại';

  @override
  String get cleanerTimeTaken => 'Thời điểm chụp';

  @override
  String get cleanerSerialNumber => 'Số sê-ri';

  @override
  String get cleanerOwnerName => 'Tên chủ sở hữu';

  @override
  String get cleanerHiddenThumbnail => 'Ảnh thu nhỏ ẩn';

  @override
  String get cleanerContentCredentials => 'Thông tin xác thực nội dung';

  @override
  String get cleanerHdrLayer => 'Lớp HDR';

  @override
  String get cleanerDataAfterThePicture => 'Dữ liệu sau phần ảnh';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trường khác',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Bốn từ ngẫu nhiên tốt hơn một từ khéo léo.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quá ngắn. Ít nhất $countString ký tự.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Yếu. Ai có được tệp đều có thể đoán nhanh tùy thích.';

  @override
  String get lockWordsFairLongerIsStronger => 'Tạm được. Càng dài càng mạnh.';

  @override
  String get lockWordsStrongFourRandomWords => 'Mạnh. Bốn từ ngẫu nhiên tốt hơn một từ khéo léo.';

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
      other: '$countString mét',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Xa mọi thị trấn';

  @override
  String photoStoryNear(Object where) {
    return 'Gần $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'Cách $where khoảng $near km';
  }

  @override
  String photoStoryS(Object s) {
    return '$s s';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s s';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfo không đọc được loại này.';

  @override
  String get photoStorySoItWillNot => 'Nên sẽ không đoán mò.';

  @override
  String get photoStoryThisFileIsDamaged => 'Tệp này bị hỏng hoặc bị cắt cụt.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo không đọc được đến cuối tệp.';

  @override
  String get photoStoryWhereItWasRecorded => 'Nơi quay';

  @override
  String get photoStoryWhereItWasTaken => 'Nơi chụp';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Vị trí: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Độ cao so với mực nước biển: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Vị trí bị Android ẩn đi';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android xóa trắng thông tin này khi ảnh được chọn theo cách này. Chia sẻ ảnh vào Kryfo từ thư viện ảnh thường giữ lại được. Ảnh trong thư viện của bạn có thể vẫn còn thông tin này.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Vị trí: đã bị Android xóa trắng trước khi Kryfo thấy';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Thiết bị chụp';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Điện thoại hoặc máy ảnh: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Thời điểm quay';

  @override
  String get photoStoryToTheSecondWith => 'Đến từng giây, kèm múi giờ';

  @override
  String get photoStoryToTheSecond => 'Đến từng giây';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Thời gian: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Ống kính';

  @override
  String photoStoryLens2(Object lens) {
    return 'Ống kính: $lens';
  }

  @override
  String get photoStorySoftware => 'Phần mềm';

  @override
  String photoStorySoftware2(Object software) {
    return 'Phần mềm: $software';
  }

  @override
  String get photoStorySerialNumber => 'Số sê-ri';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Số sê-ri: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Tên chủ sở hữu';

  @override
  String photoStoryOwner(Object r) {
    return 'Chủ sở hữu: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Ảnh thu nhỏ ẩn';

  @override
  String get photoStoryASmallCopyOf => 'Một bản nhỏ của ảnh nằm trong tệp. Nó có thể cho thấy phần đã bị cắt đi';

  @override
  String get photoStoryMakerNotes => 'Ghi chú của hãng';

  @override
  String get photoStoryMakerNotesABlock => 'Ghi chú của hãng: một khối dữ liệu chỉ hãng sản xuất đọc được';

  @override
  String get photoStoryEditingHistory => 'Lịch sử chỉnh sửa';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: lịch sử chỉnh sửa và thẻ';

  @override
  String get photoStoryCaptions => 'Chú thích';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: chú thích và ghi công';

  @override
  String get photoStoryComment => 'Nhận xét';

  @override
  String get photoStoryAWrittenComment => 'Một lời nhận xét';

  @override
  String get photoStoryContentCredentials => 'Thông tin xác thực nội dung';

  @override
  String get photoStorySecondPicture => 'Ảnh thứ hai';

  @override
  String get photoStoryASecondPictureInside => 'Một ảnh thứ hai nằm trong tệp';

  @override
  String get photoStoryMotionVideo => 'Video chuyển động';

  @override
  String get photoStoryAShortVideoInside => 'Một đoạn video ngắn nằm trong tệp';

  @override
  String get photoStorySaveTime => 'Thời điểm lưu';

  @override
  String get photoStoryTheTimeItWas => 'Thời điểm tệp được lưu lần cuối';

  @override
  String get photoStoryTimeStamps => 'Dấu thời gian';

  @override
  String get photoStoryCreationTimeStamps => 'Dấu thời gian tạo';

  @override
  String get photoStoryDataAfterThePicture => 'Dữ liệu sau phần ảnh';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dữ liệu sau phần cuối ảnh: $countString byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Trường văn bản: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Thẻ video: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Ngoài ra: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thiết lập máy ảnh (đèn flash, lấy nét, phơi sáng)',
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
      other: '$countString trường nữa',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Thiết lập máy ảnh';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Chính xác trong khoảng $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Đủ để tìm đến tận cửa.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Đủ để tìm ra con phố.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Đủ để tìm ra khu vực.';

  @override
  String get photoStoryItKnowsWhereYou => 'Nó biết bạn đã ở đâu.';

  @override
  String get photoStoryDownToTheBuilding => 'Chính xác đến từng tòa nhà.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android đã ẩn vị trí.';

  @override
  String get photoStoryTheOriginalMayStill => 'Bản gốc có thể vẫn còn chứa vị trí.';

  @override
  String get photoStoryNoLocationInThis => 'Ảnh này không có vị trí.';

  @override
  String get photoStoryItStillSaysPlenty => 'Nó vẫn nói lên khá nhiều.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Ảnh này không biết gì cả.';

  @override
  String get photoStoryNothingToRemove => 'Không có gì để gỡ bỏ.';

  @override
  String get qrPayloadOpensALink => 'MỞ MỘT LIÊN KẾT';

  @override
  String qrPayloadOpens(Object host) {
    return 'MỞ $host';
  }

  @override
  String get qrPayloadShowsANote => 'HIỆN MỘT GHI CHÚ';

  @override
  String get qrPayloadScanToJoin => 'QUÉT ĐỂ KẾT NỐI';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'QUÉT ĐỂ KẾT NỐI · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Tên mạng dài tối đa 32 ký tự.';

  @override
  String get qrPayloadAWiFiPassword => 'Mật khẩu Wi-Fi phải có ít nhất 8 ký tự.';

  @override
  String get qrPayloadSavesAContact => 'LƯU MỘT LIÊN HỆ';

  @override
  String get qrPayloadWritesAnEmail => 'SOẠN MỘT EMAIL';

  @override
  String get qrPayloadThatDoesNotLook => 'Đó không giống địa chỉ email.';

  @override
  String get qrPayloadCallsANumber => 'GỌI MỘT SỐ';

  @override
  String get qrPayloadWritesAText => 'SOẠN MỘT TIN NHẮN';

  @override
  String get qrPayloadOpensAMap => 'MỞ BẢN ĐỒ';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Vĩ độ từ -90 đến 90, kinh độ từ -180 đến 180.';

  @override
  String get qrPayloadPayThisAddress => 'TRẢ TIỀN CHO ĐỊA CHỈ NÀY';

  @override
  String get qrPayloadABitcoinAddressIs => 'Địa chỉ bitcoin chỉ gồm chữ cái và chữ số.';

  @override
  String get qrPayloadTheAmountIsIn => 'Số tiền tính bằng BTC, tối đa 8 chữ số thập phân.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names và $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString người khác',
    );
    return '$names, $names2 và $_temp0 mà bạn biết';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Được bảo chứng bởi $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Do $vouchNames giới thiệu';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Việc này sẽ chia sẻ địa chỉ của $a với $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo không khởi động được';

  @override
  String get bootFailedThisIsAFault => 'Đây là lỗi trên thiết bị này, không phải do mạng. Tor không liên quan.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Kho khóa của điện thoại không phản hồi. Đóng rồi mở lại Kryfo thường sẽ khắc phục được.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'Kho khóa của máy tính này không phản hồi. Đóng rồi mở lại Kryfo thường sẽ khắc phục được.';

  @override
  String get bootFailedCloseAndReopen => 'Đóng và mở lại Kryfo';

  @override
  String get bootFailedStillStuck => 'Nếu thử lại vẫn không được';

  @override
  String get bootFailedRestoreBackup => 'Khôi phục bản sao lưu';

  @override
  String get bootFailedStartFresh => 'Bắt đầu lại từ đầu';

  @override
  String get bootFailedStartFreshTitle => 'Bắt đầu lại từ đầu?';

  @override
  String get bootFailedStartFreshLine => 'Thao tác này xóa sạch mọi thứ Kryfo lưu trên điện thoại này: cuộc trò chuyện, liên hệ, tệp phương tiện, cuộc trò chuyện ẩn và ba từ của bạn. Tệp sao lưu lưu ở nơi khác không bị ảnh hưởng.';

  @override
  String get bootFailedStartFreshLineDesk => 'Thao tác này xóa sạch mọi thứ Kryfo lưu trên máy tính này: cuộc trò chuyện, liên hệ, tệp phương tiện, cuộc trò chuyện ẩn và ba từ của bạn. Tệp sao lưu lưu ở nơi khác không bị ảnh hưởng.';

  @override
  String get bootFailedStartFreshNext => 'Tiếp tục';

  @override
  String get bootFailedStartFreshSure => 'Xóa sạch mọi thứ trên điện thoại này?';

  @override
  String get bootFailedStartFreshSureDesk => 'Xóa sạch mọi thứ trên máy tính này?';

  @override
  String get bootFailedStartFreshSureLine => 'Không thể hoàn tác. Kryfo sẽ đóng và mở lại như mới cài đặt.';

  @override
  String get bootFailedStartFreshYes => 'Xóa sạch và bắt đầu lại';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Kryfo không đọc được liên kết đó';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Thêm $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Đây là lời mời trò chuyện với $who. Chỉ thêm họ nếu bạn biết liên kết này đến từ đâu.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Thêm họ';

  @override
  String get kryfoLinkTextNotNow => 'Để sau';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'Bạn đã có $who rồi';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Bạn đặt tên $who cho một người trong các cuộc trò chuyện. Liên kết này là của người khác. Chỉ thêm nếu bạn biết nó đến từ đâu.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Tham gia $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Liên kết Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Thêm $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Phòng tạm';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Phòng này đã đóng';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Đóng sau $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Đóng sau $time · tối đa $capString người',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Tham gia';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Bạn tham gia bằng một khóa tạo riêng cho phòng này. Không ai trong phòng thấy ba từ của bạn.';

  @override
  String get linkStubFetchedOverTorBy => 'Tải qua Tor · bởi thiết bị của bạn';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tải qua Tor · bởi thiết bị của họ';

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
  String get mediaBubblesFile => 'TỆP';

  @override
  String get mediaBubblesAudioUnavailable => 'Âm thanh không khả dụng';

  @override
  String get mediaBubblesHidden => 'Đã ẩn';

  @override
  String get mediaBubblesPlaying => 'Đang phát';

  @override
  String get mediaBubblesSendPhoto => 'Gửi ảnh';

  @override
  String get mediaBubblesAddACaption => 'Thêm chú thích…';

  @override
  String get motionStandby => 'CHỜ';

  @override
  String get motionConnecting => 'ĐANG KẾT NỐI';

  @override
  String get motionBuilding => 'ĐANG DỰNG';

  @override
  String get motionPublishing => 'ĐANG CÔNG BỐ';

  @override
  String get motionReady => 'SẴN SÀNG';

  @override
  String get motionPreparingToConnect => 'Đang chuẩn bị kết nối';

  @override
  String get motionFindingAPrivatePath => 'Đang tìm đường riêng tư';

  @override
  String get motionCarvingThePath => 'Đang mở đường';

  @override
  String get motionAnnouncingYourArrival => 'Đang báo bạn đã đến';

  @override
  String get motionYouReAnonymous => 'Bạn đang ẩn danh';

  @override
  String get motionReadyToChat => 'Sẵn sàng trò chuyện';

  @override
  String get motionTorIsStartingIn => 'Tor đang khởi động ở chế độ nền. Biểu đồ này sẽ sáng lên khi kết nối hình thành.';

  @override
  String get motionMakingAFreshRoute => 'Đang tạo một tuyến đường mới qua các relay ẩn danh.';

  @override
  String get motionBouncingThroughRelaysSo => 'Đi vòng qua các relay để không ai lần ngược được về bạn.';

  @override
  String get motionTellingTheNetworkYou => 'Đang báo với mạng rằng bạn trực tuyến, mà không tiết lộ bạn ở đâu.';

  @override
  String get motionYourIpIsHidden => 'IP của bạn được ẩn. Chỉ những người có Kryfo của bạn mới liên lạc được với bạn.';

  @override
  String get motionAddressFinishing => 'Tin nhắn đã có thể đi qua Tor. Địa chỉ riêng của bạn đang hoàn tất ở chế độ nền.';

  @override
  String get motionBuilding2 => 'đang dựng';

  @override
  String get motionOpen => 'mở';

  @override
  String get motionLive => 'hoạt động';

  @override
  String motionCircuit(Object circuit) {
    return 'Mạch · *$circuit*';
  }

  @override
  String get motionDelivered => 'Đã nhận';

  @override
  String get motionSent => 'Đã gửi';

  @override
  String get motion1Hop => '1 chặng';

  @override
  String get motion3Hops => '3 chặng';

  @override
  String get movedStripThisKryfoHasMoved => 'Kryfo này đã chuyển sang thiết bị khác. Không gì gửi từ đây đến được với ai.';

  @override
  String get navBarChats => 'Trò chuyện';

  @override
  String get navBarTools => 'Công cụ';

  @override
  String get navBarSupport => 'Ủng hộ';

  @override
  String get navBarMe => 'Tôi';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Đang chuẩn bị lời mời của bạn';

  @override
  String get pairCodePanelYourInviteIsNot => 'Lời mời của bạn chưa sẵn sàng';

  @override
  String get pairCodePanelWorking => 'Đang xử lý';

  @override
  String get pairCodePanelBurned => 'Mã đó đã hết hạn. Tạo mã mới khi họ sẵn sàng.';

  @override
  String get pairCodePanelCodeCopied => 'Đã sao chép mã';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Tự hủy sau $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'Họ chạm Thêm, chọn Mã, rồi nhập các số này.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Tin nhắn đã ghim · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Tin nhắn đã ghim';

  @override
  String get pinsPhoto => 'Ảnh';

  @override
  String get pinsVoiceMessage => 'Tin nhắn thoại';

  @override
  String get pinsMessage => 'Tin nhắn';

  @override
  String pinsToday(Object hm) {
    return 'Hôm nay · $hm';
  }

  @override
  String get pinsPinned => 'Đã ghim';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength trên $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Chưa có gì được ghim ở đây. Nhấn giữ một tin nhắn và chọn Ghim, tin nhắn sẽ nằm ở đây cho mọi người trong cuộc trò chuyện.';

  @override
  String get pinsJump => 'Đi tới';

  @override
  String get pinsUnpin => 'Bỏ ghim';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · tải qua Tor';
  }

  @override
  String get previewStripDropThePreview => 'Bỏ xem trước';

  @override
  String get previewStripAddPreview => 'Thêm xem trước';

  @override
  String get previewStripFetchingOverTor => 'Đang tải qua Tor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Không lối tắt, không dấu vết';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'Mạng lưới giữ riêng tư cho bạn đang khởi động';

  @override
  String get torBootSplashMadeOnThisPhone => 'Được tạo trên điện thoại này. Không có gì được gửi đi đâu cả.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Được tạo trên máy tính này. Không có gì được gửi đi đâu cả.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'Lần mở đầu tiên mất một lúc · chỉ khi khởi động';

  @override
  String get torBootSplashTakingLonger => 'Việc này lâu hơn bình thường';

  @override
  String get torBootSplashHopEntry => 'Vào';

  @override
  String get torBootSplashHopMiddle => 'Giữa';

  @override
  String get torBootSplashHopExit => 'Ra';

  @override
  String get videoBubbleNothingHereOpensThat => 'Không có gì ở đây mở được tệp đó · chuyển sang chia sẻ';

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
  String get notificationsChannelName => 'Tin nhắn';

  @override
  String get cameraClose => 'Đóng';

  @override
  String get cameraFlash => 'Đèn flash';

  @override
  String get cameraPhoto => 'Ảnh';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Chụp lại';

  @override
  String get seenIntroductions => 'Lời giới thiệu';

  @override
  String get donateAddress => 'Địa chỉ';

  @override
  String get donateCopy => 'Sao chép';

  @override
  String get donateDone => 'Xong';

  @override
  String get donateTierSupporter => 'Người ủng hộ';

  @override
  String get donateTierPatron => 'Nhà bảo trợ';

  @override
  String get donateTierGuardian => 'Người bảo hộ';

  @override
  String get chatBlock => 'Chặn';

  @override
  String get chatDecline => 'Từ chối';

  @override
  String get chatAccept => 'Chấp nhận';

  @override
  String get bridgesConnecting => 'Đang kết nối';

  @override
  String get restoreMade => 'Ngày tạo';

  @override
  String get restoreContacts => 'Liên hệ';

  @override
  String get restoreMessages => 'Tin nhắn';

  @override
  String get restoreAttachments => 'Tệp đính kèm';

  @override
  String get restoreHiddenChats => 'Trò chuyện ẩn';

  @override
  String get restoreHiddenFollow => 'Trò chuyện ẩn của bạn, với mã PIN trò chuyện ẩn mới mà bạn sẽ chọn ở bước cuối.';

  @override
  String get restoreChooseHiddenPin => 'Bản sao lưu này có trò chuyện ẩn. Hãy chọn mã PIN trò chuyện ẩn cho chúng.';

  @override
  String get restoreHiddenLockFirst => 'Trò chuyện ẩn cần khóa ứng dụng, nên trước tiên Kryfo sẽ có mã PIN riêng.';

  @override
  String get profileIdentity => 'Danh tính';

  @override
  String get avatarPickerShape => 'Hình dạng';

  @override
  String get avatarPickerColour => 'Màu';

  @override
  String get avatarPickerTurn => 'Xoay';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString trên $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Chữ cái đầu của bạn';

  @override
  String get transportStatus => 'Trạng thái';

  @override
  String get transportBootstrap => 'Khởi tạo';

  @override
  String get transportNetwork => 'Mạng';

  @override
  String get transportConnectivity => 'Kết nối';

  @override
  String get transportRelays => 'Relay';

  @override
  String get transportTraffic => 'Lưu lượng';

  @override
  String get transportContacts => 'Liên hệ';

  @override
  String get transportKnown => 'Đã biết';

  @override
  String get transportListening => 'Đang nghe';

  @override
  String get transportMemory => 'Bộ nhớ';

  @override
  String get settingsConnected => 'Đã kết nối';

  @override
  String get settingsOn => 'Bật';

  @override
  String get settingsOff => 'Tắt';

  @override
  String get settingsPaused => 'Đã tạm dừng';

  @override
  String get settingsCoverFast => 'Tạm dừng ở chế độ nhanh';

  @override
  String get settingsCoverAlwaysOn => 'Cần chế độ Luôn bật';

  @override
  String get settingsCoverSaver => 'Tạm dừng khi bật Tiết kiệm dữ liệu';

  @override
  String get settingsCoverPush => 'Tạm dừng một lúc sau push';

  @override
  String get settingsCoverOffline => 'Tạm dừng khi ngoại tuyến';

  @override
  String get settingsCoverStarting => 'Khởi động…';

  @override
  String get settingsCoverStartingLine => 'Đang chờ máy chủ của chúng tôi sẵn sàng';

  @override
  String get coverInfoLabel => 'Giới thiệu lưu lượng tin nhắn trống nhẹ';

  @override
  String get coverInfoBody => 'Gửi các tin nhắn trống nhỏ vào hộp thư của chính bạn khi bạn đang dùng Kryfo, để tin nhắn thật của bạn khó bị nhận ra hơn.';

  @override
  String get coverInfoRunsWhen => 'Chạy khi:';

  @override
  String get coverInfoPrivate => 'Chế độ Riêng tư đang bật';

  @override
  String get coverInfoSaverOff => 'Tiết kiệm dữ liệu đang tắt';

  @override
  String get coverInfoOpen => 'Kryfo đang mở (hoặc ở khay hệ thống trên PC)';

  @override
  String get coverInfoGotIt => 'Đã hiểu';

  @override
  String get coverInfoMet => 'Có';

  @override
  String get coverInfoNotMet => 'Chưa';

  @override
  String get settingsNotifications => 'Thông báo';

  @override
  String get settingsPrivacy => 'Quyền riêng tư';

  @override
  String get settingsSecurity => 'Bảo mật';

  @override
  String get settingsBackup => 'Sao lưu';

  @override
  String get settingsProtectBackup => 'Sao lưu';

  @override
  String get settingsBackupNotYet => 'Chưa có';

  @override
  String get settingsBackupToday => 'Hôm nay';

  @override
  String get settingsBackupYesterday => 'Hôm qua';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày trước',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Giọng nói';

  @override
  String get settingsAbout => 'Giới thiệu';

  @override
  String get wallpaperGradients => 'Chuyển màu';

  @override
  String get wallpaperPatterns => 'Họa tiết';

  @override
  String get wallpaperMoods => 'Tâm trạng';

  @override
  String get confirmSheetKeep => 'Giữ';

  @override
  String get confirmSheetSave => 'Lưu';

  @override
  String get confirmSheetCancel => 'Hủy';

  @override
  String get bridgesFoundAVolunteer => 'Đã tìm được tình nguyện viên, đang kết nối';

  @override
  String get bridgesScanABridgeCode => 'Quét mã cầu nối';

  @override
  String get settingsBridgesForNetworksThat => 'Cầu nối, dành cho mạng chặn Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Không liên lạc được với Dự án Tor';

  @override
  String get torBootSplashConnect => 'Kết nối';

  @override
  String get bridgesOffline => 'Ngoại tuyến';

  @override
  String get bridgesNothingGotThrough => 'Không cách nào kết nối được';

  @override
  String get bridgesPasteABridge => 'Dán cầu nối';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo có thể xin Dự án Tor một cầu nối để vượt qua việc chặn.';

  @override
  String get bridgesNotNeededRightNow => 'Hiện chưa cần';

  @override
  String get bridgesBuiltInBridges => 'Cầu nối có sẵn';

  @override
  String get bridgesKryfoCanGetAround => 'Giờ Kryfo có thể vượt qua việc chặn Tor';

  @override
  String get bridgesThatSNotABridge => 'Đây không phải dòng cầu nối';

  @override
  String get transportBridgeError => 'Lỗi gần nhất';

  @override
  String get bridgesDirect => 'Trực tiếp';

  @override
  String get bridgesAskingTheTorProject => 'Đang hỏi Dự án Tor cách nào dùng được ở đây…';

  @override
  String get bridgesNoneOfTheseAre => 'Không dòng nào ở đây là cầu nối mà Kryfo hiểu được.';

  @override
  String get bridgesAutomatic => 'Tự động';

  @override
  String get bridgesStraightToTor => 'Thẳng tới Tor, không cần cầu nối';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo sẽ kết nối ngay khi bạn có mạng trở lại.';

  @override
  String get bridgesMore => 'Thêm';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Đang thử cách khác… ($attempt/$attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Đang tìm tình nguyện viên';

  @override
  String get bridgesFastestWhereTorIsnt => 'Nhanh nhất khi Tor không bị chặn. Kryfo không bao giờ kết nối bên ngoài Tor.';

  @override
  String get transportBridgePhase => 'Giai đoạn';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Đang nghỉ giữa các lần kiểm tra';

  @override
  String get bridgesThroughABridge => 'Qua cầu nối';

  @override
  String get bridgesAskingForAFreshBridge => 'Đang xin Dự án Tor một cầu nối mới';

  @override
  String get bridgesBuiltIn => 'có sẵn';

  @override
  String get bridgesPasteOrScanALineDesk => 'Dán một dòng từ Dự án Tor hoặc từ người bạn tin tưởng.';

  @override
  String get bridgesDetails => 'Chi tiết';

  @override
  String get transportBridgeMode => 'Cầu nối';

  @override
  String get bridgesYourBridgeCouldNot => 'Cầu nối của bạn không khởi động được';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo sẽ ngoại tuyến thay vì kết nối mà không có nó.';

  @override
  String get bridgesSignInToThisWifi => 'Đăng nhập Wi-Fi này';

  @override
  String get bridgesThisNetworkWantsA => 'Mạng này cần đăng nhập trước. Khi bạn đã vào được, Kryfo sẽ kết nối.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Mạng này cần đăng nhập trước. Hãy đăng nhập từ trình duyệt, hoặc kiểm tra kết nối mạng của máy tính. Khi bạn đã vào được, Kryfo sẽ kết nối.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Đang chờ đăng nhập Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Mở cài đặt Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Đang dùng cầu nối có sẵn';

  @override
  String get bridgesUsingSnowflake => 'Đang dùng Snowflake';

  @override
  String get bridgesUsingTorProject => 'Đang dùng cầu nối từ Dự án Tor';

  @override
  String get bridgesBridgeRemoved => 'Đã gỡ cầu nối';

  @override
  String get bridgesUndo => 'Hoàn tác';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Gỡ cầu nối $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Bật tự động';

  @override
  String get bridgesPasteABridgeLine => 'Dán một dòng cầu nối';

  @override
  String get bridgesInUse => 'Đang dùng';

  @override
  String get bridgesPasteTheLineThey => 'Dán một dòng cầu nối, hoặc quét mã của nó. Hãy lấy dòng từ Dự án Tor hoặc từ người bạn quen.';

  @override
  String get bridgesYouReOnAMode => 'Chế độ của bạn không dùng Tor. Các lựa chọn này sẽ áp dụng khi bạn chuyển lại.';

  @override
  String get bridgesPasteOrScanALine => 'Dán hoặc quét một dòng từ Dự án Tor hoặc từ người bạn tin tưởng.';

  @override
  String get bridgesNothingYet => 'Chưa có';

  @override
  String get torBootSplashIfTorIsBlocked => 'Nếu ở nơi bạn đang ở Tor bị chặn hoặc bị theo dõi, Kryfo có thể khởi động qua một cầu nối.';

  @override
  String get bridgesScanACode => 'Quét mã';

  @override
  String get bridgesSwitchToAutomatic => 'Chuyển sang tự động';

  @override
  String get bridgesClockWrong => 'Ngày hoặc giờ trên điện thoại có vẻ không đúng';

  @override
  String get bridgesClockWrongDesk => 'Ngày hoặc giờ trên máy tính có vẻ không đúng';

  @override
  String get bridgesClockWrongFix => 'Hãy sửa lại trong cài đặt của điện thoại.';

  @override
  String get bridgesClockWrongFixDesk => 'Hãy sửa lại trong cài đặt của máy tính.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor bị chặn hoặc bị theo dõi ở đây';

  @override
  String get torBootSplashStartThroughABridge => 'Khởi động qua cầu nối';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Ở đây Kryfo không bao giờ thử kết nối Tor trực tiếp. Kryfo tự tìm một cầu nối hoạt động được, hoặc bạn có thể chọn cầu nối của mình ở bước tiếp theo.';

  @override
  String get bridgesTryingAnotherWay => 'Đang thử cách khác…';

  @override
  String get bridgesFindingAWayIn => 'Đang tìm cách kết nối…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Đi qua máy tính của một tình nguyện viên. Khó bị chặn, nhưng khởi động chậm.';

  @override
  String get bridgesTorSeemsBlocked => 'Có vẻ Tor bị chặn trên mạng này';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor bị chặn trên mạng này';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo không đọc được $countString dòng trong số này',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, không cầu nối';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo tự tìm cách dùng được ở nơi bạn đang ở.';

  @override
  String get bridgesTorVpnLine => 'Bên trong VPN Tor như Orbot, Kryfo bắt đầu bằng cầu nối.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Cầu nối này không kết nối được';

  @override
  String get bridgesBridgesTheTorProject => 'Các cầu nối Dự án Tor đã đưa cho bạn trước đây.';

  @override
  String get bridgesConnectingDots => 'Đang kết nối…';

  @override
  String get bridgesNotNow => 'Để sau';

  @override
  String get bridgesObfs4BridgesThatCome => 'Cầu nối đi kèm Kryfo (obfs4). Thử nhanh, nhưng hay bị chặn.';

  @override
  String get bridgesYourNetworkMayBe => 'Mạng của bạn có thể bị hạn chế';

  @override
  String get bridgesCheckingForMessages => 'Đang kiểm tra tin nhắn…';

  @override
  String get bridgesSavedLines => 'Dòng đã lưu';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Dán một dòng cầu nối. Hãy lấy dòng từ Dự án Tor hoặc từ người bạn quen.';

  @override
  String get bridgesPastedLower => 'đã dán';

  @override
  String get bridgesAlmostThere => 'Sắp xong rồi';

  @override
  String get bridgesUseThisBridge => 'Dùng cầu nối này';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dùng $countString cầu nối này',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Phương thức';

  @override
  String get bridgesPointAtTheBridge => 'Hướng camera vào mã QR của cầu nối';

  @override
  String get bridgesConnectingThroughYourBridge => 'Đang kết nối qua cầu nối của bạn…';

  @override
  String get bridgesThisLineIsTooLong => 'Dòng này quá dài để Tor dùng được.';

  @override
  String get bridgesAutomaticFindsAWay => 'Chế độ Tự động tự tìm đường khi Tor bị chặn. Để tìm cầu nối, Kryfo có thể hỏi Dự án Tor, nếu bạn đồng ý.';

  @override
  String get bridgesFromTheTorProjectLower => 'từ Dự án Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'Cầu nối có thể ngừng hoạt động mà không báo trước. Chế độ Tự động có thể tìm cách khác.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Khi Tor bị chặn, chế độ Tự động sẽ hỏi Dự án Tor cách nào dùng được ở nước bạn.';

  @override
  String get bridgesPlainAdvice => 'Kryfo tự động chọn cầu nối. Snowflake và WebTunnel hoạt động ở hầu hết mọi nơi. Nếu một cầu nối không kết nối được, hãy thử cái khác, lấy một cầu nối riêng từ Dự án Tor, hoặc xin bạn bè một dòng cầu nối.';

  @override
  String get bridgesPrivateHint => 'Không tự kết nối được? Hãy lấy một cầu nối riêng từ Dự án Tor, rồi dán vào bên dưới.';

  @override
  String get bridgesPrivateWebsite => 'Trang web';

  @override
  String get bridgesPrivateEmail => 'Thư điện tử';

  @override
  String get bridgesPrivateEmailFrom => 'Gửi từ Gmail hoặc Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Sao chép $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return 'Đã sao chép $what';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Mở $what';
  }

  @override
  String get bridgesWatchedTitle => 'Mạng của tôi bị theo dõi';

  @override
  String get bridgesWatchedLine => 'Kryfo không bao giờ thử Tor khi không có cầu nối.';

  @override
  String get bridgesWatchedFastCost => 'Mạng của bạn có thể thấy bạn dùng Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Mạng của bạn có thể thấy bạn dùng Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Đã chuyển sang Tự động, nên Tor luôn bắt đầu qua cầu nối';

  @override
  String get bridgesAskTorProject => 'Hỏi Dự án Tor';

  @override
  String get bridgesTooLongForTor => 'Quá dài để Tor dùng được';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo không dùng được dòng này';

  @override
  String get bridgesTryAutomatic => 'Thử tự động';

  @override
  String get bridgesNoInternet => 'Không có internet';

  @override
  String get bridgesConnection => 'Kết nối';

  @override
  String get bridgesGetABridge => 'Lấy cầu nối';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageMatchPhone => 'Theo điện thoại';

  @override
  String get languageMatchPhoneDesk => 'Theo hệ thống';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Theo điện thoại ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Theo hệ thống ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo sẽ hiển thị lại bằng ngôn ngữ mới và mở ở màn hình trò chuyện.';

  @override
  String languageButton(Object language) {
    return 'Ngôn ngữ: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo đang bật';

  @override
  String get androidServiceText => 'Đường truyền được mã hóa của bạn luôn mở để tin nhắn đến được';

  @override
  String get androidChannelName => 'Duy trì kết nối';

  @override
  String get androidChannelDescription => 'Giữ Kryfo kết nối để tin nhắn được mã hóa vẫn đến khi ứng dụng đang đóng. Tắt mục này sẽ dừng việc nhận tin.';

  @override
  String get videoViewerPlay => 'Phát';

  @override
  String get videoViewerPause => 'Tạm dừng';

  @override
  String get videoViewerPlayAgain => 'Phát lại';

  @override
  String get videoViewerCannotPlay => 'Điện thoại này không phát được video này ở đây.';

  @override
  String get videoViewerCannotPlayDesk => 'Máy tính này không phát được video này ở đây.';

  @override
  String get videoViewerOpenElsewhere => 'Mở bằng ứng dụng khác';

  @override
  String get photoKnowsLookedFor => 'Đã tìm';

  @override
  String get photoKnowsNotInIt => 'Không có';

  @override
  String get languageNameEn => 'Tiếng Anh';

  @override
  String get languageNameDe => 'Tiếng Đức';

  @override
  String get languageNameFr => 'Tiếng Pháp';

  @override
  String get languageNameEs => 'Tiếng Tây Ban Nha';

  @override
  String get languageNamePt => 'Tiếng Bồ Đào Nha (Brazil)';

  @override
  String get languageNameIt => 'Tiếng Ý';

  @override
  String get languageNameRu => 'Tiếng Nga';

  @override
  String get languageNameUk => 'Tiếng Ukraina';

  @override
  String get languageNameTr => 'Tiếng Thổ Nhĩ Kỳ';

  @override
  String get languageNameZh => 'Tiếng Trung (Giản thể)';

  @override
  String get languageNameZhHant => 'Tiếng Trung (Phồn thể)';

  @override
  String get languageNameVi => 'Tiếng Việt';

  @override
  String get languageNameId => 'Tiếng Indonesia';

  @override
  String get languageNameFa => 'Tiếng Ba Tư';

  @override
  String get languageNameAr => 'Tiếng Ả Rập';

  @override
  String get languageNameHi => 'Tiếng Hindi';

  @override
  String get languageNamePl => 'Tiếng Ba Lan';

  @override
  String get languageNameJa => 'Tiếng Nhật';

  @override
  String get languageNameKo => 'Tiếng Hàn';

  @override
  String get languageNameBn => 'Tiếng Bengal';

  @override
  String get languageNameMy => 'Tiếng Miến Điện';

  @override
  String get languageNameUr => 'Tiếng Urdu';

  @override
  String get languageNameAm => 'Tiếng Amharic';

  @override
  String get languageLaterLine => 'Bạn có thể đổi bất cứ lúc nào trong cài đặt.';

  @override
  String get plusAdd => 'Thêm vào cuộc trò chuyện';

  @override
  String get plusPhotos => 'Ảnh và video';

  @override
  String get plusFile => 'Tệp';

  @override
  String get plusIntroduce => 'Giới thiệu ai đó';

  @override
  String get plusSendFile => 'Gửi tệp';

  @override
  String get pollAttach => 'Bình chọn';

  @override
  String get pollNewTitle => 'Cuộc bình chọn mới';

  @override
  String get pollQuestionHint => 'Hỏi nhóm một điều gì đó';

  @override
  String get pollOptionsLabel => 'Các lựa chọn';

  @override
  String pollOptionHint(Object n) {
    return 'Lựa chọn $n';
  }

  @override
  String get pollAddOption => 'Thêm lựa chọn';

  @override
  String get pollMaxLine => 'Tối đa mười hai lựa chọn.';

  @override
  String get pollMultiple => 'Nhiều câu trả lời';

  @override
  String get pollMultipleLine => 'Mọi người có thể chọn nhiều hơn một.';

  @override
  String get pollSend => 'Gửi bình chọn';

  @override
  String get pollKind => 'Bình chọn';

  @override
  String get pollKindMulti => 'Bình chọn · nhiều câu trả lời';

  @override
  String get pollKindClosed => 'Kết quả cuối cùng';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phiếu',
      zero: 'Chưa có phiếu nào',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Bình chọn';

  @override
  String get pollTakeBack => 'Rút lại phiếu của tôi';

  @override
  String get pollClose => 'Kết thúc bình chọn';

  @override
  String get pollCloseTitle => 'Kết thúc cuộc bình chọn này?';

  @override
  String get pollCloseLine => 'Mọi người sẽ thấy kết quả cuối cùng và không ai có thể bình chọn nữa.';

  @override
  String get pollCloseYes => 'Kết thúc';

  @override
  String pollPreview(Object question) {
    return 'Bình chọn: $question';
  }

  @override
  String get pollWhoVoted => 'Ai đã bình chọn';

  @override
  String get pollNobody => 'Chưa có ai';

  @override
  String get pollYou => 'Bạn';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Chọn một';

  @override
  String get pollPickSeveral => 'Chọn một hoặc nhiều';

  @override
  String get searchHint => 'Tìm trong cuộc trò chuyện và tin nhắn';

  @override
  String get searchFilterAll => 'Tất cả';

  @override
  String get searchFilterPhotos => 'Ảnh';

  @override
  String get searchFilterVideos => 'Video';

  @override
  String get searchFilterFiles => 'Tệp';

  @override
  String get searchFilterLinks => 'Liên kết';

  @override
  String get searchChats => 'Cuộc trò chuyện';

  @override
  String get searchMessages => 'Tin nhắn';

  @override
  String get searchIntroTitle => 'Tìm trong các cuộc trò chuyện';

  @override
  String get searchIntroLine => 'Tên, từ ngữ, ảnh, tệp và liên kết. Việc tìm kiếm diễn ra trên điện thoại này và không gửi gì đi đâu cả.';

  @override
  String get searchIntroLineDesk => 'Tên, từ ngữ, ảnh, tệp và liên kết. Việc tìm kiếm diễn ra trên máy tính này và không gửi gì đi đâu cả.';

  @override
  String get searchNothing => 'Không tìm thấy gì';

  @override
  String get searchNothingLine => 'Thử một từ khác hoặc một bộ lọc khác.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kết quả',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'thêm $count',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Đang thêm các tin nhắn cũ · $share';
  }

  @override
  String get searchClear => 'Xóa';

  @override
  String get handleShowInSearch => 'Hiện tôi trong tìm kiếm';

  @override
  String handleShownAs(Object name) {
    return 'Hiển thị là $name';
  }

  @override
  String get handleNameInSearch => 'Tên trong tìm kiếm';

  @override
  String get handleNameInSearchLine => 'Không bắt buộc. Tên này hiện cạnh tên người dùng của bạn khi có người tìm kiếm. Bất kỳ ai cũng có thể tìm thấy tên người dùng này và nhắn tin cho bạn.';

  @override
  String get handleNameHint => 'Tên của bạn, hoặc để trống';

  @override
  String get handleShowMe => 'Hiện tôi';

  @override
  String get handleSearchOff => 'Bạn đã rời khỏi tìm kiếm';

  @override
  String handleSearchOn(Object handle) {
    return 'Bạn có trong tìm kiếm là @$handle';
  }

  @override
  String get handleRegistryFailed => 'Không liên lạc được với nơi đăng ký.\nHãy thử lại sau một phút.';

  @override
  String get handleStillReaching => 'Vẫn đang liên lạc với nơi đăng ký.\nQua Tor việc này có thể mất một lúc.';

  @override
  String get handleSearchNeedsTor => 'Tìm theo tên người dùng cần Tor. Trong lúc chờ, hãy thêm bằng QR hoặc liên kết.';

  @override
  String get handleNeedsTor => 'Tên người dùng đi qua Tor.\nSẽ dùng được ngay khi Tor kết nối.';

  @override
  String get handleRegistryBusy => 'Nơi đăng ký đang bận.\nHãy thử lại sau một phút.';

  @override
  String get handleRefusedFull => 'Nơi đăng ký từ chối: hiện đã đầy.';

  @override
  String get handleRefusedOlder => 'Nơi đăng ký từ chối: đã có thay đổi mới hơn.\nHãy kiểm tra giờ rồi thử lại.';

  @override
  String get handleRefusedBadInvite => 'Nơi đăng ký từ chối: không đọc được lời mời của bạn.';

  @override
  String get handleRefusedNotYourInvite => 'Nơi đăng ký từ chối: lời mời không đến từ khóa của bạn.';

  @override
  String get handleRefusedUpdate => 'Nơi đăng ký từ chối: phiên bản Kryfo này quá cũ.\nHãy cập nhật Kryfo để dùng tên người dùng.';

  @override
  String get handleRefused => 'Nơi đăng ký từ chối.';

  @override
  String get handleGetABridge => 'Lấy cầu nối';

  @override
  String get handleCheckClock => 'Hãy kiểm tra ngày giờ trên điện thoại rồi thử lại.';

  @override
  String get handleCheckClockDesk => 'Hãy kiểm tra ngày giờ trên máy tính rồi thử lại.';

  @override
  String get searchPeople => 'Mọi người';

  @override
  String searchPeopleAsk(Object query) {
    return 'Tìm “$query” trong các tên người dùng công khai';
  }

  @override
  String get searchPeopleLine => 'Hỏi qua Tor. Nơi đăng ký không lưu lại gì.';

  @override
  String get searchPeopleNone => 'Không có tên người dùng công khai nào khớp';

  @override
  String get searchPeopleOffline => 'Tor chưa sẵn sàng';

  @override
  String get searchPeopleBusy => 'Lúc này có quá nhiều lượt tìm. Hãy thử lại sau giây lát.';

  @override
  String get searchPeopleUnreachable => 'Không liên lạc được với nơi đăng ký';

  @override
  String get peopleVerified => 'Tên người dùng đã xác minh';

  @override
  String get peopleAdd => 'Thêm';

  @override
  String peopleFingerprint(Object fp) {
    return 'Dấu vân tay khóa · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Hãy kiểm tra nó khớp với những gì người kia thấy trong ứng dụng.';

  @override
  String get peopleAdding => 'Đang thêm…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Chưa ai đăng ký $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Tên người dùng này đã có người dùng';

  @override
  String get pinPickDifferent => 'Hãy chọn mã PIN khác';

  @override
  String get lockFingerAfterPin => 'Nhập mã PIN một lần để dùng lại vân tay.';

  @override
  String get lockFingerLockedOut => 'Thử vân tay quá nhiều lần. Hãy dùng mã PIN, hoặc mở khóa điện thoại một lần bằng khóa màn hình của máy để dùng lại vân tay.';

  @override
  String get lockFingerRefused => 'Điện thoại không giữ được mở khóa bằng vân tay cho Kryfo nên tính năng này đã tắt. Mã PIN vẫn dùng được.';

  @override
  String get lockFingerTryAgain => 'Điện thoại đang bận lúc đó. Hãy thử lại bằng vân tay hoặc dùng mã PIN.';

  @override
  String get pinsFingerRefused => 'Điện thoại không cho bật mở khóa bằng vân tay cho Kryfo. Mã PIN vẫn dùng được.';

  @override
  String get pinsAdvanced => 'Bảo vệ nâng cao';

  @override
  String get pinsAdvancedLine => 'Dành cho lúc có người bắt bạn mở khóa điện thoại.';

  @override
  String get pinsAdvancedLineDesk => 'Dành cho lúc có người bắt bạn mở khóa máy tính.';

  @override
  String get pinsWipeLine => 'Nhập ở màn hình khóa, mã này sẽ xóa Kryfo khỏi điện thoại này.';

  @override
  String get pinsWipeLineDesk => 'Nhập ở màn hình khóa, mã này sẽ xóa Kryfo khỏi máy tính này.';

  @override
  String get pinsDecoyPin => 'Mã PIN ngụy trang';

  @override
  String get pinsDecoyLine => 'Mở một Kryfo trống, như vừa mới cài.';

  @override
  String get pinsChangeDecoyPin => 'Đổi mã PIN ngụy trang';

  @override
  String get pinsRemoveTheDecoyPin => 'Gỡ mã PIN ngụy trang?';

  @override
  String get pinsTheDecoyGoes => 'Kryfo trống mà nó mở cũng mất theo.';

  @override
  String get pinsTurnOffWithDecoy => 'Mọi mã PIN đều bị gỡ, kể cả mã ngụy trang, Kryfo của nó và mọi trò chuyện ẩn. Bất kỳ ai cầm điện thoại của bạn đều mở được Kryfo với tư cách là bạn.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Mọi mã PIN đều bị gỡ, kể cả mã ngụy trang, Kryfo của nó và mọi trò chuyện ẩn. Bất kỳ ai ngồi vào máy tính của bạn đều mở được Kryfo với tư cách là bạn.';

  @override
  String get pinsHowThisWorks => 'Cách hoạt động';

  @override
  String get flowEnterYourPin => 'Nhập mã PIN của bạn';

  @override
  String get flowEnterYourPinLine => 'Mã dùng để mở Kryfo.';

  @override
  String get flowWipeTitle => 'Mã PIN xóa sạch';

  @override
  String get flowWipe1 => 'Nhập ở màn hình khóa thay cho mã PIN của bạn, mã này sẽ xóa Kryfo khỏi điện thoại này rồi đóng lại. Với người đang nhìn, ứng dụng chỉ như vừa dừng.';

  @override
  String get flowWipe1Desk => 'Nhập ở màn hình khóa thay cho mã PIN của bạn, mã này sẽ xóa Kryfo khỏi máy tính này rồi đóng lại. Với người đang nhìn, ứng dụng chỉ như vừa dừng.';

  @override
  String get flowWipe2 => 'Mọi cuộc trò chuyện và danh tính của bạn sẽ mất theo, cả phần ngụy trang nếu bạn có.';

  @override
  String get flowWipeChoose => 'Chọn mã PIN xóa sạch';

  @override
  String get flowWipeDone => 'Đã đặt mã PIN xóa sạch';

  @override
  String get flowWipeDoneLine => 'Màn hình khóa không để lộ gì cho thấy nó tồn tại.';

  @override
  String get flowDecoyTitle => 'Mã PIN ngụy trang';

  @override
  String get flowDecoy1 => 'Mở một Kryfo trống, như vừa mới cài.';

  @override
  String get flowDecoyFinger => 'Khi đã đặt mã PIN ngụy trang, ứng dụng này chỉ mở bằng mã PIN của bạn. Nếu phần ngụy trang bật vân tay, ngón tay sẽ mở phần ngụy trang, không bao giờ mở ứng dụng này.';

  @override
  String get flowDecoyDigits => 'Dùng cùng số chữ số với mã PIN của bạn, vì ai đang nhìn cũng có thể đếm các dấu chấm.';

  @override
  String get flowDecoyShade => 'Thông báo đã nằm trong bảng thông báo thì đã bị thấy rồi. Khi phần ngụy trang đang mở, không có thông báo mới nào hiện ra.';

  @override
  String get flowDecoyShadeDesk => 'Thông báo đã hiện trên màn hình thì đã bị thấy rồi. Khi phần ngụy trang đang mở, không có thông báo mới nào hiện ra.';

  @override
  String get flowDecoyChoose => 'Chọn mã PIN ngụy trang';

  @override
  String get flowDecoyDone => 'Đã đặt mã PIN ngụy trang';

  @override
  String get flowDecoyDoneLine => 'Nhập mã này ở màn hình khóa để mở Kryfo trống. Để thoát, chuyển sang ứng dụng khác rồi nhập mã PIN của bạn.';

  @override
  String get flowLaw => 'Ở một số nước, từ chối mở khóa điện thoại hoặc giấu dữ liệu khỏi nhà chức trách tự nó đã là vi phạm. Hãy nắm luật ở nơi bạn đến.';

  @override
  String get flowLawDesk => 'Ở một số nước, từ chối mở khóa thiết bị hoặc giấu dữ liệu khỏi nhà chức trách tự nó đã là vi phạm. Hãy nắm luật ở nơi bạn đến.';

  @override
  String get howWipe => 'Nhập ở màn hình khóa, mã PIN xóa sạch sẽ xóa mọi cuộc trò chuyện, danh tính của bạn và mọi phần ngụy trang, rồi đóng Kryfo. Nó vẫn hoạt động cả khi bàn phím đang bị tạm khóa sau những lần nhập sai.';

  @override
  String get howDecoy => 'Mã PIN ngụy trang mở một Kryfo thứ hai, trống, với ba từ riêng. Tin nhắn gửi đến Kryfo thật của bạn vẫn đến bên dưới, lặng lẽ. Để thoát khỏi phần ngụy trang, chuyển sang ứng dụng khác rồi nhập mã PIN của bạn.';

  @override
  String get flowNotSet => 'Không đặt được. Hãy thử lại.';

  @override
  String get pinsHiddenChats => 'Trò chuyện ẩn';

  @override
  String get pinsHiddenLine => 'Các cuộc trò chuyện bạn chọn sẽ khuất khỏi tầm mắt cho đến khi bạn nhập mã PIN trò chuyện ẩn: không có trong danh sách, không có trong tìm kiếm, không có thông báo.';

  @override
  String get pinsSetUp => 'Thiết lập';

  @override
  String get pinsChangeHiddenPin => 'Đổi mã PIN trò chuyện ẩn';

  @override
  String get pinsHideMoreChats => 'Ẩn thêm cuộc trò chuyện';

  @override
  String get pinsRemoveHiddenChats => 'Bỏ trò chuyện ẩn';

  @override
  String get pinsRemoveHiddenTitle => 'Bỏ trò chuyện ẩn?';

  @override
  String get pinsRemoveHiddenLine => 'Chúng sẽ quay lại danh sách trò chuyện của bạn, và mã PIN trò chuyện ẩn sẽ không mở gì nữa.';

  @override
  String get pinsTurnOffHiddenFirst => 'Trò chuyện ẩn cần khóa ứng dụng. Hãy bỏ chúng trước, chúng sẽ quay lại danh sách trò chuyện của bạn.';

  @override
  String get flowVaultTitle => 'Trò chuyện ẩn';

  @override
  String get flowVault1 => 'Chọn các cuộc trò chuyện và nhóm cần ẩn. Mã PIN của bạn mở Kryfo mà không có chúng. Mã PIN trò chuyện ẩn mở tất cả, kể cả trò chuyện ẩn.';

  @override
  String get flowVault2 => 'Khi đang bị ẩn, chúng không bao giờ gửi thông báo hay hiện số đếm. Tin nhắn của chúng vẫn đến và chờ, được niêm phong, cho đến khi bạn nhập mã PIN trò chuyện ẩn.';

  @override
  String get flowVaultFinger => 'Vân tay của bạn mở Kryfo mà không có trò chuyện ẩn.';

  @override
  String get flowVaultDigits => 'Mã PIN của bạn cũng nên có từ sáu chữ số trở lên, vì ai đang nhìn cũng có thể đếm các dấu chấm.';

  @override
  String get flowVaultReplace => 'Đã thiết lập rồi? Mở Kryfo bằng mã PIN trò chuyện ẩn và chọn Ẩn trò chuyện trong menu của một trò chuyện. Việc này thay thế mọi trò chuyện ẩn mà điện thoại này đang có.';

  @override
  String get flowVaultReplaceDesk => 'Đã thiết lập rồi? Mở Kryfo bằng mã PIN trò chuyện ẩn và chọn Ẩn trò chuyện trong menu của một trò chuyện. Việc này thay thế mọi trò chuyện ẩn mà máy tính này đang có.';

  @override
  String get flowVaultChoose => 'Chọn mã PIN trò chuyện ẩn';

  @override
  String get flowVaultChooseLine => 'Sáu chữ số trở lên.';

  @override
  String get flowEnterHiddenPinLine => 'Mã dùng để mở trò chuyện ẩn của bạn.';

  @override
  String get flowVaultForgetTitle => 'Hãy nhớ mã PIN này';

  @override
  String get flowVaultForget => 'Nếu bạn quên mã PIN này, trò chuyện ẩn của bạn sẽ mất vĩnh viễn. Không ai lấy lại được.';

  @override
  String get flowVaultForgetOk => 'Tôi hiểu';

  @override
  String get flowVaultPickTitle => 'Chọn cuộc trò chuyện cần ẩn';

  @override
  String get flowVaultPickLine => 'Chúng sẽ rời khỏi danh sách trò chuyện ngay bây giờ. Mã PIN trò chuyện ẩn sẽ cho chúng hiện lại.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ẩn $countString cuộc trò chuyện',
      zero: 'Chưa ẩn gì cả',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Chưa có cuộc trò chuyện nào để ẩn.';

  @override
  String get flowVaultBackupTitle => 'Tạo bản sao lưu ngay bây giờ?';

  @override
  String get flowBackupFirst => 'Tạo bản sao lưu trước?';

  @override
  String get flowVaultBackupLine => 'Bản sao lưu tạo lúc này cũng chứa trò chuyện ẩn của bạn, với cụm mật khẩu riêng. Nếu bạn quên mã PIN trò chuyện ẩn, đó là cách duy nhất để lấy lại chúng.';

  @override
  String get flowVaultBackupNow => 'Tạo bản sao lưu';

  @override
  String get flowVaultNotNow => 'Để sau';

  @override
  String get flowVaultDone => 'Đã thiết lập trò chuyện ẩn';

  @override
  String get flowVaultDoneLine => 'Nhập mã PIN trò chuyện ẩn ở màn hình khóa để xem chúng. Chuyển sang ứng dụng khác là chúng lại khuất đi. Để ẩn thêm một trò chuyện sau này, mở Kryfo bằng mã PIN đó và chọn Ẩn trò chuyện trong menu của nó.';

  @override
  String get flowVaultChanged => 'Đã đổi mã PIN trò chuyện ẩn';

  @override
  String get flowVaultChangedLine => 'Trò chuyện ẩn của bạn giờ mở bằng mã mới. Mã cũ không còn mở được gì.';

  @override
  String get howVault => 'Mã PIN trò chuyện ẩn mở Kryfo cùng trò chuyện ẩn của bạn; mã PIN và vân tay của bạn mở mà không có chúng. Để ẩn thêm trò chuyện, mở Kryfo bằng mã PIN đó và chọn Ẩn trò chuyện. Thiết lập lại trò chuyện ẩn sẽ thay thế những trò chuyện ẩn mà điện thoại này đang có. Quên mã PIN trò chuyện ẩn là chúng mất vĩnh viễn.';

  @override
  String get howVaultDesk => 'Mã PIN trò chuyện ẩn mở Kryfo cùng trò chuyện ẩn của bạn; mã PIN của bạn mở mà không có chúng. Để ẩn thêm trò chuyện, mở Kryfo bằng mã PIN đó và chọn Ẩn trò chuyện. Thiết lập lại trò chuyện ẩn sẽ thay thế những trò chuyện ẩn mà máy tính này đang có. Quên mã PIN trò chuyện ẩn là chúng mất vĩnh viễn.';

  @override
  String get chatHide => 'Ẩn trò chuyện';

  @override
  String get groupHide => 'Ẩn nhóm';

  @override
  String get chatHidden => 'Đã ẩn';

  @override
  String get chatHiddenToast => 'Đã ẩn khỏi danh sách trò chuyện';

  @override
  String get chatShowInList => 'Hiện trong danh sách trò chuyện';

  @override
  String get stickerOpen => 'Nhãn dán';

  @override
  String get stickerRecent => 'Gần đây';

  @override
  String stickerA11y(String emoji) {
    return 'Nhãn dán $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Xóa khỏi gần đây';

  @override
  String get stickerCouldNotLoad => 'Không thể tải nhãn dán';

  @override
  String get stickerLabel => 'Nhãn dán';

  @override
  String get timedMessageLabel => 'Tin nhắn tự hủy';

  @override
  String get stickerNewer => 'Từ một bản Kryfo mới hơn';

  @override
  String get devLinkMismatch => 'Liên kết này tự nhận là Marios, nhưng khóa không khớp. Không có gì được thêm.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · người làm ra Kryfo';

  @override
  String get devWelcome => 'Chào bạn, tôi là Marios, tôi làm ra Kryfo. Cứ nói với tôi bất cứ điều gì: lỗi, ý tưởng, câu hỏi. Tôi đọc hết.';

  @override
  String get devPinned => 'Gắn sẵn trong Kryfo';

  @override
  String get devAnonymous => 'Ẩn danh';

  @override
  String get devAboutLine => 'Khóa của Marios được gắn sẵn trong Kryfo. Mọi tin nhắn từ anh ấy đều được đối chiếu với khóa đó, nên không ai khác có thể viết dưới tên anh ấy.';

  @override
  String get devKeyLabel => 'Khóa của anh ấy';

  @override
  String get devDeleteLine => 'Mọi tin nhắn sẽ bị xóa, và cuộc trò chuyện sẽ không quay lại.';

  @override
  String get devDeleteLineAnon => 'Mọi tin nhắn và cái tên được tạo cho cuộc trò chuyện này sẽ bị xóa, và cuộc trò chuyện sẽ không quay lại.';

  @override
  String get devDeleteLineBack => 'Mọi tin nhắn sẽ bị xóa, và cuộc trò chuyện sẽ không quay lại. Những gì bạn đã gửi cũng được thu hồi khỏi điện thoại của Marios.';

  @override
  String get devDeleteLineAnonBack => 'Mọi tin nhắn và cái tên được tạo cho cuộc trò chuyện này sẽ bị xóa, và cuộc trò chuyện sẽ không quay lại. Những gì bạn đã gửi cũng được thu hồi khỏi điện thoại của Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không thu hồi được $count tin nhắn khỏi điện thoại của Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Không xóa được cuộc trò chuyện. Hãy thử lại.';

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
  String get settingsWriteToMarios => 'Nhắn cho Marios';

  @override
  String get settingsWriteToMariosHint => 'Lỗi, ý tưởng, câu hỏi';

  @override
  String get seenDevChat => 'Cuộc trò chuyện với Marios';

  @override
  String get seenDevChatCell => 'Khi bạn viết';

  @override
  String get seenDevChatLine => 'Không gì cả cho đến khi bạn viết. Sau đó là những gì bạn gửi, và ba từ của bạn, trừ khi bạn viết ẩn danh.';

  @override
  String get devWriteAnonymously => 'Viết ẩn danh';

  @override
  String get devUseMyWords => 'Dùng ba từ của tôi';

  @override
  String get devWhoSeesWhat => 'Cách hoạt động';

  @override
  String get devWhoWords => 'Với ba từ của bạn, đây là một cuộc trò chuyện như mọi cuộc khác: Marios có thể trả lời, còn khuôn mặt và huy hiệu người ủng hộ của bạn vẫn ở lại với bạn.';

  @override
  String get devWhoAnon => 'Khi viết ẩn danh, Kryfo tạo một cái tên và các khóa mới chỉ cho cuộc trò chuyện này. Chúng ở lại trên điện thoại này và không bao giờ được dùng ở nơi khác.';

  @override
  String get devWhoAnonDesk => 'Khi viết ẩn danh, Kryfo tạo một cái tên và các khóa mới chỉ cho cuộc trò chuyện này. Chúng ở lại trên máy tính này và không bao giờ được dùng ở nơi khác.';

  @override
  String get devWhoNothingYet => 'Không có gì rời khỏi điện thoại của bạn cho đến khi bạn gửi tin nhắn đầu tiên.';

  @override
  String get devWhoNothingYetDesk => 'Không có gì rời khỏi máy tính của bạn cho đến khi bạn gửi tin nhắn đầu tiên.';

  @override
  String get devWhoChoiceStays => 'Lựa chọn của bạn gắn liền với cuộc trò chuyện này.';

  @override
  String get devUpdateToWrite => 'Hãy cập nhật Kryfo để nhắn tin cho Marios.';

  @override
  String get devKeyCheckFailed => 'Không thể kiểm tra khóa của Marios. Không có gì được gửi đi.';

  @override
  String get devLockLine => 'Marios sẽ đọc những tin này. Bạn có thể viết thêm khi anh ấy trả lời.';

  @override
  String get devNewKey => 'Marios có khóa mới';

  @override
  String get devStartNewChat => 'Bắt đầu cuộc trò chuyện mới';

  @override
  String get devKeyRetired => 'Khóa này đã ngừng dùng. Không thể gửi hay nhận thêm gì ở đây.';

  @override
  String get devNamelessLine => 'Cái tên được tạo cho cuộc trò chuyện này ở lại trên điện thoại đã tạo ra nó, nên ở đây chỉ có thể đọc cuộc trò chuyện này.';

  @override
  String get devNamelessLineDesk => 'Cái tên được tạo cho cuộc trò chuyện này ở lại trên thiết bị đã tạo ra nó, nên ở đây chỉ có thể đọc cuộc trò chuyện này.';

  @override
  String get devStartNewLine => 'Mọi tin nhắn ở đây sẽ bị xóa, và một cuộc trò chuyện mới sẽ mở ra.';

  @override
  String get devVoiceDisguised => 'Giọng của bạn được đổi trong cuộc trò chuyện này';

  @override
  String get devChatOptions => 'Tùy chọn trò chuyện';

  @override
  String get requestsSomeoneNew => 'Người mới';

  @override
  String get nameTakenTitle => 'Người khác đang dùng ba từ này';

  @override
  String get nameTakenLine => 'Một người ở đây có ba từ này qua một yêu cầu, một lời giới thiệu hoặc một nhóm, với một khóa khác, và chưa ai kiểm tra. Từ ngữ có thể bị sao chép. Nếu liên kết này đến từ người bạn quen, hãy dùng nó, rồi so sánh số an toàn với họ.';

  @override
  String get nameTakenChatLine => 'Cuộc trò chuyện của bạn dưới ba từ này đến từ một yêu cầu, một lời giới thiệu hoặc một nhóm, với một khóa khác, và chưa ai kiểm tra. Từ ngữ có thể bị sao chép. Nếu liên kết này đến từ người bạn quen, hãy dùng nó: cuộc trò chuyện kia sẽ bị xóa, và bạn so sánh số an toàn trong cuộc trò chuyện mới. Không chắc liên kết từ đâu đến? Hãy giữ người đang có.';

  @override
  String get nameTakenDeletedLine => 'Bạn đã xóa một cuộc trò chuyện dưới ba từ này, vốn dùng một khóa khác. Nếu liên kết này đến từ người bạn quen, hãy dùng nó, rồi so sánh số an toàn với họ.';

  @override
  String get nameTakenTombLine => 'Bạn đã xóa khỏi điện thoại này một người dưới ba từ này vì đó không phải người họ nói. Nếu liên kết này đến từ người bạn quen, hãy dùng nó, rồi so sánh số an toàn với họ.';

  @override
  String get nameTakenTombLineDesk => 'Bạn đã xóa khỏi máy tính này một người dưới ba từ này vì đó không phải người họ nói. Nếu liên kết này đến từ người bạn quen, hãy dùng nó, rồi so sánh số an toàn với họ.';

  @override
  String get nameTakenUse => 'Dùng liên kết này';

  @override
  String get nameTakenKeep => 'Giữ người đang có';

  @override
  String get appYourOwnInvite => 'Đây là lời mời của chính bạn. Hãy chia sẻ cho người khác để kết nối.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id cần cập nhật Kryfo trước khi hai bạn có thể thêm nhau.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Ở đây đã có người mang tên $id, với một khóa khác. Hãy so sánh số an toàn với họ để biết ai là ai. Không có gì được thêm.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Bạn đã xác minh $id với một khóa khác. Không có gì được thêm.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'Bạn đã chặn $id. Hãy bỏ chặn trong mục “Đã chặn” ở Cài đặt để thêm lại.';
  }

  @override
  String get notThemNumbersDiffer => 'Các số không giống nhau';

  @override
  String get notThemLine => 'Nếu các số thật sự khác nhau, có thể ai đó đang dùng tên của họ hoặc đang đứng giữa hai bạn.';

  @override
  String get notThemButton => 'Đây không phải họ';

  @override
  String get notThemSheetTitle => 'Xóa liên hệ này và chặn khóa của nó?';

  @override
  String get notThemSheetLine => 'Cuộc trò chuyện, tin nhắn và tệp của nó sẽ bị xóa khỏi điện thoại này. Chỉ một liên kết hoặc mã do bạn thêm mới lấy lại được ba từ của họ. Hãy so sánh số an toàn với người bạn thêm.';

  @override
  String get notThemSheetLineDesk => 'Cuộc trò chuyện, tin nhắn và tệp của nó sẽ bị xóa khỏi máy tính này. Chỉ một liên kết hoặc mã do bạn thêm mới lấy lại được ba từ của họ. Hãy so sánh số an toàn với người bạn thêm.';

  @override
  String get notThemRemove => 'Xóa và chặn';

  @override
  String get notThemDone => 'Đã xóa, và khóa đã bị chặn';

  @override
  String get groupAdminGoneLine => 'Quản trị viên của nhóm đã bị xóa khỏi điện thoại này. Các thay đổi của nhóm không còn đến với bạn.';

  @override
  String get groupAdminGoneLineDesk => 'Quản trị viên của nhóm đã bị xóa khỏi máy tính này. Các thay đổi của nhóm không còn đến với bạn.';

  @override
  String get blockedKey => 'Khóa đã chặn';

  @override
  String get appKeyBlocked => 'Bạn đã chặn khóa này. Hãy bỏ chặn trong mục “Đã chặn” ở Cài đặt để thêm.';

  @override
  String get devLinkGone => 'Bạn đã xóa cuộc trò chuyện với Marios. Để bắt đầu cuộc mới, hãy chạm “Nhắn cho Marios” trong Cài đặt.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Quá nhiều lần thử · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Phát GIF';

  @override
  String get gifSentInside => 'Gửi bên trong tin nhắn của bạn';

  @override
  String get gifOptInTitle => 'Tìm GIF một cách riêng tư';

  @override
  String get gifOptInLead => 'Tìm GIF cần internet, nên nó tắt cho đến khi bạn muốn dùng.';

  @override
  String get gifOptInOverTor => 'Tìm qua Tor';

  @override
  String get gifOptInThroughKryfo => 'Tìm qua Kryfo';

  @override
  String get gifOptInAsksForYou => 'Máy chủ của Kryfo hỏi dịch vụ GIF thay cho bạn. Dịch vụ không bao giờ thấy bạn, và máy chủ không lưu lại những gì bạn đã tìm.';

  @override
  String get gifOptInAsksForYouFast => 'Máy chủ của Kryfo hỏi dịch vụ GIF thay cho bạn, nên dịch vụ không bao giờ thấy bạn. Ở chế độ Nhanh, máy chủ của chúng tôi thấy địa chỉ IP của bạn khi bạn tìm, và không lưu lại địa chỉ đó hay những gì bạn đã tìm.';

  @override
  String get gifOptInLikeAPhoto => 'GIF được gửi đi đã mã hóa, như một bức ảnh. Điện thoại của bạn bè bạn không tải gì về.';

  @override
  String get gifOptInOffWhenever => 'Tắt bất cứ lúc nào';

  @override
  String get gifOptInWhereToTurnOff => 'Cài đặt, Quyền riêng tư, Tìm GIF. GIF trên điện thoại của bạn luôn dùng được mà không cần nó.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Cài đặt, Quyền riêng tư, Tìm GIF. GIF trên máy tính của bạn luôn dùng được mà không cần nó.';

  @override
  String get gifTurnOn => 'Bật tìm GIF';

  @override
  String get gifNotNow => 'Để sau';

  @override
  String gifAskOverTor(String brand) {
    return 'Tìm GIF đi qua máy chủ của Kryfo bằng Tor. $brand không bao giờ thấy bạn. Bật lên nhé?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'Tìm GIF đi thẳng tới máy chủ của Kryfo, nơi thấy địa chỉ IP của bạn ở chế độ Nhanh. $brand không bao giờ thấy bạn. Bật lên nhé?';
  }

  @override
  String get gifAskTurnOn => 'Bật';

  @override
  String get gifSearchOff => 'Tìm GIF đang tắt';

  @override
  String get gifSavedOnPhone => 'GIF đã lưu trên điện thoại nằm ở *Trên điện thoại này*.';

  @override
  String get gifSavedOnPhoneDesk => 'GIF đã lưu trên máy tính nằm ở *Trên máy tính này*.';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'Trên điện thoại này';

  @override
  String get gifPhoneTabDesk => 'Trên máy tính này';

  @override
  String get gifSearchHint => 'Tìm GIF';

  @override
  String get gifClear => 'Xóa tìm kiếm';

  @override
  String get gifServiceNeverSeesYou => 'Dịch vụ GIF không bao giờ thấy bạn';

  @override
  String get gifTrending => 'Thịnh hành';

  @override
  String get gifOffline => 'Tor vẫn đang kết nối. GIF sẽ hiện khi Tor sẵn sàng.';

  @override
  String get gifBusy => 'Lúc này có quá nhiều lượt tìm. Hãy thử lại sau giây lát.';

  @override
  String get gifUnreachable => 'Không liên lạc được với dịch vụ GIF của Kryfo.';

  @override
  String get gifNothingFound => 'Không tìm thấy GIF. Hãy thử từ khác.';

  @override
  String get gifCouldNotLoadMore => 'Không tải thêm được';

  @override
  String get gifLoading => 'Đang tải GIF';

  @override
  String get gifCouldNotGet => 'Không lấy được GIF này. Hãy thử lại.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Tìm qua Kryfo, $brand không bao giờ thấy bạn.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIF đã lưu trên điện thoại này. Không có gì lên mạng.';

  @override
  String get gifPhoneLineDesk => 'GIF đã lưu trên máy tính này. Không có gì lên mạng.';

  @override
  String get gifPhoneChoose => 'Chọn một GIF';

  @override
  String get settingsGifSearch => 'Tìm GIF';

  @override
  String get settingsGifSearchHint => 'Tắt cho đến khi bạn bật. Máy chủ của Kryfo tìm thay bạn, nên dịch vụ GIF không bao giờ thấy bạn.';

  @override
  String get shareChooseChat => 'Chọn một cuộc trò chuyện';

  @override
  String get shareNoChats => 'Chưa có cuộc trò chuyện nào';

  @override
  String get shareNoOne => 'Không có ai để chia sẻ';

  @override
  String get shareCheckPhoto => 'Kiểm tra ảnh này';

  @override
  String get shareCheckVideo => 'Kiểm tra video này';

  @override
  String get shareSendCleanLine => 'Thông tin ẩn được gỡ trước';

  @override
  String get shareCheckLine => 'Xem nó chứa gì, ngay trên điện thoại này';

  @override
  String shareFileOverLimit(String max) {
    return 'Tệp có thể đến $max. Tệp này lớn hơn.';
  }

  @override
  String get shareSendFile => 'Gửi tệp này?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gửi $count tệp này?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Ảnh này nặng $size. Kryfo chuẩn bị ảnh đến $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Đã thu nhỏ, ảnh này vẫn nặng $size. Tệp trong cuộc trò chuyện này có thể đến $max.';
  }

  @override
  String get valveStillConnecting => 'Vẫn đang kết nối… Tin nhắn của bạn sẽ được gửi ngay khi có kết nối lại.';

  @override
  String get valveCouldNotReconnect => 'Kryfo không thể kết nối lại. Khởi động lại sẽ khắc phục và giữ nguyên tin nhắn của bạn.';

  @override
  String get valveRestartKryfo => 'Khởi động lại Kryfo';

  @override
  String get updateAvailable => 'Có bản cập nhật';

  @override
  String updateReady(String version) {
    return 'Kryfo $version đã sẵn sàng để tải về';
  }

  @override
  String get settingsCheckForUpdates => 'Kiểm tra cập nhật';

  @override
  String get settingsCheckForUpdatesHint => 'Mỗi ngày một lần qua Tor. Chỉ hỏi kryfo.app phiên bản mới nhất và không gửi gì về bạn.';

  @override
  String get settingsCheckNow => 'Kiểm tra ngay';

  @override
  String get settingsCheckNowBusy => 'Đang kiểm tra…';

  @override
  String get updateOpenPage => 'Mở trang tải về';

  @override
  String get updateNewest => 'Bạn đang dùng Kryfo mới nhất';

  @override
  String get updateCouldNotCheck => 'Không thể kiểm tra. Hãy thử lại sau.';

  @override
  String get voiceDisguiseHere => 'Đổi giọng của tôi ở đây';

  @override
  String get chatBlockScreenshots => 'Chặn chụp màn hình';

  @override
  String get chatShotsWhenTheyUpdate => 'Dùng được khi người kia dùng Kryfo bản mới nhất trên điện thoại';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Dùng được trong Kryfo cho Android';

  @override
  String get chatShotsBothPhones => 'Kryfo chặn chụp màn hình và quay màn hình cuộc trò chuyện này trên cả hai điện thoại, cũng như sao chép, chuyển tiếp hoặc lưu tin nhắn của nhau.';

  @override
  String get chatShotsBlocksBoth => 'Chặn chụp màn hình và quay màn hình trên cả hai điện thoại, cũng như sao chép, chuyển tiếp hoặc lưu tin nhắn của nhau.';

  @override
  String get chatShotsBlockedHere => 'Kryfo chặn chụp màn hình trong cuộc trò chuyện này';

  @override
  String get chatShotsMenuNote => 'Không thể sao chép, chuyển tiếp hoặc lưu tin nhắn của người kia trong cuộc trò chuyện này';

  @override
  String get chatShotsKeptOpen => 'Không thể mở tệp của người kia bằng ứng dụng khác trong cuộc trò chuyện này';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kết quả · mở cuộc trò chuyện để xem',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Đã lưu từ cuộc trò chuyện chặn chụp màn hình · mở cuộc trò chuyện để xem';

  @override
  String get roomShotsMenuNote => 'Không thể sao chép, chuyển tiếp hoặc lưu tin nhắn của người khác trong phòng này';

  @override
  String get roomShotsKeptOpen => 'Không thể mở tệp của người khác bằng ứng dụng khác trong phòng này';

  @override
  String get chatShotsYouTurnedOn => 'Bạn đã bật chặn chụp màn hình. Việc sao chép, chuyển tiếp và lưu tin nhắn của nhau cũng bị tắt.';

  @override
  String get chatShotsYouTurnedOff => 'Bạn đã tắt chặn chụp màn hình';

  @override
  String get chatNowPostQuantum => 'Tin nhắn trong cuộc trò chuyện này giờ dùng mã hóa hậu lượng tử';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name đã bật chặn chụp màn hình. Việc sao chép, chuyển tiếp và lưu tin nhắn của nhau cũng bị tắt.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name đã tắt chặn chụp màn hình';
  }

  @override
  String get roomShotsBlocked => 'Kryfo chặn chụp màn hình và quay màn hình phòng này trên mọi điện thoại trong đó, cũng như sao chép, chuyển tiếp hoặc lưu tin nhắn của người khác.';

  @override
  String get roomShotsBlockedDesk => 'Không thể sao chép, chuyển tiếp hoặc lưu tin nhắn của nhau trong phòng này. Kryfo cho Android còn chặn chụp màn hình và quay màn hình.';

  @override
  String get roomShotsAlwaysOn => 'Luôn bật trong phòng, trên mọi điện thoại trong đó';

  @override
  String get roomShotsAlwaysOnDesk => 'Luôn bật trong phòng, trong Kryfo cho Android';

  @override
  String get homeShotsPerChat => 'Chặn chụp màn hình giờ được đặt theo từng cuộc trò chuyện.';

  @override
  String get homeShotsTurnOnForAll => 'Bật cho mọi cuộc trò chuyện của bạn?';

  @override
  String get homeShotsTurnOn => 'Bật cho tất cả';

  @override
  String get homeShotsLeaveOff => 'Để tắt';

  @override
  String get homeShotsTheySeeIt => 'Kryfo cũng chặn trên điện thoại bên kia, và việc sao chép, chuyển tiếp, lưu tin nhắn của nhau sẽ tắt. Người đó sẽ thấy bạn đã bật.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo giờ chặn chụp màn hình trong $countString cuộc trò chuyện',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Giọng của bạn được đổi trong cuộc trò chuyện này';

  @override
  String get voiceSlideUpToLock => 'Trượt lên để khóa';

  @override
  String get voiceStopRecording => 'Dừng ghi âm';

  @override
  String get voiceDeleteNote => 'Xóa tin nhắn thoại';

  @override
  String get voiceDisguised => 'Đã đổi giọng';

  @override
  String get voiceYourVoice => 'Giọng của bạn';

  @override
  String get voiceDisguiseThisNote => 'Đổi giọng cho tin này';

  @override
  String get voiceNotDisguised => 'Không thể đổi giọng cho tin này nên tin chưa được gửi';

  @override
  String get voiceNoRoom => 'Điện thoại không còn đủ dung lượng trống. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get voiceNoRoomDesk => 'Máy tính không còn đủ dung lượng trống. Hãy giải phóng bớt dung lượng rồi thử lại.';

  @override
  String get voiceNoRoomNotSent => 'Không đủ dung lượng để đổi giọng cho tin này nên tin chưa được gửi';

  @override
  String get voiceDisguising => 'Đang đổi giọng';

  @override
  String get voiceLockedNotSent => 'Kryfo đã khóa trước khi tin nhắn thoại được gửi đi nên tin chưa được gửi';

  @override
  String get voiceNotSent => 'Tin nhắn thoại của bạn chưa được gửi';

  @override
  String get settingsDisguiseByDefault => 'Mặc định đổi giọng của tôi';

  @override
  String get settingsDisguiseByDefaultHint => 'Mỗi cuộc trò chuyện có thể đổi điều này trong menu của nó';

  @override
  String get fileInstallerLine => 'Đây là tệp cài đặt ứng dụng. Chỉ cài ứng dụng từ những người bạn tin tưởng.';

  @override
  String get fileAppInstaller => 'Tệp cài đặt ứng dụng';

  @override
  String get fileSaveToDevice => 'Lưu vào thiết bị';

  @override
  String get fileOpenHint => 'Mở bằng ứng dụng khác';

  @override
  String get fileSaved => 'Đã lưu';

  @override
  String fileSavedIn(String place) {
    return 'Đã lưu vào $place';
  }

  @override
  String get fileSavedUnchecked => 'Đã lưu, nhưng Kryfo không kiểm tra được bản sao';

  @override
  String get fileNotSaved => 'Không lưu được tệp';

  @override
  String get fileNotSavedNoSpace => 'Chưa lưu: nơi đó không đủ dung lượng';

  @override
  String fileTooBig(String size, String max) {
    return 'Tệp này nặng $size. Tệp chỉ được tối đa $max.';
  }

  @override
  String get fileGoesAsItIs => 'Tệp này được gửi đi nguyên trạng. Kryfo làm sạch ảnh, video, tệp PDF, Office, OpenDocument và âm thanh.';

  @override
  String get fileSomeGoAsTheyAre => 'Ảnh, video, tài liệu và âm thanh được làm sạch. Các tệp khác được gửi nguyên trạng.';

  @override
  String get voiceStoppedAtLimit => 'Tin nhắn thoại dừng ở 30 phút. Hãy nghe lại rồi gửi đi.';

  @override
  String get gettingMessagesHelperBody => 'Máy chủ của nó thấy địa chỉ IP của bạn và lúc tin nhắn đến.\nKhông bao giờ biết nội dung. Đến ngay và nhẹ.';

  @override
  String get gettingMessagesHelperUseOnion => 'Chuyển sang Riêng tư';

  @override
  String get gettingMessagesHelperSetUp => 'Thiết lập';

  @override
  String get gettingMessagesHelperNote => 'Có lẫn các lần đánh thức giả, khiến máy chủ của ứng dụng trợ giúp khó biết khi nào tin nhắn thật đến. Máy chủ trợ giúp tự dựng sẽ cho relay của chúng tôi biết địa chỉ của nó. Cuộc trò chuyện ẩn, các phòng sau vài phòng đầu, và thỉnh thoảng một liên hệ thường, khoảng một tháng trong mỗi năm tháng, chờ lần kiểm tra mà Kryfo vẫn làm mỗi 15 phút.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Cần Riêng tư';

  @override
  String get gettingMessagesHelperChecking => 'Đang kiểm tra…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Relay của chúng tôi chưa hỗ trợ việc này';

  @override
  String get helperSheetNeedTitle => 'Bạn cần một ứng dụng trợ giúp';

  @override
  String get helperSheetNeedLine => 'Ứng dụng trợ giúp giữ một kết nối nhẹ cho mọi ứng dụng và đánh thức Kryfo khi có gì đó đến. Ứng dụng UnifiedPush nào cũng được, ntfy là lựa chọn tốt để bắt đầu.';

  @override
  String get helperSheetGetNtfy => 'Tải ntfy';

  @override
  String get helperSheetOtherApps => 'Ứng dụng trợ giúp khác';

  @override
  String get helperSheetPickTitle => 'Chọn ứng dụng trợ giúp';

  @override
  String get helperSheetPickLine => 'Kryfo chỉ nhờ nó đánh thức ứng dụng. Tin nhắn của bạn không bao giờ đi qua nó.';

  @override
  String helperSheetSetUp(Object name) {
    return 'Đã thiết lập $name';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name không phản hồi. Hãy thử lại.';
  }

  @override
  String get homeHelperGoneTitle => 'Ứng dụng trợ giúp của bạn không còn nữa';

  @override
  String get homeHelperGoneLine => 'Kryfo sẽ kiểm tra mỗi 15 phút cho đến khi bạn chọn cách khác.';

  @override
  String get homeHelperGoneChoose => 'Chọn cách khác';

  @override
  String get homeHelperRelayTitle => 'Relay không còn đánh thức Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Hiện relay của chúng tôi chưa nhận một số đăng ký của điện thoại này. Các cuộc trò chuyện đó sẽ đến cùng lần kiểm tra mỗi 15 phút, và Kryfo vẫn tiếp tục thử. Chọn ứng dụng trợ giúp hoặc máy chủ khác cũng có thể giúp.';

  @override
  String albumLabel(Object count) {
    return 'Album, $count mục';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at trên $total';
  }

  @override
  String albumMore(Object count) {
    return 'Thêm $count';
  }

  @override
  String get albumOnItsWay => 'Đang đến';

  @override
  String get albumQuoted => 'Album';

  @override
  String get albumUnsendTitle => 'Thu hồi album này?';

  @override
  String get mediaSendAddMore => 'Thêm nữa';

  @override
  String get mediaSendRemove => 'Bỏ';

  @override
  String get mediaSendProtect => 'Bảo vệ khỏi chụp màn hình';

  @override
  String get mediaSendProtectedOn => 'Đã bảo vệ · đã chặn chụp màn hình';

  @override
  String mediaSendUpTo(Object count) {
    return 'Tối đa $count mỗi lần';
  }

  @override
  String get mediaSendVideo => 'Gửi video';

  @override
  String get requestSenderMediaLater => 'Ảnh và tệp sẽ mở sau khi họ chấp nhận bạn, để cả hai cùng an toàn.';

  @override
  String get requestReceiverMediaLater => 'Ảnh và tệp sẽ mở sau khi bạn chấp nhận họ, để bạn được an toàn.';

  @override
  String get groupEndedYou => 'Bạn đã kết thúc nhóm này';

  @override
  String groupEndedBy(Object name) {
    return '$name đã kết thúc nhóm này';
  }

  @override
  String get groupEndedBar => 'Nhóm này đã kết thúc';

  @override
  String get groupInfoEndGroup => 'Kết thúc nhóm';

  @override
  String get groupInfoEndThisGroup => 'Kết thúc nhóm này cho mọi người?';

  @override
  String get groupInfoEndGroupLine => 'Nhóm sẽ bị xóa với mọi người: tin nhắn và tệp phương tiện bị gỡ khỏi điện thoại của mọi thành viên đã cập nhật.';

  @override
  String get groupInfoEndGroupLineDesk => 'Nhóm sẽ bị xóa với mọi người: tin nhắn và tệp phương tiện bị gỡ khỏi thiết bị của mọi thành viên đã cập nhật.';

  @override
  String get groupInfoDeleteGroup => 'Xóa nhóm';

  @override
  String get groupInfoDeleteThisGroup => 'Xóa nhóm này?';

  @override
  String get groupInfoDeleteGroupLine => 'Nhóm đã kết thúc sẽ biến mất khỏi danh sách trò chuyện.';

  @override
  String get groupEndedOldNotice => 'Mình đã kết thúc nhóm này, nên không ai gửi tin nhắn trong nhóm được nữa. Hãy cập nhật Kryfo để thấy nhóm đã kết thúc.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo gỡ nhóm khỏi điện thoại của mọi thành viên đã có bản cập nhật.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo gỡ nhóm khỏi thiết bị của mọi thành viên đã có bản cập nhật.';

  @override
  String get translateAction => 'Dịch';

  @override
  String get translateShowOriginal => 'Xem bản gốc';

  @override
  String translateBarTo(Object language) {
    return 'Dịch sang $language';
  }

  @override
  String get translateBarMore => 'Tùy chọn dịch';

  @override
  String translateBarNever(Object language) {
    return 'Không bao giờ đề xuất cho $language';
  }

  @override
  String get translateBarHide => 'Ẩn trong cuộc trò chuyện này';

  @override
  String get translateWorking => 'Đang dịch…';

  @override
  String get translateFailed => 'Không dịch được';

  @override
  String translateNotAvailable(String language) {
    return 'Chưa có bản dịch cho $language';
  }

  @override
  String translateFrom(Object language) {
    return 'Đã dịch từ $language';
  }

  @override
  String get translateViaEnglish => 'Đã dịch qua tiếng Anh';

  @override
  String get translateLangZh => 'Tiếng Trung';

  @override
  String translatePackTitle(Object language) {
    return 'Dịch trên điện thoại này: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Dịch trên máy tính này: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Tin nhắn được dịch ngay trên điện thoại này và không bao giờ rời khỏi máy. Việc này cần gói ngôn ngữ $language, khoảng $size, tải một lần qua Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Tin nhắn được dịch ngay trên máy tính này và không bao giờ rời khỏi máy. Việc này cần gói ngôn ngữ $language, khoảng $size, tải một lần qua Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Tin nhắn được dịch ngay trên điện thoại này và không bao giờ rời khỏi máy. Việc này cần gói ngôn ngữ $language, khoảng $size, tải một lần từ máy chủ của chúng tôi.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Tin nhắn được dịch ngay trên máy tính này và không bao giờ rời khỏi máy. Việc này cần gói ngôn ngữ $language, khoảng $size, tải một lần từ máy chủ của chúng tôi.';
  }

  @override
  String get translatePackNoLib => 'Tính năng dịch không chạy được trên điện thoại này.';

  @override
  String get translatePackNoLibDesk => 'Tính năng dịch không chạy được trên máy tính này.';

  @override
  String translateDownload(Object size) {
    return 'Tải xuống · khoảng $size';
  }

  @override
  String get translateDownloadAnyway => 'Vẫn tải ngay';

  @override
  String get translateResume => 'Tiếp tục tải';

  @override
  String translateProgress(Object done, Object total) {
    return '$done / $total';
  }

  @override
  String get translateFinishing => 'Đang kiểm tra tệp…';

  @override
  String translateInstalled(Object size) {
    return 'Trên điện thoại này · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'Trên máy tính này · $size';
  }

  @override
  String get translateNeedsWifi => '“Chỉ qua Wi-Fi” đang bật và điện thoại này không dùng Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => '“Chỉ qua Wi-Fi” đang bật và máy tính này không dùng Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor chưa kết nối. Hãy thử lại khi đã kết nối.';

  @override
  String get translateFailNetwork => 'Quá trình tải đã dừng. Hãy thử lại, nó sẽ tiếp tục từ chỗ đã dừng.';

  @override
  String get translateFailBadFile => 'Một tệp không khớp với điều Kryfo mong đợi nên đã bị loại bỏ. Hãy thử lại.';

  @override
  String get translateFailNoEngine => 'Không thể tải gói ngôn ngữ trên điện thoại này.';

  @override
  String get translateFailNoEngineDesk => 'Không thể tải gói ngôn ngữ trên máy tính này.';

  @override
  String translatePaused(Object size) {
    return 'Đã tạm dừng · đã tải $size';
  }

  @override
  String get translateSettingsTitle => 'Dịch thuật';

  @override
  String get translateSettingsRow => 'Dịch tin nhắn';

  @override
  String get translateSettingsHint => 'Trên điện thoại này, không bao giờ trên máy chủ';

  @override
  String get translateSettingsHintDesk => 'Trên máy tính này, không bao giờ trên máy chủ';

  @override
  String get translatePacksSection => 'Gói ngôn ngữ';

  @override
  String translateNotDownloaded(Object size) {
    return 'Chưa tải · khoảng $size';
  }

  @override
  String get translateDownloading => 'Đang tải qua Tor';

  @override
  String get translateDownloadingFast => 'Đang tải...';

  @override
  String get translateLanguagesSection => 'Ngôn ngữ';

  @override
  String get translateMyLanguages => 'Ngôn ngữ tôi đọc';

  @override
  String get translateMyLanguagesHint => 'Tin nhắn bằng các ngôn ngữ này sẽ không được đề nghị dịch.';

  @override
  String get translateInto => 'Dịch sang';

  @override
  String get translateAppLanguage => 'Ngôn ngữ của ứng dụng';

  @override
  String get translateBehaviourSection => 'Tải xuống và trò chuyện';

  @override
  String get translateAutoDefault => 'Tự động dịch các cuộc trò chuyện';

  @override
  String get translateAutoDefaultHint => 'Cho những cuộc trò chuyện bạn chưa tự đặt. Mỗi cuộc trò chuyện có thể bật hoặc tắt.';

  @override
  String get translateWifiOnly => 'Chỉ tải gói qua Wi-Fi';

  @override
  String get translatePrivacyTitle => 'Những gì được giữ riêng tư';

  @override
  String get translatePrivacyNote => 'Việc dịch diễn ra trên điện thoại này. Không tin nhắn nào được gửi đi đâu để dịch. Tải một gói sẽ cho máy chủ biết đó là gói nào. Gói được tải qua Tor nên máy chủ không biết ai đã yêu cầu.';

  @override
  String get translatePrivacyNoteDesk => 'Việc dịch diễn ra trên máy tính này. Không tin nhắn nào được gửi đi đâu để dịch. Tải một gói sẽ cho máy chủ biết đó là gói nào. Gói được tải qua Tor nên máy chủ không biết ai đã yêu cầu.';

  @override
  String get translatePrivacyNoteFast => 'Việc dịch diễn ra trên điện thoại này. Không tin nhắn nào được gửi đi đâu để dịch. Tải một gói sẽ cho máy chủ biết đó là gói nào. Ở chế độ Nhanh, gói đến thẳng từ máy chủ của chúng tôi. Chúng tôi thấy đó là gói nào, và không lưu lại gì.';

  @override
  String get translatePrivacyNoteFastDesk => 'Việc dịch diễn ra trên máy tính này. Không tin nhắn nào được gửi đi đâu để dịch. Tải một gói sẽ cho máy chủ biết đó là gói nào. Ở chế độ Nhanh, gói đến thẳng từ máy chủ của chúng tôi. Chúng tôi thấy đó là gói nào, và không lưu lại gì.';

  @override
  String get translateAutoInChat => 'Tự động dịch';

  @override
  String get translateAutoInChatHint => 'Tin nhắn bằng ngôn ngữ khác sẽ hiện bản dịch. Bản gốc chỉ cách một lần chạm.';

  @override
  String get translateAlwaysChat => 'Luôn dịch cuộc trò chuyện này';

  @override
  String translateNeverDone(Object language) {
    return 'Tin nhắn bằng $language được giữ nguyên';
  }

  @override
  String get translateUndo => 'Hoàn tác';

  @override
  String get translateNeverSection => 'Không bao giờ đề xuất';

  @override
  String get translateOfferAllAgain => 'Đề xuất lại tất cả';

  @override
  String get translateOfferAgain => 'Đề xuất lại';

  @override
  String get translateOnHint => 'Được đề xuất bên dưới tin nhắn bằng ngôn ngữ khác';

  @override
  String get translatePrivacyKept => 'Bản dịch được lưu mã hóa cùng cuộc trò chuyện trên điện thoại này và bị xóa cùng nó.';

  @override
  String get translatePrivacyKeptDesk => 'Bản dịch được lưu mã hóa cùng cuộc trò chuyện trên máy tính này và bị xóa cùng nó.';

  @override
  String get translateOffDeletes => 'Tắt mục này sẽ xóa các bản dịch đã lưu.';

  @override
  String get bridgesNoneUntilOnion => 'Chưa dùng cho đến khi bật Onion';

  @override
  String get bridgesRelayThisNetworkSees => 'Nhanh vượt qua được nơi Tor bị chặn, nhưng mạng này có thể thấy bạn kết nối tới Kryfo.';

  @override
  String get settingsLicences => 'Giấy phép';

  @override
  String get settingsLicencesValue => 'Kryfo được xây dựng từ đâu';

  @override
  String get licencesKryfoLine => 'Kryfo là phần mềm tự do theo Giấy phép Công cộng GNU, phiên bản 3 trở lên. Mọi người đều có thể đọc, sửa và chia sẻ mã nguồn của nó.';

  @override
  String get licencesSourceCode => 'Mã nguồn';

  @override
  String get licencesSignalTitle => 'Giao thức Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo có libsignal $version do Signal làm, theo Giấy phép Công cộng GNU Affero, phiên bản 3. Mã nguồn của nó có tại github.com/signalapp/libsignal và bên cạnh mỗi bản phát hành Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, toàn văn';

  @override
  String get licencesSignalSource => 'Mã nguồn libsignal';

  @override
  String get licencesParts => 'Thành phần mã nguồn mở';

  @override
  String get licencesInSignal => 'Trong thư viện Signal';

  @override
  String get licencesInApp => 'Trong ứng dụng';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString thành phần',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, toàn văn';

  @override
  String get licencesInEngine => 'Trong bộ máy mạng';

  @override
  String get licencesLoadFailed => 'Không tải được';

  @override
  String get licencesInVoice => 'Trong chép lời giọng nói';

  @override
  String get licencesInTranslation => 'Trong dịch tin nhắn';

  @override
  String get settingsCopyLinkHint => 'Sao chép liên kết';

  @override
  String get motionNoRelayYet => 'CHƯA CÓ RELAY';

  @override
  String get motionTheRouteIsUp => 'Tuyến đường đã thông';

  @override
  String get motionMessagesGoOnceARelay => 'Tin nhắn sẽ đi ngay khi có relay phản hồi qua tuyến đường này.';

  @override
  String get motionOffline => 'NGOẠI TUYẾN';

  @override
  String get motionNoNetwork => 'Không có mạng';

  @override
  String get motionTorPicksUpAgain => 'Không có mạng thì không gửi được gì. Tor sẽ tiếp tục khi có mạng lại.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đang chờ · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Biểu tượng và thông báo';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, thông báo đơn giản';
  }

  @override
  String get iconSectionTitle => 'Biểu tượng ứng dụng';

  @override
  String get iconHint => 'Màn hình chính và danh sách ứng dụng của bạn hiện biểu tượng và tên này thay cho Kryfo.';

  @override
  String get iconHintKryfo => 'Chọn một biểu tượng và tên bình thường cho màn hình chính và danh sách ứng dụng.';

  @override
  String get iconWhatChanges => 'Điều này thay đổi gì';

  @override
  String iconConfirmTitle(String name) {
    return 'Đổi biểu tượng thành $name?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo sẽ đóng rồi mở lại. Nếu biểu tượng biến khỏi màn hình chính, hãy tìm $name trong các ứng dụng của bạn và đặt lại.';
  }

  @override
  String get iconConfirmButton => 'Đổi biểu tượng';

  @override
  String get iconNoPinLine => 'Ai chạm vào cũng sẽ thấy Kryfo. Đặt mã PIN cho ứng dụng để họ chỉ thấy bàn phím mã PIN.';

  @override
  String get iconSetPin => 'Đặt mã PIN';

  @override
  String iconChanged(String name) {
    return 'Đã đổi biểu tượng thành $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Màn hình chính của bạn sẽ hiện $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, biểu tượng ứng dụng';
  }

  @override
  String get notifShowAll => 'Tên và tin nhắn';

  @override
  String get notifShowNew => 'Chỉ “Tin nhắn mới”';

  @override
  String get notifShowPlain => 'Đơn giản';

  @override
  String get notifPlainHint => 'Không tên, không tin nhắn, không màu của Kryfo. Một biểu tượng trung tính và một dòng.';

  @override
  String get notifPlainLine => 'Có điều mới';

  @override
  String get notifPlainChannel => 'Cảnh báo';

  @override
  String get notifHeaderLimit => 'Phần trên cùng của mỗi thông báo vẫn ghi Kryfo. Android không cho ứng dụng đổi phần đó.';

  @override
  String get gettingMessagesWhatShows => 'Thông báo hiện gì';

  @override
  String get iconSheetChangesTitle => 'Những gì thay đổi';

  @override
  String get iconSheetChanges => 'Biểu tượng và tên trên màn hình chính và trong danh sách ứng dụng, menu chia sẻ và màn hình ứng dụng đang mở. Với Đơn giản, cả những gì thông báo hiện.';

  @override
  String get iconSheetStaysTitle => 'Những gì vẫn là Kryfo';

  @override
  String get iconSheetStays => 'Dòng trên cùng của mỗi thông báo, các trang cài đặt và pin của điện thoại, cửa hàng ứng dụng, và chính Kryfo khi ai đó mở nó.';

  @override
  String get iconSheetGlance => 'Nó chịu được một cái liếc qua màn hình chính. Nó không giấu Kryfo khỏi người xem kỹ phần cài đặt của điện thoại.';

  @override
  String get iconSheetPrivateSpace => 'Điện thoại của bạn có thể có cách riêng để ẩn ứng dụng: không gian riêng tư, trong phần cài đặt.';

  @override
  String get iconSheetSecureFolder => 'Điện thoại của bạn có thể có cách riêng để ẩn ứng dụng: Thư mục bảo mật, trong phần cài đặt.';

  @override
  String get iconSheetXiaomi => 'Điện thoại của bạn có thể có cách riêng để ẩn ứng dụng: ẩn ứng dụng, trong phần cài đặt.';

  @override
  String get androidIconNotes => 'Ghi chú';

  @override
  String get androidIconWeather => 'Thời tiết';

  @override
  String get androidIconTasks => 'Công việc';

  @override
  String get androidIconNews => 'Tin tức';

  @override
  String get androidServiceTitlePlain => 'Đang hoạt động';

  @override
  String get lockStateUnlockPlain => 'Mở khóa';

  @override
  String get iconSheetSaves => 'Khi đang dùng biểu tượng đơn giản, ảnh, video và tệp mới được lưu với tên bình thường vào các thư mục quen thuộc của điện thoại. Những gì đã lưu trước đó vẫn ở nguyên chỗ cũ.';

  @override
  String get deliveryModeGooglePush => 'Thông báo đẩy Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Tin nhắn mới đến điện thoại này thế nào, kêu ra sao và hiện gì. Bạn có thể đổi bất cứ lúc nào.';

  @override
  String get notificationsLeadDesk => 'Tin nhắn mới đến máy tính này thế nào, kêu ra sao và hiện gì. Bạn có thể đổi bất cứ lúc nào.';

  @override
  String get notificationsHowTheyReachYou => 'Cách tin nhắn đến với bạn';

  @override
  String get notificationsRecommended => 'Nên dùng';

  @override
  String get notificationsGoogleBody => 'Google thấy khi nào điện thoại của bạn thức dậy.\nKhông bao giờ biết ai viết hay viết gì.\nĐến ngay và nhẹ pin.';

  @override
  String get notificationsGoogleOnFast => 'Ở chế độ Nhanh, máy chủ của chúng tôi thấy IP của bạn khi đánh thức điện thoại, nhưng chúng tôi không bao giờ lưu lại.';

  @override
  String get notificationsGoogleStarting => 'Đang bật…';

  @override
  String get notificationsGoogleNoStart => 'Không bật được thông báo đẩy Google. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get notificationsGoogleNote => 'Có lẫn các lần đánh thức giả, khiến Google khó biết khi nào tin nhắn thật đến. Relay của chúng tôi chỉ lưu những địa chỉ mà nó không thể nối với nhau. Dịch vụ thông báo đẩy chạy trên máy chủ thứ hai của chúng tôi. Hai máy chủ cùng nhau có thể nối chúng, và với sự giúp đỡ của Google, với tài khoản Google của bạn. Thu giữ một máy chủ thôi là không đủ, nhưng cả hai đều do chúng tôi vận hành, nên chúng tôi có thể. Nếu điều đó quan trọng với bạn, hãy chọn cách khác. Cuộc trò chuyện ẩn, các phòng sau vài phòng đầu, và thỉnh thoảng một liên hệ thường, khoảng một tháng trong mỗi năm tháng, chờ lần kiểm tra mà Kryfo vẫn làm mỗi 15 phút.';

  @override
  String get notificationsGoogleRefused => 'Hiện relay của chúng tôi chưa nhận một số đăng ký của điện thoại này. Các cuộc trò chuyện đó đến với lần kiểm tra mỗi 15 phút, và Kryfo vẫn tiếp tục thử.';

  @override
  String get notificationsSoundAndVibration => 'Âm thanh và rung';

  @override
  String get notificationsSoundHint => 'Trong cài đặt của chính Android';

  @override
  String get notificationsEachShows => 'Mỗi thông báo hiện';

  @override
  String get notificationsBatteryTips => 'Mẹo về pin';

  @override
  String get notificationsBatteryAllowed => 'Đã cho phép';

  @override
  String get notificationsBatteryNotYet => 'Chưa cho phép';

  @override
  String get notificationsMakerSwitch => 'Công tắc của hãng điện thoại';

  @override
  String get onboardingHowYourMessages => 'Cách tin nhắn của bạn *đi*.';

  @override
  String get onboardingRouteLead => 'Bạn có thể đổi bất cứ lúc nào trong Cài đặt.';

  @override
  String get onboardingRoutePrivateCost => 'Qua Tor. Một tin nhắn mất vài giây.';

  @override
  String get onboardingRoutePrivateGain => 'Không ai biết địa chỉ IP của bạn, kể cả máy chủ của chúng tôi.';

  @override
  String get onboardingRouteFastCost => 'Máy chủ của chúng tôi thấy địa chỉ IP của bạn khi bạn đang kết nối.\nMạng của bạn có thể thấy bạn dùng Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Bỏ qua Tor: nhanh hơn và đỡ tốn pin.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo vẫn dùng Tor, qua cầu nối khi cần.\nChế độ Nhanh có trong Cài đặt nếu bạn cần.';

  @override
  String get onboardingRouteBlockedGain => 'Tự tìm đường vượt qua chặn.';

  @override
  String get onboardingDeliveryHeadline => 'Khi nào tin nhắn *đến*.';

  @override
  String get onboardingDeliveryLead => 'Bạn có thể đổi điều này bất cứ lúc nào trong Thông báo.';

  @override
  String get homeGoogleTitle => 'Đã có thông báo đẩy Google';

  @override
  String get homeGoogleLine => 'Đến ngay và đỡ tốn pin. Google có thể thấy khi nào điện thoại của bạn được đánh thức, không bao giờ biết ai viết hay viết gì.';

  @override
  String get homeGoogleUse => 'Dùng ngay';

  @override
  String get homeGoogleOn => 'Thông báo đẩy Google đã bật';

  @override
  String get homeGoogleGoneTitle => 'Không dùng được thông báo đẩy Google';

  @override
  String get appNotificationsLink => 'Thông báo →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Đẩy Google $got · bị hạ $low';
  }

  @override
  String get passFieldLabel => 'Cụm mật khẩu';

  @override
  String get padUseLetters => 'Dùng chữ';

  @override
  String get padUseDigits => 'Dùng số';

  @override
  String get passWeak => 'Yếu';

  @override
  String get passFair => 'Khá';

  @override
  String get passStrong => 'Mạnh';

  @override
  String passStrengthIs(Object level) {
    return 'Độ mạnh: $level';
  }

  @override
  String get lockKeyBusy => 'Chip bảo mật của điện thoại đang bận. Hãy thử lại sau giây lát.';

  @override
  String get lockKeyLocked => 'Hãy mở khóa điện thoại một lần bằng mã PIN của chính nó, rồi thử lại.';

  @override
  String get lockKeyWaiting => 'Chip bảo mật của điện thoại vẫn đang kiểm tra';

  @override
  String get lockKeyLost => 'Điện thoại này đã mất khóa dùng để kiểm tra mã PIN của bạn, nên một số mã PIN có thể không mở được. Bạn có thể đặt lại Kryfo và khôi phục bản sao lưu.';

  @override
  String get lockKeyReset => 'Đặt lại Kryfo';

  @override
  String get lockKeyResetTitle => 'Đặt lại Kryfo?';

  @override
  String get lockKeyResetLine => 'Mọi thứ của Kryfo trên điện thoại này sẽ bị xóa và Kryfo sẽ đóng. Sau đó bạn có thể khôi phục bản sao lưu. Trò chuyện ẩn chỉ quay lại từ bản sao lưu được tạo khi chúng đang mở.';

  @override
  String get lockKeyResetSureTitle => 'Không thể hoàn tác';

  @override
  String get lockKeyResetSureLine => 'Mọi cuộc trò chuyện, khóa và cài đặt của Kryfo trên điện thoại này sẽ bị xóa ngay.';

  @override
  String get lockKeyResetSure => 'Xóa tất cả';

  @override
  String get flowVaultPassLine => 'Ít nhất 12 ký tự. Bàn phím của điện thoại thấy những gì bạn gõ, nên hãy dùng bàn phím không học hay đồng bộ từ.';

  @override
  String get flowVaultPassLineDesk => 'Ít nhất 12 ký tự. Hãy dùng một cụm bạn không dùng ở nơi nào khác.';

  @override
  String get flowVaultPassAgain => 'Nhập lại cụm mật khẩu đó';

  @override
  String get cardTitle => 'Hoàn tất bản cập nhật bảo mật';

  @override
  String get cardLine => 'Nếu bạn dùng các mã PIN khác, hãy nhập mỗi mã một lần ở đây.';

  @override
  String get cardType => 'Nhập mã PIN';

  @override
  String get cardAnswer => 'Xong. Nhập mã khác, hoặc chạm Xong khi bạn đã hoàn tất.';

  @override
  String get keyLine => 'Mã PIN của bạn chỉ dùng được trên điện thoại này. Nếu một ngày điện thoại mất khóa dùng để kiểm tra chúng, bạn sẽ phải đặt lại Kryfo và khôi phục bản sao lưu. Trò chuyện ẩn chỉ quay lại từ bản sao lưu được tạo khi chúng đang mở.';

  @override
  String get keyLineUnlocked => 'Mã PIN của bạn chỉ dùng được trên điện thoại này, và chỉ khi điện thoại đang mở khóa. Nếu một ngày điện thoại mất khóa dùng để kiểm tra chúng, bạn sẽ phải đặt lại Kryfo và khôi phục bản sao lưu. Trò chuyện ẩn chỉ quay lại từ bản sao lưu được tạo khi chúng đang mở.';

  @override
  String get keyLineScreenLock => 'Hãy đặt khóa màn hình cho điện thoại để lớp bảo vệ này vẫn giữ được khi máy bị khóa.';

  @override
  String get fileServerTryLater => 'Máy chủ tệp đang đầy. Hãy thử lại sau một lúc.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Tệp này nặng $size. Trong cuộc trò chuyện này, tệp chỉ được tối đa $max cho đến khi mọi người cập nhật Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'Trong cuộc trò chuyện này, tệp chỉ được tối đa $max cho đến khi mọi người cập nhật Kryfo. Tệp này lớn hơn.';
  }

  @override
  String get fileDayLimit => 'Hôm nay bạn đã gửi nhiều tệp lớn. Hãy thử lại vào ngày mai.';

  @override
  String get groupShotsBlocksAll => 'Chặn chụp màn hình và quay màn hình trên mọi điện thoại trong nhóm này, cũng như sao chép, chuyển tiếp hoặc lưu tin nhắn của nhau.';

  @override
  String get groupShotsBlocksAllDesk => 'Tắt việc sao chép, chuyển tiếp và lưu tin nhắn của nhau ở đây. Kryfo cho Android còn chặn chụp màn hình và quay màn hình.';

  @override
  String get groupShotsStartsWhenAll => 'Đang chờ mọi người ở đây chặn được chụp màn hình trên thiết bị của họ';

  @override
  String get groupShotsOnForAll => 'Đã bật cho mọi người ở đây';

  @override
  String get groupShotsOnForAllDesk => 'Đã bật trong Kryfo cho Android';

  @override
  String get groupShotsOffAdminOnly => 'Đang tắt. Chỉ quản trị viên mới đổi được';

  @override
  String get groupShotsWaitAdminOnly => 'Đang chờ mọi người ở đây chặn được chụp màn hình trên thiết bị của họ. Chỉ quản trị viên mới đổi được';

  @override
  String get groupShotsOnAdminOnly => 'Đã bật cho mọi người ở đây. Chỉ quản trị viên mới đổi được';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Đã bật trong Kryfo cho Android. Chỉ quản trị viên mới đổi được';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang chờ $countString người',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Chưa được áp dụng';

  @override
  String get groupShotsWaitingHint => 'Chặn chụp màn hình áp dụng cho mọi người khi thiết bị của những người này chặn được chụp màn hình. Chạm vào một người để xoá họ khỏi nhóm.';

  @override
  String get groupShotsNeedsUpdate => 'Chưa chặn được chụp màn hình trên thiết bị của họ, hoặc chưa trực tuyến từ lúc đó';

  @override
  String get groupShotsBlockedByYou => 'Bạn đã chặn';

  @override
  String get groupShotsYouTurnedOnWait => 'Bạn đã bật chặn chụp màn hình. Nó áp dụng cho mọi người khi tất cả ở đây chặn được chụp màn hình trên thiết bị của họ.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name đã bật chặn chụp màn hình. Nó áp dụng cho mọi người khi tất cả ở đây chặn được chụp màn hình trên thiết bị của họ.';
  }

  @override
  String get groupShotsStarted => 'Chặn chụp màn hình đã bật cho mọi người ở đây. Việc sao chép, chuyển tiếp và lưu tin nhắn của nhau cũng bị tắt.';

  @override
  String get groupShotsStartedDesk => 'Chặn chụp màn hình đã bật trong Kryfo cho Android. Việc sao chép, chuyển tiếp và lưu tin nhắn của nhau cũng bị tắt.';

  @override
  String get groupShotsPaused => 'Có người ở đây chưa chặn được chụp màn hình trên thiết bị của họ. Nó sẽ áp dụng lại cho mọi người khi họ chặn được.';

  @override
  String get groupShotsCantYet => 'Chưa chặn chụp màn hình được';

  @override
  String get groupShotsAddTitle => 'Vẫn thêm?';

  @override
  String get groupShotsAddPauses => 'Chặn chụp màn hình sẽ chưa áp dụng cho mọi người ở đây cho đến khi họ chặn được trên thiết bị của mình.';

  @override
  String get groupShotsLeaveStays => 'Chặn chụp màn hình vẫn giữ nguyên.';

  @override
  String get groupShotsBlockedHere => 'Kryfo chặn chụp màn hình trong nhóm này';

  @override
  String get groupShotsBlockedHereDesk => 'Không thể sao chép, chuyển tiếp hoặc lưu trong nhóm này';

  @override
  String get groupShotsMenuNote => 'Không thể sao chép, chuyển tiếp hoặc lưu tin nhắn của người khác trong nhóm này';

  @override
  String get groupShotsKeptOpen => 'Không thể mở tệp của người khác bằng ứng dụng khác trong nhóm này';

  @override
  String get groupShotsOldNotice => 'Mình đã bật chặn chụp màn hình trong nhóm này. Kryfo của bạn chưa làm được việc đó, hãy cập nhật nhé.';

  @override
  String get captureShotTaken => 'Đã chụp màn hình. Không ai khác được báo.';

  @override
  String get captureRecording => 'Màn hình này đang bị quay. Không ai khác được báo.';

  @override
  String get settingsDevices => 'Thiết bị';

  @override
  String get devicesLinkedDevices => 'Thiết bị đã liên kết';

  @override
  String get devicesThisPhoneOnly => 'Chỉ điện thoại này';

  @override
  String get devicesThisPhoneOnlyDesk => 'Chỉ máy tính này';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Điện thoại này';

  @override
  String get devicesThisPhoneDesk => 'Máy tính này';

  @override
  String get devicesOnlyThisPhone => 'Chỉ điện thoại này mới liên kết hoặc gỡ được thiết bị';

  @override
  String get devicesOnlyThisPhoneDesk => 'Chỉ máy tính này mới liên kết hoặc gỡ được thiết bị';

  @override
  String devicesLinkedOn(Object date) {
    return 'Liên kết ngày $date';
  }

  @override
  String get devicesUsedToday => 'Dùng hôm nay';

  @override
  String get devicesUsedThisWeek => 'Dùng trong tuần này';

  @override
  String get devicesUsedThisMonth => 'Dùng trong tháng này';

  @override
  String get devicesNotUsedYet => 'Chưa dùng lần nào';

  @override
  String get devicesUnlinksToday => 'Sẽ hủy liên kết hôm nay nếu bạn không mở';

  @override
  String get devicesUnlinksTomorrow => 'Sẽ hủy liên kết ngày mai nếu bạn không mở';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sẽ hủy liên kết sau $daysString ngày nếu bạn không mở',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo trên máy tính của bạn';

  @override
  String get devicesEmptyLine => 'Liên kết một máy tính để đọc và gửi tin nhắn trên đó.';

  @override
  String get devicesContactsSeeNothing => 'Ứng dụng của danh bạ bạn không hiển thị thiết bị của bạn.';

  @override
  String get devicesUnusedRule => 'Thiết bị bạn không mở trong 30 ngày sẽ tự hủy liên kết và xóa các cuộc trò chuyện trên đó.';

  @override
  String get devicesFull => 'Đã dùng hết chỗ cho thiết bị. Gỡ một thiết bị để liên kết thiết bị khác.';

  @override
  String get devicesLinkADevice => 'Liên kết thiết bị';

  @override
  String get devicesRemoveAll => 'Gỡ mọi thiết bị khác';

  @override
  String get devicesRemoveAllTitle => 'Gỡ mọi thiết bị khác?';

  @override
  String get devicesRemoveAllLine => 'Khi ứng dụng của danh bạ bạn nhận được thay đổi, các thiết bị đó sẽ không nhận tin nhắn mới và không gửi được dưới tên bạn. Điện thoại này giữ lại mọi thứ.';

  @override
  String get devicesRemoveAllYes => 'Gỡ tất cả';

  @override
  String get devicesRemovedAll => 'Giờ chỉ còn điện thoại này';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Gỡ $name?';
  }

  @override
  String get devicesRemoveLine => 'Khi ứng dụng của danh bạ bạn nhận được thay đổi, thiết bị sẽ không nhận tin nhắn mới và không gửi được dưới tên bạn. Nó tự xóa các cuộc trò chuyện của bạn vào lần trực tuyến tới.';

  @override
  String get devicesRemove => 'Gỡ bỏ';

  @override
  String devicesRemoved(Object name) {
    return 'Đã gỡ $name';
  }

  @override
  String get devicesRename => 'Đổi tên';

  @override
  String devicesRenameTitle(Object name) {
    return 'Đổi tên $name';
  }

  @override
  String get devicesRenameLine => 'Chỉ bạn thấy tên này. Danh bạ của bạn không bao giờ thấy.';

  @override
  String get devicesNameComputer => 'Máy tính';

  @override
  String get devicesDeviceCode => 'Mã thiết bị';

  @override
  String get devicesDeviceCodeLine => 'Mã giống hệt hiện trên chính thiết bị đó, trong Cài đặt.';

  @override
  String get devicesLinkStep1 => 'Mở Kryfo trên máy tính. Ứng dụng sẽ hiện một mã.';

  @override
  String get devicesLinkStep2 => 'Quét mã bằng điện thoại này.';

  @override
  String get devicesLinkStep3 => 'Kiểm tra cả hai màn hình hiện cùng sáu chữ số.';

  @override
  String get devicesHistory => 'Lịch sử';

  @override
  String get devicesHistoryCopy => 'Sao chép các cuộc trò chuyện';

  @override
  String get devicesHistoryCopyHint => 'Tin nhắn của bạn, kèm ảnh, video và tin nhắn thoại trong 30 ngày qua.';

  @override
  String get devicesHistoryNone => 'Chỉ danh bạ và nhóm';

  @override
  String get devicesHistoryNoneHint => 'Chúng được chuyển sang không kèm tin nhắn nào.';

  @override
  String get devicesSkipMedia => 'Bỏ qua ảnh và video';

  @override
  String get devicesSkipMediaHint => 'Chỉ chép phần chữ. Nhanh hơn và ít dữ liệu lưu trên thiết bị hơn.';

  @override
  String get devicesHiddenStay => 'Trò chuyện ẩn và phần ngụy trang ở lại trên điện thoại này.';

  @override
  String get devicesHiddenStayDesk => 'Trò chuyện ẩn và phần ngụy trang ở lại trên máy tính này.';

  @override
  String get devicesScanCode => 'Quét mã';

  @override
  String get devicesLinkReaching => 'Đang kết nối với thiết bị';

  @override
  String get devicesLinkReachingLine => 'Giữ Kryfo mở trên cả hai. Qua Tor việc này có thể mất một phút.';

  @override
  String get devicesLinkCompare => 'Các chữ số có khớp không?';

  @override
  String get devicesLinkCompareLine => 'Thiết bị mới cũng hiện sáu chữ số. Chỉ liên kết nếu chúng giống nhau.';

  @override
  String get devicesLinkMatch => 'Khớp';

  @override
  String get devicesLinkNoMatch => 'Không khớp';

  @override
  String get devicesLinkLinking => 'Đang liên kết';

  @override
  String get devicesLinkLinkingLine => 'Đang thiết lập thiết bị mới. Giữ cả hai mở.';

  @override
  String get devicesLinkDone => 'Đã liên kết thiết bị';

  @override
  String get devicesLinkDoneLine => 'Thiết bị hiện trong Thiết bị đã liên kết, nơi bạn có thể đổi tên hoặc gỡ nó.';

  @override
  String get devicesLinkUnreached => 'Không kết nối được với thiết bị';

  @override
  String get devicesLinkUnreachedLine => 'Kiểm tra Kryfo đang mở trên thiết bị mới và hiện mã của nó, rồi thử lại.';

  @override
  String get devicesLinkStopped => 'Chưa liên kết gì';

  @override
  String get devicesLinkStoppedLine => 'Các chữ số phải khớp. Bắt đầu lại với một mã mới.';

  @override
  String get devicesLinkInterruptedLine => 'Việc liên kết bị gián đoạn. Bắt đầu lại với một mã mới.';

  @override
  String get devicesLinkAlreadyLine => 'Máy tính này đã được liên kết. Hãy gỡ nó trong Thiết bị đã liên kết, rồi liên kết lại.';

  @override
  String get scanLinkTitle => 'Quét mã của thiết bị';

  @override
  String get scanLinkPoint => 'Hướng vào mã trên thiết bị mới';

  @override
  String get scanLinkNotOne => 'Đó không phải mã liên kết';

  @override
  String get onboardingLinkToMyPhone => 'Liên kết với điện thoại của tôi';

  @override
  String get joinTitle => 'Liên kết với điện thoại của bạn';

  @override
  String get joinStep1 => 'Mở Kryfo trên điện thoại của bạn.';

  @override
  String get joinStep2 => 'Vào Cài đặt, rồi Thiết bị đã liên kết, rồi Liên kết thiết bị.';

  @override
  String get joinStep3 => 'Quét mã này bằng điện thoại của bạn.';

  @override
  String get joinWaiting => 'Đang chờ điện thoại của bạn';

  @override
  String get joinPreparing => 'Đang chuẩn bị mã của bạn';

  @override
  String get joinPreparingLine => 'Kryfo đang kết nối. Mã của bạn hiện ra ngay khi máy tính này trực tuyến.';

  @override
  String get joinPreparingSlow => 'Lần khởi động đầu có thể mất một hai phút trong lúc Tor kết nối.';

  @override
  String get homeLinkedChatsComing => 'Các cuộc trò chuyện vẫn đang được chuyển từ điện thoại của bạn.';

  @override
  String get joinCodeLife => 'Mã có hiệu lực mười phút.';

  @override
  String get joinCompareLine => 'Điện thoại của bạn cũng hiện sáu chữ số. Chỉ tiếp tục nếu chúng giống nhau.';

  @override
  String get joinLinking => 'Đang liên kết với điện thoại của bạn';

  @override
  String get joinLinkingLine => 'Giữ Kryfo mở trên điện thoại cho đến khi xong.';

  @override
  String get joinDone => 'Đã liên kết với điện thoại của bạn';

  @override
  String get joinDoneLine => 'Tin nhắn mới giờ cũng đến thiết bị này. Số khóa của tài khoản bạn:';

  @override
  String get joinOpen => 'Mở Kryfo';

  @override
  String get joinUnreached => 'Không kết nối được với điện thoại';

  @override
  String get joinUnreachedLine => 'Kiểm tra điện thoại đang trực tuyến và Kryfo đang mở, rồi thử một mã mới.';

  @override
  String get devicesNewNotice => 'Đã liên kết thiết bị mới';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name đã được liên kết với tài khoản của bạn vào $date. Mở Thiết bị đã liên kết để xem.';
  }

  @override
  String get devicesNewNoticeMany => 'Đã liên kết thiết bị mới';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names đã được liên kết với tài khoản của bạn. Mở Thiết bị đã liên kết để xem.';
  }

  @override
  String get devicesNewNoticeOpen => 'Mở';

  @override
  String get settingsLinkedToLine => 'Đã liên kết với điện thoại của bạn. Bản sao lưu và lời mời ở lại trên điện thoại.';

  @override
  String get devicesYourPhone => 'Điện thoại của bạn';

  @override
  String get desktopLockTitle => 'Kryfo đang khóa';

  @override
  String get desktopLockBody => 'Nhập cụm mật khẩu của máy tính này.';

  @override
  String get desktopLockNewTitle => 'Khóa Kryfo trên máy tính này';

  @override
  String get desktopLockNewBody => 'Kryfo sẽ hỏi cụm mật khẩu này mỗi lần khởi động. Nó khóa tin nhắn, ảnh, tin nhắn thoại, tệp, danh bạ và khóa của bạn trên máy tính này.';

  @override
  String get desktopLockHonest => 'Ai sao chép thư mục của Kryfo đều có thể thử cụm mật khẩu trên máy của họ, nhanh đến mức máy cho phép. Bốn từ ngẫu nhiên trở lên sẽ trụ được. Cụm mật khẩu ngắn thì không.';

  @override
  String get desktopLockForgot => 'Không có cụm mật khẩu thì không tin nhắn, tệp hay khóa nào của bạn ở đây mở được, kể cả chúng tôi.';

  @override
  String get desktopLockField => 'Cụm mật khẩu';

  @override
  String get desktopLockRepeat => 'Nhập lại cụm mật khẩu';

  @override
  String get desktopLockSet => 'Khóa bằng cụm mật khẩu này';

  @override
  String get desktopLockOpen => 'Mở Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ít nhất $countString ký tự';
  }

  @override
  String get desktopLockMismatch => 'Hai cụm mật khẩu không khớp';

  @override
  String get desktopLockWrong => 'Đó không phải cụm mật khẩu';

  @override
  String get desktopLockFailed => 'Kryfo không mở được khóa ở đây. Hãy thử khởi động lại.';

  @override
  String get desktopTrayQuit => 'Thoát Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo đang chạy và nhận tin nhắn';

  @override
  String get desktopTrayLockedTip => 'Mở Kryfo để bắt đầu nhận tin nhắn';

  @override
  String get desktopTrayStillRunning => 'Kryfo vẫn đang chạy trong khay hệ thống. Để thoát, hãy dùng biểu tượng của nó trong khay.';

  @override
  String get desktopRunSection => 'Trên máy tính này';

  @override
  String get desktopTrayHint => 'Tin nhắn vẫn đến khi cửa sổ đã đóng.';

  @override
  String get desktopTrayOffLine => 'Đóng cửa sổ thì Kryfo sẽ thoát.\nTin nhắn sẽ đến khi bạn mở lại.';

  @override
  String get desktopTrayNoneLine => 'Màn hình nền này không có biểu tượng khay hệ thống.\nĐóng cửa sổ thì Kryfo sẽ thoát.';

  @override
  String get desktopStartRow => 'Khởi động cùng máy tính';

  @override
  String get desktopStartHint => 'Kryfo khởi động trong khay hệ thống khi bạn đăng nhập vào máy tính này.';

  @override
  String get desktopStartRefused => 'Máy tính này không cho Kryfo khởi động cùng.\nKryfo mở khi bạn tự khởi động nó.';

  @override
  String get desktopStartHeldOff => 'Windows đang tắt Kryfo trong các ứng dụng khởi động.\nHãy bật trong Cài đặt Windows, Ứng dụng, Khởi động.';

  @override
  String get desktopMicBlocked => 'Kryfo có thể ghi âm khi Windows cho phép ứng dụng máy tính dùng micrô, trong Cài đặt, Quyền riêng tư và bảo mật, Micrô.';

  @override
  String get desktopMicNone => 'Hãy cắm micrô để ghi tin nhắn thoại.';

  @override
  String get desktopNoCamera => 'Kryfo chưa dùng được camera trên máy tính này. Hãy dùng liên kết hoặc mã thay thế.';

  @override
  String get desktopAlreadyOpen => 'Kryfo đã mở sẵn trên máy tính này.';

  @override
  String get desktopFolderNotYours => 'Thư mục của Kryfo thuộc về một tài khoản khác trên máy tính này, nên Kryfo sẽ không mở nó.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo không thể đặt thư mục của nó thành riêng tư cho bạn, nên sẽ không mở.';

  @override
  String get desktopLockOtherVersion => 'Khóa này được tạo bởi một phiên bản Kryfo khác mà phiên bản này không đọc được.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo cần một thư mục riêng trong bộ nhớ khi chạy, và máy tính này không có, nên Kryfo sẽ không mở.';

  @override
  String get inviteNotYet => 'Lời mời này chưa có hiệu lực. Hãy kiểm tra giờ trên điện thoại.';

  @override
  String get inviteNotYetDesk => 'Lời mời này chưa có hiệu lực. Hãy kiểm tra giờ trên máy tính.';

  @override
  String get inviteExpired => 'Lời mời này đã hết hạn. Hãy xin lời mời mới.';

  @override
  String get inviteDamaged => 'Lời mời này bị hỏng. Hãy xin lời mời mới.';

  @override
  String get helloSent => 'Đã gửi yêu cầu. Họ sẽ thấy khi trực tuyến.';

  @override
  String get inviteNeeds06 => 'Cần Kryfo 0.6 trở lên.';

  @override
  String get helloSentOld => 'Đã gửi yêu cầu. Nếu họ dùng Kryfo phiên bản cũ, họ cần cập nhật trước.';

  @override
  String get modesPickHow => 'Chọn cách tin nhắn của bạn được gửi đi. Bạn có thể đổi bất cứ lúc nào.';

  @override
  String get modesPrivate => 'Riêng tư';

  @override
  String get modesPrivateTag => 'Tor · cầu nối khi cần';

  @override
  String get modesPrivateLine => 'Không ai biết địa chỉ IP hay bạn là ai, kể cả máy chủ của chúng tôi. Tự tìm đường vượt qua chặn.';

  @override
  String get modesDefault => 'Mặc định';

  @override
  String get modesFastTag => 'Đi thẳng tới máy chủ của chúng tôi';

  @override
  String get modesFastLine => 'Bỏ qua Tor nên tin nhắn đến nhanh hơn và tốn ít pin hơn. Máy chủ của chúng tôi chỉ thấy địa chỉ IP của bạn khi bạn đang kết nối, và không bao giờ ghi lại hay giữ nó. Người liên hệ của bạn không bao giờ thấy nó. Mạng của bạn có thể thấy bạn kết nối tới Kryfo.';

  @override
  String get modesFastConnected => 'Nhanh · đã kết nối';

  @override
  String get modesFastConnecting => 'Nhanh · đang kết nối';

  @override
  String get modesFastDown => 'Nhanh · máy chủ của chúng tôi chưa phản hồi';

  @override
  String get modesBackupReady => 'Luôn có một máy dự phòng sẵn sàng, nên bạn vẫn kết nối dù một máy ngừng.';

  @override
  String get modesDetails => 'Chi tiết';

  @override
  String get modesBothLine => 'Cả hai đều mã hóa đầu cuối mọi tin nhắn. Chỉ khác ở chỗ ai có thể thấy địa chỉ IP của bạn.';

  @override
  String get modesConnectionBridges => 'Kết nối và cầu nối';

  @override
  String get modesWhatServersSee => 'Máy chủ của chúng tôi thấy được gì';

  @override
  String get serversTitle => 'Máy chủ của Nhanh';

  @override
  String get serversLine => 'Mỗi tin nhắn được gửi tới cả hai máy chủ cùng lúc. Máy nào trả lời trước sẽ chuyển nó, và máy kia thay thế nếu một máy ngừng.';

  @override
  String get serversOne => 'Máy chủ 1';

  @override
  String get serversTwo => 'Máy chủ 2 · nhà cung cấp thứ hai';

  @override
  String get serversConnected => 'Đã kết nối';

  @override
  String get serversConnecting => 'Đang kết nối';

  @override
  String get serversNotAnswering => 'Không phản hồi';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Nhanh hơn';

  @override
  String get serversBackups => 'Relay công cộng';

  @override
  String get serversBackupsLine => 'Được dùng khi Máy chủ 1 ngừng, và chỉ qua Tor, nên chúng không bao giờ thấy địa chỉ IP của bạn.';

  @override
  String get serversStandingBy => 'Đang chờ sẵn';

  @override
  String get serversInUse => 'Đang dùng';

  @override
  String get homeMergedTitle => 'Relay và Nhanh giờ đã là một';

  @override
  String get homeMergedLine => 'Bạn đang dùng Nhanh. Luôn có một máy chủ dự phòng sẵn sàng, nên bạn vẫn kết nối dù một máy ngừng. Máy chủ của chúng tôi thấy địa chỉ IP của bạn, không bao giờ thấy bạn nói gì.';

  @override
  String get homeMergedGotIt => 'Đã hiểu';

  @override
  String get homeMergedUsePrivate => 'Dùng Riêng tư thay thế';

  @override
  String get homeOursDownTitle => 'Máy chủ của chúng tôi chưa phản hồi';

  @override
  String get homeOursDownLine => 'Sau vài phút, khi Tor kết nối được, tin nhắn cũng đi qua relay công cộng, và trở lại qua máy chủ của chúng tôi ngay khi một máy phản hồi.';

  @override
  String get homeUsePrivate => 'Dùng Riêng tư';

  @override
  String get homeSwitchedToPrivate => 'Đã chuyển sang Riêng tư';

  @override
  String get homeUseFast => 'Dùng Nhanh';

  @override
  String get homeSwitchedToFastRoute => 'Đã chuyển sang Nhanh';

  @override
  String get bridgesBridgeFirstFastSeen => 'Để Kryfo tìm một cầu nối vượt qua được. Nhanh cũng dùng được, nhưng mạng này có thể thấy bạn kết nối tới Kryfo.';

  @override
  String get appServersNotAnswering => 'Máy chủ chưa phản hồi';

  @override
  String get settingsPrivateTor => 'Riêng tư · Tor';

  @override
  String get seenOurServers => 'Máy chủ Kryfo';

  @override
  String get seenOurServersCould => 'Máy chủ Kryfo có thể';

  @override
  String get seenIpWhy => 'Với Riêng tư, mọi thứ đi qua Tor và máy chủ của chúng tôi chỉ thấy một nút thoát, không bao giờ thấy bạn. Với Nhanh, kết nối đi thẳng tới hai máy chủ của chúng tôi: chúng thấy địa chỉ IP của bạn khi bạn đang kết nối và không lưu lại gì. Khi máy chủ đầu tiên ngừng, Nhanh dùng thêm relay công cộng, chỉ qua Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Sẽ bị xóa với mọi người.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Sẽ bị xóa với mọi người.';

  @override
  String get homeInviteSomeone => 'Mời bạn bè dùng Kryfo';

  @override
  String get onboardingInviteHeadline => 'Giờ thì, *mời một người*.';

  @override
  String get onboardingInviteLead => 'Gửi một liên kết qua bất kỳ ứng dụng nhắn tin nào.\nLiên kết mở Kryfo, hoặc chỉ chỗ tải về.';

  @override
  String get onboardingInviteSomeone => 'Mời một người →';

  @override
  String get onboardingInviteGettingReady => 'Đang chuẩn bị liên kết…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Thêm tôi trên Kryfo. Tên của tôi ở đó là $myId\n\nChạm để thêm tôi:\n$link\n\nChưa có Kryfo? Tải tại đây:\n$download\n\nKryfo là ứng dụng nhắn tin riêng tư. Không cần số điện thoại, không cần email.';
  }

  @override
  String get inviteNotReady => 'Liên kết của bạn sắp xong. Thử lại sau giây lát.';

  @override
  String get photoCropTitle => 'Di chuyển và thu phóng';

  @override
  String get photoCropUse => 'Dùng ảnh';

  @override
  String get photoCropLabel => 'Ảnh của bạn trong vòng tròn. Chụm để phóng to, kéo để di chuyển';

  @override
  String get photoCouldNotUse => 'Hãy thử ảnh khác. Không đọc được ảnh này.';

  @override
  String get photoTake => 'Chụp ảnh';

  @override
  String get photoChoose => 'Chọn từ thư viện';

  @override
  String get photoPickFace => 'Chọn khuôn mặt';

  @override
  String get photoView => 'Xem ảnh';

  @override
  String get photoRemove => 'Gỡ ảnh';

  @override
  String get photoYourPhoto => 'Ảnh của bạn';

  @override
  String get photoYourPhotoLine => 'Chỉ danh bạ của bạn thấy, được mã hóa đầu cuối.';

  @override
  String get photoSetTheirs => 'Đặt ảnh';

  @override
  String get photoChangeTheirs => 'Đổi ảnh';

  @override
  String get photoOnlyHere => 'Chỉ trên điện thoại này';

  @override
  String get photoOnlyHereDesk => 'Chỉ trên máy tính này';

  @override
  String photoForThem(Object name) {
    return 'Ảnh cho $name';
  }

  @override
  String get photoOnlyHereLine => 'Chỉ bạn thấy. Ảnh ở lại trên điện thoại này.';

  @override
  String get photoOnlyHereLineDesk => 'Chỉ bạn thấy. Ảnh ở lại trên máy tính này.';

  @override
  String photoOf(Object name) {
    return 'Ảnh của $name';
  }

  @override
  String get groupPhotoTitle => 'Ảnh nhóm';

  @override
  String get groupPhotoLine => 'Mọi người trong nhóm đều thấy, được mã hóa đầu cuối.';

  @override
  String get historyChatStaysShots => 'Cuộc trò chuyện này ở lại trên điện thoại của bạn vì đã chặn chụp màn hình trong đó.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name dùng phiên bản Kryfo cũ hơn. Hãy trả lời từ điện thoại của bạn cho đến khi họ cập nhật.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name chưa thể nhận tin nhắn từ máy tính này. Hãy trả lời từ điện thoại của bạn.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Đang chờ ứng dụng của $name nhận ra máy tính này. Tạm thời hãy trả lời từ điện thoại của bạn.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name đã lâu chưa nhắn tin. Tạm thời hãy trả lời từ điện thoại của bạn.';
  }

  @override
  String get linkedClearHereOnly => 'Mọi tin nhắn ở đây chỉ bị xóa khỏi máy tính này. Điện thoại của bạn vẫn giữ chúng.';

  @override
  String get linkedDeleteHereOnly => 'Mọi tin nhắn và liên hệ chỉ bị xóa khỏi máy tính này. Điện thoại của bạn vẫn giữ cuộc trò chuyện.';

  @override
  String get linkedBlockHereOnly => 'Tin nhắn của họ sẽ không đến máy tính này nữa. Họ không được báo. Hãy chặn họ trên điện thoại để tin nhắn cũng dừng ở đó.';

  @override
  String get historyCopyTitle => 'Lịch sử trò chuyện';

  @override
  String get historyCopyMaking => 'Đang chuẩn bị các cuộc trò chuyện';

  @override
  String get historyCopyMakingLine => 'Điện thoại đang gom những gì sẽ được sao chép. Sắp bắt đầu.';

  @override
  String get historyCopyGoing => 'Đang sao chép các cuộc trò chuyện';

  @override
  String get historyCopyGoingLine => 'Hãy giữ cả hai thiết bị trực tuyến cho đến khi xong.';

  @override
  String historyCopySize(Object size) {
    return 'Tổng cộng $size';
  }

  @override
  String get historyCopyWaiting => 'Đang chờ thiết bị kia';

  @override
  String get historyCopyWaitingLine => 'Việc sao chép tự tiếp tục khi cả hai thiết bị trực tuyến.';

  @override
  String get historyCopyPaused => 'Việc sao chép tạm nghỉ một chút';

  @override
  String get historyCopyPausedLine => 'Sẽ tiếp tục sau một phút.';

  @override
  String get historyCopyWhole => 'Mọi tin nhắn và tệp đã sang';

  @override
  String get historyCopyWholeLine => 'Không thiếu gì cả.';

  @override
  String get historyCopyRows => 'Danh bạ và nhóm của bạn đã sang';

  @override
  String get historyCopyRowsLine => 'Chúng đã sang mà không kèm tin nhắn nào. Tin nhắn mới hiện trên thiết bị từ bây giờ.';

  @override
  String get historyCopyGaps => 'Phần lớn cuộc trò chuyện đã sang';

  @override
  String get historyCopyGapsLine => 'Những cuộc trò chuyện này trên thiết bị mới có ít hơn trên điện thoại.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Tin nhắn: $got trên $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Tệp: $got trên $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mục ở lại trên điện thoại',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Quá lớn hoặc không đọc được để sao chép.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cuộc trò chuyện ở lại trên điện thoại',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'Việc sao chép đã dừng';

  @override
  String get historyCopyEndedLine => 'Sẽ không có thêm gì. Hãy liên kết lại thiết bị để có bản sao mới.';

  @override
  String get historyCopyFailed => 'Việc sao chép không thể hoàn tất';

  @override
  String get historyCopyFailedLine => 'Hãy liên kết lại thiết bị để có bản sao mới.';

  @override
  String get historyCopyStays => 'Ở lại trên điện thoại';

  @override
  String get historyCopySee => 'Xem bản sao';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chữ số',
      zero: 'Chưa có chữ số',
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
      other: '$countString ký tự',
      zero: 'Chưa có ký tự',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Tiến độ sao lưu';

  @override
  String get a11yRestoreProgress => 'Tiến độ khôi phục';

  @override
  String get a11yExportProgress => 'Tiến độ xuất';

  @override
  String get a11yLockFileProgress => 'Tiến độ khóa';

  @override
  String get a11yCleanProgress => 'Tiến độ làm sạch';

  @override
  String get a11yMessageActions => 'Thao tác với tin nhắn';

  @override
  String get a11yRecordVoiceNote => 'Ghi tin nhắn thoại';

  @override
  String get a11yRecording => 'Đang ghi âm';

  @override
  String a11yPhotoOn(String date) {
    return 'Ảnh, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Ảnh từ $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Video từ $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tin nhắn mới',
      one: 'Tin nhắn mới',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Chọn một cuộc trò chuyện';

  @override
  String get wideSelectChatLine => 'Chọn một cuộc trò chuyện trong danh sách để bắt đầu viết.';

  @override
  String get wideListWidth => 'Độ rộng danh sách trò chuyện';

  @override
  String transferDoneOf(String done, String total) {
    return '$done trên $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'còn chưa đến một phút';

  @override
  String transferLeftMinutes(String n) {
    return 'còn khoảng $n phút';
  }

  @override
  String transferLeftHours(String n) {
    return 'còn khoảng $n giờ';
  }

  @override
  String transferSending(String detail) {
    return 'Đang gửi · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Đang nhận · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Đang gửi và nhận · $detail';
  }

  @override
  String get transferPause => 'Tạm dừng';

  @override
  String get transferPauseDownload => 'Tạm dừng tải xuống';

  @override
  String get transferDownload => 'Tải xuống';

  @override
  String get transferResume => 'Tiếp tục';

  @override
  String get transferOnWifi => 'Tải qua Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'Đã tạm dừng · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Đang chờ Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Chạm để nhận';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Truyền tệp';

  @override
  String get transferChannel => 'Truyền tệp';

  @override
  String get transferChannelLine => 'Hiện khi tệp đang gửi hoặc tải xuống. Không bao giờ nêu tên cuộc trò chuyện hay tệp.';

  @override
  String get autoGetTitle => 'Tự động tải xuống';

  @override
  String get autoGetLine => 'Tệp đến mà không cần chạm, theo lựa chọn ở đây. Tệp đang chờ được giữ cho bạn trên máy chủ tệp, tối đa một tuần.';

  @override
  String get autoGetPhotos => 'Ảnh';

  @override
  String get autoGetVideos => 'Video';

  @override
  String get autoGetFiles => 'Tệp';

  @override
  String get autoGetAlways => 'Qua Wi-Fi và dữ liệu di động';

  @override
  String get autoGetWifi => 'Chỉ qua Wi-Fi';

  @override
  String get autoGetNever => 'Không bao giờ, tôi chạm để tải';

  @override
  String get autoGetVoice => 'Tin nhắn thoại luôn được tải xuống.';

  @override
  String get settingsFiles => 'Tệp';

  @override
  String get desktopLockAccountBody => 'Mọi thứ Kryfo lưu trên máy tính này đều được mã hóa. Kryfo mở bằng tài khoản người dùng của bạn.';

  @override
  String get desktopLockAddPassphrase => 'Thêm cụm mật khẩu';

  @override
  String get desktopLockWithoutPassphrase => 'Không có nó, bất kỳ ai dùng tài khoản người dùng của bạn đều mở được Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo không lưu được khóa của mình vào chùm chìa khóa của máy tính này. Hãy thêm cụm mật khẩu thay vào đó.';

  @override
  String get desktopKeyMissing => 'Tài khoản người dùng này không có khóa dữ liệu của Kryfo. Bản sao lưu Kryfo mang mọi thứ trở lại. Nếu bạn đã chuyển thư mục của Kryfo, hãy thêm cụm mật khẩu trên tài khoản người dùng nơi nó đến, rồi sao chép lại.';

  @override
  String get desktopKeyUnreachable => 'Lúc này Kryfo không lấy được khóa của mình trên máy tính này. Hãy mở khóa chùm chìa khóa nếu máy tính hỏi, rồi thử lại.';

  @override
  String get desktopPassRow => 'Cụm mật khẩu trên máy tính này';

  @override
  String get desktopPassWindowsAccount => 'Được khóa bằng tài khoản Windows của bạn';

  @override
  String get desktopPassKeyring => 'Được khóa bằng chùm chìa khóa của bạn';

  @override
  String get desktopPassOffBody => 'Kryfo mở bằng tài khoản người dùng của bạn.';

  @override
  String get desktopPassOnBody => 'Kryfo hỏi cụm mật khẩu này mỗi lần khởi động.';

  @override
  String get desktopPassChange => 'Đổi cụm mật khẩu';

  @override
  String get desktopPassRemove => 'Gỡ cụm mật khẩu';

  @override
  String get desktopPassCurrent => 'Cụm mật khẩu hiện tại';

  @override
  String get desktopPassNew => 'Cụm mật khẩu mới';

  @override
  String get desktopPassStays => 'Máy tính này không có chùm chìa khóa nào Kryfo dùng được, nên cụm mật khẩu vẫn giữ nguyên.';

  @override
  String get desktopPassAdded => 'Đã thêm cụm mật khẩu';

  @override
  String get desktopPassRemoved => 'Đã gỡ cụm mật khẩu';

  @override
  String get desktopPassChanged => 'Đã đổi cụm mật khẩu';

  @override
  String get desktopPassRemoveBody => 'Nhập cụm mật khẩu để gỡ nó. Sau đó Kryfo sẽ mở bằng tài khoản người dùng của bạn.';

  @override
  String get desktopKeyUnreachableWindows => 'Lúc này Kryfo không lấy được khóa của mình trong chip bảo mật của máy tính này. Hãy thử lại sau giây lát.';

  @override
  String get desktopLockAccountRefused => 'Kryfo không lưu được khóa của mình bằng tài khoản Windows của bạn. Hãy thêm cụm mật khẩu thay vào đó.';

  @override
  String get desktopPassStaysWindows => 'Kryfo không lưu được khóa của mình bằng tài khoản Windows của bạn, nên cụm mật khẩu vẫn giữ nguyên.';

  @override
  String get desktopBackupCardTitle => 'Thỉnh thoảng sao lưu';

  @override
  String get desktopBackupCardLine => 'Phòng khi có chuyện gì, bản sao lưu mang mọi thứ trở lại.';

  @override
  String get desktopBackupHint => 'Mang mọi thứ trở lại nếu có lúc máy tính này bị đặt lại.';

  @override
  String chatHealRestored(Object name) {
    return '$name đã cài đặt lại Kryfo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'Thiết bị của $name đã bắt đầu một phiên bảo mật mới';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Bạn đã xác minh $name trước đây. Không có gì được gửi cho đến khi bạn kiểm tra số hoặc tiếp tục trò chuyện. Tin nhắn của họ vẫn đến.';
  }

  @override
  String get chatKeepChatting => 'Tiếp tục trò chuyện';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name cần cập nhật Kryfo để tiếp tục trò chuyện';
  }

  @override
  String get restoreOlderTitle => 'Một số cuộc trò chuyện sẽ tạm dừng';

  @override
  String restoreOlderOne(Object name) {
    return '$name đang dùng phiên bản Kryfo cũ. Cuộc trò chuyện sẽ tạm dừng cho đến khi họ cập nhật.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first và $second đang dùng phiên bản Kryfo cũ. Các cuộc trò chuyện với họ sẽ tạm dừng cho đến khi họ cập nhật.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    return '$first, $second và $count người khác đang dùng phiên bản Kryfo cũ. Các cuộc trò chuyện với họ sẽ tạm dừng cho đến khi họ cập nhật.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alpha';
  }

  @override
  String get settingsDeskInTray => 'Đang chạy trong khay hệ thống';

  @override
  String get settingsDeskWhileOpen => 'Khi Kryfo đang mở';

  @override
  String get onboardingDeskRunTitle => 'Kryfo vẫn *chạy*.';

  @override
  String get onboardingDeskRunLead => 'Đóng cửa sổ thì Kryfo chờ trong khay hệ thống.\nTin nhắn vẫn tiếp tục đến.\nBạn có thể đổi cả hai trong Cài đặt, Thông báo.';

  @override
  String get savedLongPressAnyMessageDesk => 'Nhấp chuột phải vào một tin nhắn bất kỳ rồi chọn lưu để giữ nó ở đây.';

  @override
  String get chatFailedTapToRetryDesk => 'Thất bại · nhấp để thử lại';

  @override
  String get groupChatTapToRetryDesk => '! Nhấp để thử lại';

  @override
  String get chatDropHereToSend => 'Thả vào đây để gửi';

  @override
  String get chatDropHereToAdd => 'Thả vào đây để thêm';

  @override
  String trayRemove(String name) {
    return 'Gỡ $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Sẵn sàng gửi: $count';
  }

  @override
  String get trayPastedPicture => 'Ảnh đã dán';

  @override
  String get voiceSeeTranscription => 'Xem bản chép lời';

  @override
  String get voiceTranscribing => 'Đang chép lời…';

  @override
  String get voiceHideTranscription => 'Ẩn';

  @override
  String get voiceShowOriginalOnly => 'Chỉ xem bản gốc';

  @override
  String get voiceCouldNotTranscribe => 'Không nghe rõ lời';

  @override
  String get voiceNoSpeech => 'Không có lời nói trong tin nhắn này';

  @override
  String get voiceTxNoMemory => 'Hiện không đủ bộ nhớ trống';

  @override
  String get voiceTranscriptLabel => 'Bản chép lời';

  @override
  String get voiceSettingsTitle => 'Chép lời giọng nói';

  @override
  String get voiceOnRow => 'Chép lời tin nhắn thoại';

  @override
  String get voiceOnHint => 'Được đề xuất dưới mỗi tin nhắn thoại';

  @override
  String get voiceOffDeletes => 'Tắt mục này sẽ xóa các bản chép lời đã lưu.';

  @override
  String get voiceModelTitle => 'Mô hình giọng nói';

  @override
  String voiceModelLine(Object size) {
    return 'Một lần tải khoảng $size, cho mọi ngôn ngữ.';
  }

  @override
  String get voiceModelPrivacy => 'Được tải qua Tor và giữ trên điện thoại này. Tin nhắn thoại của bạn không bao giờ rời khỏi máy.';

  @override
  String get voiceModelPrivacyDesk => 'Được tải qua Tor và giữ trên máy tính này. Tin nhắn thoại của bạn không bao giờ rời khỏi máy.';

  @override
  String get voiceModelFailNoTor => 'Tor chưa kết nối. Mô hình chỉ được tải qua Tor, hãy thử lại khi đã kết nối.';

  @override
  String get voiceModelRemoveTitle => 'Gỡ mô hình giọng nói?';

  @override
  String get voiceModelRemoveLine => 'Các bản chép lời đã có vẫn giữ nguyên. Bản mới cần mô hình lại.';

  @override
  String get voiceKeptNote => 'Bản chép lời được lưu mã hóa cùng cuộc trò chuyện trên điện thoại này và bị xóa cùng nó.';

  @override
  String get voiceKeptNoteDesk => 'Bản chép lời được lưu mã hóa cùng cuộc trò chuyện trên máy tính này và bị xóa cùng nó.';

  @override
  String get voiceNotNow => 'Để sau';

  @override
  String get linkCheckWaitLine => 'Việc gửi sẽ chờ đến khi xác nhận máy tính này vẫn được liên kết.';

  @override
  String get unlinkedTitle => 'Thiết bị này đã hủy liên kết';

  @override
  String get unlinkedRemovedLine => 'Điện thoại của bạn đã gỡ thiết bị này khỏi tài khoản, nên Kryfo đã xóa mọi thứ nó lưu ở đây.';

  @override
  String get unlinkedUnusedLine => 'Thiết bị này không được mở trong 30 ngày, nên Kryfo đã xóa mọi thứ nó lưu ở đây.';

  @override
  String get unlinkedSilentLine => 'Thiết bị này không nhận được gì từ điện thoại của bạn trong 30 ngày, nên Kryfo đã xóa mọi thứ nó lưu ở đây.';

  @override
  String get unlinkedClockLine => 'Đồng hồ của thiết bị bị chỉnh lùi, nên Kryfo đã xóa mọi thứ nó lưu ở đây để giữ an toàn cho các cuộc trò chuyện của bạn.';

  @override
  String get unlinkedBrokenLine => 'Kryfo không biết được thiết bị này được mở lần cuối khi nào, nên đã xóa mọi thứ nó lưu ở đây để giữ an toàn cho các cuộc trò chuyện của bạn.';

  @override
  String get unlinkedSelfLine => 'Bạn đã hủy liên kết thiết bị này, nên Kryfo đã xóa mọi thứ nó lưu ở đây.';

  @override
  String get unlinkedAgainLine => 'Điện thoại của bạn vẫn giữ các cuộc trò chuyện. Để dùng lại Kryfo ở đây, hãy liên kết thiết bị này với điện thoại.';

  @override
  String get unlinkedClose => 'Đóng Kryfo';

  @override
  String get devicesLeave => 'Hủy liên kết thiết bị này';

  @override
  String get devicesLeaveTitle => 'Hủy liên kết thiết bị này?';

  @override
  String get devicesLeaveLine => 'Kryfo sẽ báo cho điện thoại của bạn và xóa mọi thứ nó lưu ở đây. Điện thoại vẫn giữ các cuộc trò chuyện của bạn.';

  @override
  String get devicesLeaveYes => 'Hủy liên kết và xóa';

  @override
  String get devicesGoneNotice => 'Đã gỡ thiết bị';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name đã bị gỡ khỏi tài khoản của bạn vào $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name không được dùng trong 30 ngày, nên đã bị gỡ khỏi tài khoản của bạn vào $date.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name đã tự hủy liên kết vào $date và xóa những gì nó lưu.';
  }

  @override
  String get devicesChangedNotice => 'Thiết bị của bạn đã thay đổi';

  @override
  String get devicesChangedLine => 'Mở Thiết bị đã liên kết để xem những gì đã thay đổi.';

  @override
  String get devicesUnknownNotice => 'Thiết bị được liên kết ở nơi khác';

  @override
  String get devicesUnknownLine => 'Một bản Kryfo khác đã liên kết một thiết bị với tài khoản của bạn. Điện thoại này đã gỡ nó khỏi danh sách của bạn.';

  @override
  String get albumPrevious => 'Trước';

  @override
  String get albumNext => 'Tiếp';

  @override
  String get notesHoldHintDesk => 'Nhấp chuột phải vào một ghi chú để sao chép hoặc xóa.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Chưa có gì được ghim ở đây. Nhấp chuột phải vào một tin nhắn và chọn Ghim, tin nhắn sẽ nằm ở đây cho mọi người trong cuộc trò chuyện.';

  @override
  String get chatGalleryDesk => 'Hình ảnh';

  @override
  String get groupChatGalleryDesk => 'Hình ảnh';

  @override
  String get photoChooseDesk => 'Chọn một tệp hình ảnh';

  @override
  String get wallpaperFromYourPhotosDesk => 'Từ một tệp hình ảnh';

  @override
  String get notificationsSoundAndVibrationDesk => 'Âm thanh';

  @override
  String get notificationsDeskSound => 'Âm thanh thông báo';

  @override
  String get notificationsDeskSoundKryfo => 'Âm thanh Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Âm thanh hệ thống';

  @override
  String get notificationsPlaySoundHint => 'Với mỗi thông báo trên máy tính này';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Chia sẻ cầu nối $n';
  }

  @override
  String get bridgesShareThisBridge => 'Chia sẻ cầu nối này';

  @override
  String get bridgesShareItPrivately => 'Hãy chia sẻ riêng với người bạn tin tưởng. Cầu nối không đăng ở trang công khai sẽ dùng được lâu hơn.';

  @override
  String get bridgesCopyBridge => 'Sao chép cầu nối';

  @override
  String get bridgesBridgeCopied => 'Đã sao chép cầu nối';

  @override
  String get bridgesSendBridgeTo => 'Gửi cầu nối cho';

  @override
  String get linkedAddOnPhone => 'Thêm người trên điện thoại của bạn. Họ cũng hiện ở đây.';

  @override
  String get linkedGroupOnPhone => 'Tạo nhóm trên điện thoại của bạn. Chúng cũng hiện ở đây.';

  @override
  String get linkedLinkOnPhone => 'Mở liên kết này trên điện thoại của bạn.';

  @override
  String get linkedDoOnPhone => 'Hãy làm việc này trên điện thoại của bạn.';

  @override
  String get linkedAskSent => 'Đã gửi tới điện thoại của bạn. Họ sẽ hiện ở đây khi điện thoại thêm xong.';

  @override
  String linkedAskAdded(String name) {
    return '$name đã có trong danh sách liên hệ của bạn.';
  }

  @override
  String get linkedGroupAskSent => 'Đã gửi tới điện thoại của bạn. Nhóm sẽ hiện ở đây khi điện thoại tạo xong.';

  @override
  String get linkedChangeAskSent => 'Đã gửi tới điện thoại của bạn. Thay đổi sẽ hiện ở đây khi điện thoại thực hiện xong.';

  @override
  String linkedGroupMade(String name) {
    return '$name giờ đã có trong các nhóm của bạn.';
  }

  @override
  String get linkedRemoveOnPhone => 'Xóa người trên điện thoại của bạn.';

  @override
  String get groupMadeFromComputer => 'Được tạo từ máy tính của bạn.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Được tạo từ $name.';
  }

  @override
  String get tipsTitle => 'Ủng hộ Kryfo';

  @override
  String get tipsHeadline => 'Giữ Kryfo *miễn phí cho mọi người*';

  @override
  String get tipsLine => 'Không quảng cáo, không nhà đầu tư, không tài khoản. Tiền tip giúp trả cho máy chủ và công sức làm Kryfo.';

  @override
  String get tipsLeave => 'Gửi tiền tip';

  @override
  String get tipsYours => 'Của bạn';

  @override
  String get tipsAsking => 'Đang hỏi giá từ Google Play';

  @override
  String get tipsBadgeOnly => 'Tiền tip mang lại cho bạn một huy hiệu người ủng hộ và không gì khác. Mọi thứ trong Kryfo vẫn miễn phí cho mọi người, dù có tip hay không.';

  @override
  String get tipsThroughPlay => 'Thanh toán đi qua Google Play. Chúng tôi không bao giờ thấy thông tin thẻ hay tên của bạn.';

  @override
  String get tipsBadgeStays => 'Huy hiệu nằm trên điện thoại này. Trong Tôi, bạn chọn có hiện nó không và danh bạ của bạn có thấy nó không.';

  @override
  String get tipsRestore => 'Khôi phục huy hiệu của tôi';

  @override
  String get tipsRestoreLine => 'Đã từng gửi tip? Huy hiệu của bạn quay lại trên bất kỳ điện thoại nào đăng nhập cùng tài khoản Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Huy hiệu người ủng hộ của bạn đã quay lại',
        'patron': 'Huy hiệu nhà bảo trợ của bạn đã quay lại',
        'guardian': 'Huy hiệu người bảo hộ của bạn đã quay lại',
        'other': 'Huy hiệu người ủng hộ của bạn đã quay lại',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Tài khoản Google này chưa có khoản tip nào';

  @override
  String get tipsUnavailable => 'Tiền tip đi qua Google Play. Chúng sẽ hiện ở đây ngay khi Google Play chạy trên điện thoại này.';

  @override
  String get tipsSoon => 'Tiền tip sắp có ở đây.';

  @override
  String get tipsPending => 'Google Play vẫn đang hoàn tất thanh toán của bạn. Huy hiệu sẽ đến ngay khi thanh toán xong.';

  @override
  String get tipsFailed => 'Google Play chưa hoàn tất thanh toán. Hãy thử lại sau giây lát.';

  @override
  String get tipsThanks => 'Cảm ơn bạn';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Giờ bạn đã có huy hiệu người ủng hộ. Nó không mở khóa gì khác: mọi thứ trong Kryfo vẫn miễn phí cho mọi người.',
        'patron': 'Giờ bạn đã có huy hiệu nhà bảo trợ. Nó không mở khóa gì khác: mọi thứ trong Kryfo vẫn miễn phí cho mọi người.',
        'guardian': 'Giờ bạn đã có huy hiệu người bảo hộ. Nó không mở khóa gì khác: mọi thứ trong Kryfo vẫn miễn phí cho mọi người.',
        'other': 'Giờ bạn đã có huy hiệu người ủng hộ. Nó không mở khóa gì khác: mọi thứ trong Kryfo vẫn miễn phí cho mọi người.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Cảm ơn bạn vì tiền tip. Bạn giữ huy hiệu người ủng hộ, huy hiệu cao hơn.',
        'patron': 'Cảm ơn bạn vì tiền tip. Bạn giữ huy hiệu nhà bảo trợ, huy hiệu cao hơn.',
        'guardian': 'Cảm ơn bạn vì tiền tip. Bạn giữ huy hiệu người bảo hộ, huy hiệu cao hơn.',
        'other': 'Cảm ơn bạn vì tiền tip. Bạn giữ huy hiệu người ủng hộ, huy hiệu cao hơn.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Gửi tiền tip để Kryfo luôn độc lập';

  @override
  String chatDeviceLinked(Object name) {
    return '$name đã liên kết một thiết bị mới';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name đã gỡ một thiết bị';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Không thể kiểm tra danh sách thiết bị của $name';
  }

  @override
  String get notesDropToKeep => 'Thả vào đây để giữ lại';

  @override
  String get notesKeepAnything => 'Giữ chữ, ảnh và tệp ở đây. Chúng hiện trên mọi thiết bị của bạn.';

  @override
  String get notesGoneEverywhere => 'Ghi chú sẽ bị xóa vĩnh viễn khỏi mọi thiết bị của bạn.';

  @override
  String get notesDeleteAllEverywhere => 'Mọi ghi chú sẽ bị xóa vĩnh viễn khỏi mọi thiết bị của bạn.';

  @override
  String get notesDeleteAllHereOnly => 'Mọi ghi chú chỉ bị xóa khỏi thiết bị này. Điện thoại của bạn vẫn giữ chúng.';

  @override
  String get notesAddItem => 'Thêm ảnh hoặc tệp';

  @override
  String get notesVoiceNotKept => 'Tin nhắn thoại của bạn chưa được giữ lại';

  @override
  String get handleOlderKryfo => 'Họ đang dùng Kryfo phiên bản cũ. Hãy nhờ họ cập nhật, rồi thêm họ.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name đang dùng Kryfo phiên bản cũ. Họ cần cập nhật để nhận tin nhắn ở đây.';
  }

  @override
  String get groupMembersNeedUpdate => 'Một số thành viên đang dùng Kryfo phiên bản cũ. Họ cần cập nhật để nhận tin nhắn ở đây.';

  @override
  String get onboardingAlwaysOnNotice => 'Android cần một thông báo im lặng luôn hiện để tin nhắn vẫn đến khi Kryfo đã đóng.';

  @override
  String get toolsSendToAChat => 'Gửi vào một cuộc trò chuyện';

  @override
  String get toolsOneFileAtATime => 'Mỗi lần một tệp';

  @override
  String get toolsLockThisFile => 'Khóa tệp này';

  @override
  String get toolsLockThisFileLine => 'Kryfo có thể khóa nó bằng mật khẩu, để chỉ người biết mật khẩu mới mở được.';

  @override
  String get toolsDropHere => 'Thả tệp vào đây để mở trong một công cụ';

  @override
  String get toolsCopyPicture => 'Sao chép ảnh';

  @override
  String get toolsPictureCopied => 'Đã sao chép ảnh';

  @override
  String get toolsCouldNotCopy => 'Không sao chép được ảnh';

  @override
  String get cleanNotYetHere => 'Ảnh này chưa làm sạch được ở đây';

  @override
  String get cleanNotYetHereLine => 'Một bản cập nhật sắp tới sẽ làm sạch những ảnh như thế này trên máy tính. Ảnh của bạn vẫn y như cũ.';

  @override
  String get deskLinkRowHint => 'Dùng Kryfo trên điện thoại của bạn ở đây';

  @override
  String get deskLinkHead => 'Dùng Kryfo của điện thoại ở đây';

  @override
  String get deskLinkLine => 'Máy tính này sau đó hiện các cuộc trò chuyện và danh bạ trên điện thoại của bạn và gửi với tư cách là bạn.';

  @override
  String get deskLinkGoesTitle => 'Trước hết, máy tính này được xóa';

  @override
  String get deskLinkGoesLine => 'Danh tính riêng của nó, các cuộc trò chuyện và danh bạ trên máy tính này bị xóa. Trò chuyện ẩn, phần ngụy trang và Ghi chú riêng cũng bị xóa. Các tệp bạn đã lưu vào thư mục của mình vẫn còn.';

  @override
  String get deskLinkBackupRow => 'Sao lưu trước';

  @override
  String get deskLinkBackupHint => 'Giữ các cuộc trò chuyện của máy tính này trong một tệp, với cụm mật khẩu từ 12 ký tự trở lên';

  @override
  String get deskLinkConfirmLine => 'Danh tính và các cuộc trò chuyện của máy tính này bị xóa. Sau đó Kryfo mở lại với mã để quét.';

  @override
  String get deskLinkConfirmYes => 'Xóa và liên kết';

  @override
  String get deskLinkReplace => 'Thay danh tính của máy tính này';

  @override
  String get deskLinkErasing => 'Đang xóa máy tính này';

  @override
  String get deskLinkErasingLine => 'Kryfo sẽ mở lại ngay với mã để quét.';

  @override
  String get deskLinkNotStarted => 'Không thể bắt đầu liên kết. Hãy thử lại sau.';

  @override
  String get settingsLinkedToYourPhone => 'Đã liên kết với điện thoại của bạn';

  @override
  String get settingsLinkedPhoneHint => 'Bản sao lưu và lời mời ở lại trên điện thoại';

  @override
  String get settingsUnlinkComputer => 'Hủy liên kết máy tính này';

  @override
  String get settingsUnlinkComputerTitle => 'Hủy liên kết máy tính này?';

  @override
  String get settingsUnlinkComputerLine => 'Các cuộc trò chuyện trên máy tính này bị xóa. Điện thoại của bạn giữ mọi thứ.';

  @override
  String get metaReaderColourProfileName => 'tên hồ sơ màu';

  @override
  String get cleanPixelMarksStay => 'Dấu ẩn trong chính các điểm ảnh, như hình mờ ẩn của công cụ tạo ảnh, và mọi thứ nhìn thấy trong ảnh vẫn giữ nguyên.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Tải $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Đang tải $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Đang chờ Wi-Fi để tải $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Chưa hỗ trợ dịch tin nhắn từ $language';
  }

  @override
  String get translateWaitsWifi => 'Đang chờ Wi-Fi. Việc tải sẽ tự bắt đầu khi điện thoại này dùng Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Đang chờ Wi-Fi. Việc tải sẽ tự bắt đầu khi máy tính này dùng Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Đang chờ Wi-Fi';

  @override
  String get translateWaitingTor => 'Đang chờ Tor';

  @override
  String get translateStalled => 'Không nhận được gì trong một phút. Vẫn đang thử.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Tin nhắn được dịch trên điện thoại này và không bao giờ rời khỏi nó. Việc này cần gói ngôn ngữ $language và $other, tổng cộng khoảng $size, tải một lần qua Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Tin nhắn được dịch trên máy tính này và không bao giờ rời khỏi nó. Việc này cần gói ngôn ngữ $language và $other, tổng cộng khoảng $size, tải một lần qua Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Tin nhắn được dịch trên điện thoại này và không bao giờ rời khỏi nó. Việc này cần gói ngôn ngữ $language và $other, tổng cộng khoảng $size, tải một lần từ máy chủ của chúng tôi.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Tin nhắn được dịch trên máy tính này và không bao giờ rời khỏi nó. Việc này cần gói ngôn ngữ $language và $other, tổng cộng khoảng $size, tải một lần từ máy chủ của chúng tôi.';
  }

  @override
  String get translateLanguagesHint => 'Mỗi ngôn ngữ tải một lần, sau đó dịch trên điện thoại này';

  @override
  String get translateLanguagesHintDesk => 'Mỗi ngôn ngữ tải một lần, sau đó dịch trên máy tính này';

  @override
  String get translateSuggested => 'Đề xuất';

  @override
  String get translateMoreLanguages => 'Thêm ngôn ngữ';

  @override
  String get translateWaysBoth => 'Dịch qua lại với tiếng Anh';

  @override
  String get translateWaysInto => 'Chỉ dịch sang tiếng Anh';

  @override
  String get translateWaysFrom => 'Chỉ dịch từ tiếng Anh';

  @override
  String get translateGet => 'Tải xuống';

  @override
  String get translateRemove => 'Gỡ';

  @override
  String translateRemoveTitle(Object language) {
    return 'Gỡ $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Việc này giải phóng $size. Các bản dịch đã lưu bằng gói này cũng bị xóa. Bạn có thể tải lại bất cứ lúc nào.';
  }

  @override
  String get translateResumeShort => 'Tiếp tục';

  @override
  String get translateTagApp => 'Ngôn ngữ ứng dụng';

  @override
  String get translateTagRead => 'Bạn đọc được';

  @override
  String get chatInboxAnswerFromPhone => 'Hãy trả lời cuộc trò chuyện này từ điện thoại của bạn.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Sẽ gửi khi điện thoại của bạn trực tuyến.';

  @override
  String get chatInboxFilesFromPhone => 'Hãy gửi tệp từ điện thoại của bạn.';

  @override
  String get devicesManyAnswersNotice => 'Hãy kiểm tra máy tính của bạn';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name đã cố gửi hơn $count câu trả lời trong một giờ. Nếu đó không phải bạn, hãy gỡ thiết bị đó.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name đã cố xóa hơn $count tin nhắn của bạn trong một giờ. Nếu đó không phải bạn, hãy gỡ thiết bị đó.';
  }

  @override
  String get fileViewInKryfo => 'Xem trong Kryfo';

  @override
  String get fileOpenWith => 'Mở bằng…';

  @override
  String get fileOpenWithNote => 'Ứng dụng kia có thể thấy tệp này. Đến lúc đó Kryfo vẫn giữ nó được mã hóa.';

  @override
  String get fileOtherAppKeepsCopy => 'Ứng dụng kia sẽ giữ một bản sao.';

  @override
  String fileFrom(String name) {
    return 'Từ $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n dòng',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Tệp này không phải văn bản. Bạn có thể lưu hoặc mở nó bằng ứng dụng khác.';

  @override
  String fileShowsFirst(String size) {
    return 'Đây là $size đầu tiên. Hãy lưu tệp để đọc toàn bộ.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n trang',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Trang $page';
  }

  @override
  String get fileSearchIn => 'Tìm trong tệp';

  @override
  String get fileSearchHint => 'Tìm từ trong PDF này';

  @override
  String get fileCopyOutside => 'Một bản sao được lưu bên ngoài Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n trang tính',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n trang chiếu',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Tìm trong tệp này';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n hàng',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Xem dạng bảng';

  @override
  String get fileShowText => 'Xem dạng văn bản';

  @override
  String fileTableRow(String n) {
    return 'Hàng $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Đây là $n hàng đầu tiên. Ứng dụng khác có thể mở tất cả.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Đây là $n cột đầu tiên. Ứng dụng khác có thể mở tất cả.';
  }

  @override
  String get filePictureNotHere => 'Kryfo không hiển thị được ảnh này ở đây. Bạn có thể lưu hoặc mở nó bằng ứng dụng khác.';

  @override
  String get fileSvgSimple => 'Hiển thị ở dạng đơn giản. Ứng dụng khác hiển thị mọi chi tiết.';

  @override
  String get fileZoomIn => 'Phóng to';

  @override
  String get fileZoomOut => 'Thu nhỏ';

  @override
  String get filePdfLocked => 'PDF này có mật khẩu. Hãy mở bằng ứng dụng khác để đọc.';

  @override
  String get filePdfUnreadable => 'Kryfo không hiển thị được PDF này. Bạn có thể lưu hoặc mở nó bằng ứng dụng khác.';

  @override
  String get soundOpenPlayer => 'Mở trình phát';

  @override
  String get soundSpeed => 'Tốc độ phát';

  @override
  String get soundClosePlayer => 'Đóng trình phát';

  @override
  String get soundPlayingInKryfo => 'Đang phát trong Kryfo';

  @override
  String get soundBack15 => 'Lùi 15 giây';

  @override
  String get soundForward15 => 'Tiến 15 giây';

  @override
  String get soundRepeat => 'Lặp lại';

  @override
  String get soundUpNext => 'Tiếp theo';

  @override
  String soundVoiceFrom(String name) {
    return 'Tin nhắn thoại từ $name';
  }

  @override
  String get sendSheetTo => 'Gửi cho';

  @override
  String get sendSheetCleaned => 'Được làm sạch trước khi gửi';

  @override
  String get sendSheetCleanedSome => 'Ảnh và video được làm sạch';

  @override
  String get sendSheetFiles => 'Tệp';

  @override
  String get sendSheetRecent => 'Gần đây';

  @override
  String get sendSheetChoosePhotos => 'Chọn ảnh và video';

  @override
  String get sendSheetBrowseFiles => 'Duyệt mọi tệp trên điện thoại này';

  @override
  String get sendSheetNoRecent => 'Các tệp bạn gửi và nhận trong cuộc trò chuyện sẽ hiện ở đây.';

  @override
  String sendSheetChosen(String n) {
    return 'Đã chọn, số $n';
  }

  @override
  String get sendSheetAsFile => 'Gửi dưới dạng tệp';

  @override
  String get sendSheetAsFileLine => 'Chất lượng gốc, không nén';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gửi $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Đã chia sẻ với $name';
  }

  @override
  String sharedIn(String name) {
    return 'Đã chia sẻ trong $name';
  }

  @override
  String get sharedTabMedia => 'Ảnh';

  @override
  String get sharedTabFiles => 'Tệp';

  @override
  String get sharedTabVoice => 'Thoại';

  @override
  String get sharedTabLinks => 'Liên kết';

  @override
  String get sharedNoPhotos => 'Ảnh gửi trong cuộc trò chuyện này sẽ hiện ở đây.';

  @override
  String get sharedNoFiles => 'Tệp gửi trong cuộc trò chuyện này sẽ hiện ở đây.';

  @override
  String get sharedNoVoice => 'Tin nhắn thoại trong cuộc trò chuyện này sẽ hiện ở đây.';

  @override
  String get sharedNoLinks => 'Liên kết gửi trong cuộc trò chuyện này sẽ hiện ở đây.';

  @override
  String get sharedYourVoice => 'Tin nhắn thoại của bạn';

  @override
  String get sharedOpensLink => 'Mở liên kết trong ứng dụng khác';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Tốc độ phát $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at trên $total';
  }

  @override
  String get chatReactHeart => 'Thả tim';

  @override
  String get homeDraftLabel => 'Bản nháp:';

  @override
  String homeDraftA11y(String text) {
    return 'Bản nháp: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle còn trống, dùng tên này';
  }

  @override
  String get notifRequestsChannel => 'Yêu cầu nhắn tin';

  @override
  String get notifRequestsChannelLine => 'Tin nhắn đầu tiên từ những người bạn chưa thêm';

  @override
  String get notifRequestPopups => 'Thông báo nổi cho yêu cầu nhắn tin';

  @override
  String get notifRequestPopupsHint => 'Bật: yêu cầu mới hiện lên kèm âm thanh. Tắt: yêu cầu nằm yên trong thông báo của bạn.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Mở cuộc trò chuyện';

  @override
  String bannerOpenWith(String name) {
    return 'Mở cuộc trò chuyện với $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tin nhắn mới',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Gửi không âm thanh';

  @override
  String get composerSendHoldHint => 'Nhấn giữ để xem thêm tùy chọn';

  @override
  String get homeGroupShotsLine => 'Tin nhắn';

  @override
  String get autoGetFilesWait => 'Tệp được tải về khi bạn chạm vào.';

  @override
  String fileSetGetAll(String size) {
    return 'Tải tất cả · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Đang tải $done/$total';
  }

  @override
  String fileUntil(String date) {
    return 'đến $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n mục để gửi',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Nhấn giữ tệp để đổi tên. Mọi tệp đều được làm sạch trước khi gửi.';

  @override
  String get trayHintSome => 'Nhấn giữ tệp để đổi tên. Ảnh và video được làm sạch. Các tệp khác được gửi nguyên trạng.';

  @override
  String get trayTimeSoon => 'Dưới một phút qua Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Khoảng $n phút qua Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Dưới một phút';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Khoảng $n phút';
  }

  @override
  String get torNeedsTrying => 'Cần kết nối Tor, đang thử…';

  @override
  String trayMost(String size) {
    return 'tối đa $size mỗi tệp';
  }

  @override
  String get trayRenameHint => 'Nhấn giữ để đổi tên';

  @override
  String get trayRenameTitle => 'Đổi tên tệp';

  @override
  String get traySpoiler => 'Ẩn';

  @override
  String get filesSearchHint => 'Tìm tệp theo tên';

  @override
  String get filesClearSearch => 'Xóa tìm kiếm';

  @override
  String get filesAllTypes => 'Mọi loại';

  @override
  String get filesTypeTitle => 'Hiện tệp loại';

  @override
  String get filesTypeDocs => 'Tài liệu';

  @override
  String get filesTypeCode => 'Mã và văn bản';

  @override
  String get filesTypeAudio => 'Âm thanh';

  @override
  String get filesTypeVideo => 'Video';

  @override
  String get filesTypeArchives => 'Tệp nén';

  @override
  String get filesTypeOther => 'Tệp khác';

  @override
  String get filesFromAnyone => 'Từ mọi người';

  @override
  String filesFrom(String name) {
    return 'Từ: $name';
  }

  @override
  String get filesFromTitle => 'Hiện tệp từ';

  @override
  String get filesSomeone => 'Một thành viên';

  @override
  String get filesNewest => 'Mới nhất';

  @override
  String get filesOldest => 'Cũ nhất';

  @override
  String get filesLargest => 'Lớn nhất';

  @override
  String get filesOrderTitle => 'Sắp xếp tệp theo';

  @override
  String get filesOnPhone => 'Trên điện thoại này';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n tệp',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Thử tên hoặc bộ lọc khác.';

  @override
  String get filesOpen => 'Mở';

  @override
  String get filesShowInChat => 'Xem trong cuộc trò chuyện';

  @override
  String get spoilerLabel => 'Ảnh bị ẩn';

  @override
  String get spoilerTapToSee => 'Chạm để xem';

  @override
  String get selectStart => 'Chọn';

  @override
  String get selectDone => 'Dừng chọn';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $n',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Gỡ bản tải về';

  @override
  String get filesRemoveDownloadLine => 'Thao tác này giải phóng dung lượng trên điện thoại này. Tin nhắn vẫn còn. Không thể tải lại tệp: hãy nhờ gửi lại nếu bạn cần.';

  @override
  String get filesRemoveDownloadYes => 'Gỡ';

  @override
  String get fileNotHere => 'Đã gỡ khỏi điện thoại này';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bỏ $n tệp?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Chưa có gì được gửi.';

  @override
  String get sendSheetDiscard => 'Bỏ';

  @override
  String get sendSheetKeep => 'Giữ lại';

  @override
  String get fileDocUnreadable => 'Không thể hiển thị tài liệu này tại đây. Bạn có thể lưu hoặc mở bằng ứng dụng khác.';

  @override
  String get fileDocCut => 'Phần còn lại của tài liệu quá dài để hiển thị tại đây.';

  @override
  String get mediaProgressPreparingNow => 'Đang chuẩn bị';

  @override
  String get mediaProgressFinishing => 'Đang hoàn tất';

  @override
  String archiveMore(String n) {
    return '+ $n mục khác';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size khi giải nén';
  }

  @override
  String get archiveProtected => 'Được bảo vệ';

  @override
  String get settingsShareMenu => 'Hiện cuộc trò chuyện trong menu chia sẻ';

  @override
  String get settingsShareMenuHint => 'Các cuộc trò chuyện gần đây hiện theo tên khi bạn chia sẻ từ ứng dụng khác.';

  @override
  String get settingsShareMenuHintLocked => 'Các cuộc trò chuyện gần đây chỉ hiện theo tên trong menu chia sẻ của ứng dụng khác khi Kryfo đang mở khóa.';

  @override
  String get settingsShareMenuDisguised => 'Các cuộc trò chuyện của bạn ở ngoài menu chia sẻ khi Kryfo dùng biểu tượng khác.';

  @override
  String get connCheckTitle => 'Kiểm tra kết nối của tôi';

  @override
  String get connCheckLine => 'Đây là tất cả những gì sẽ được chia sẻ: Tor ra ngoài từ đây bằng cách nào, mất bao lâu và cách nào không qua được. Không có địa chỉ IP, không có vị trí, không có dòng cầu nối, không có mã nhận dạng thiết bị. Không có gì rời đi cho đến khi bạn sao chép hoặc gửi.';

  @override
  String get connCheckEnglish => 'Bản kiểm tra bằng tiếng Anh để đọc giống nhau ở mọi nơi.';

  @override
  String get connCheckAgain => 'Kiểm tra lại';

  @override
  String get connCheckSend => 'Gửi cho Marios';

  @override
  String get storyRow => 'Chia sẻ câu chuyện của bạn';

  @override
  String get storyHint => 'Vì sao bạn dùng Kryfo, bằng lời của chính bạn. Câu chuyện chỉ được chia sẻ khi bạn đồng ý.';

  @override
  String get storyHintAnon => 'Vì sao bạn dùng Kryfo, bằng lời của chính bạn. Bạn có thể viết ẩn danh, và câu chuyện chỉ được chia sẻ khi bạn đồng ý.';

  @override
  String get storyTemplate => 'Vì sao tôi dùng Kryfo:\n\nNhững gì bị chặn ở nơi tôi sống:\n\nKhu vực (không bắt buộc):\n';

  @override
  String get chatFindingMessage => 'Đang tìm tin nhắn';

  @override
  String get chatMessageGone => 'Tin nhắn đó không còn nữa.';

  @override
  String get gifFavTab => 'Yêu thích';

  @override
  String get gifFavAdd => 'Thêm vào yêu thích';

  @override
  String get gifFavAdded => 'Đã thêm vào yêu thích';

  @override
  String get gifFavCouldNotAdd => 'Không thêm vào yêu thích được. Hãy thử lại.';

  @override
  String get gifFavRemove => 'Bỏ khỏi yêu thích';

  @override
  String get gifFavRemoved => 'Đã bỏ khỏi yêu thích';

  @override
  String get gifFavEdit => 'Sửa mục yêu thích';

  @override
  String get gifFavEditTitle => 'Mục *yêu thích* của bạn';

  @override
  String get gifFavEditHint => 'Giữ và kéo để sắp xếp. Chạm dấu chéo để bỏ.';

  @override
  String get gifFavKept => 'Lưu trên điện thoại này, đã mã hóa. Dùng được khi tắt tìm GIF.';

  @override
  String get gifFavKeptDesk => 'Lưu trên máy tính này, đã mã hóa. Dùng được khi tắt tìm GIF.';

  @override
  String get gifFavEmptyTitle => 'Chưa có mục yêu thích';

  @override
  String get gifFavEmptyLine => 'Giữ một GIF trong cuộc trò chuyện hoặc trong GIF để thêm vào đây.';

  @override
  String get gifFavMoveEarlier => 'Chuyển lên trước';

  @override
  String get gifFavMoveLater => 'Chuyển ra sau';

  @override
  String gifFavTileA11y(String number) {
    return 'GIF yêu thích $number';
  }

  @override
  String get groupPhotoRowHint => 'Mọi người trong nhóm đều thấy';

  @override
  String get groupPhotoYouChanged => 'Bạn đã đổi ảnh nhóm';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name đã đổi ảnh nhóm';
  }

  @override
  String get groupPhotoYouRemoved => 'Bạn đã gỡ ảnh nhóm';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name đã gỡ ảnh nhóm';
  }

  @override
  String get docTraceNames => 'tên tác giả';

  @override
  String get docTraceDates => 'ngày giờ';

  @override
  String get docTraceApp => 'tên ứng dụng và thiết bị';

  @override
  String get docTraceHistory => 'lịch sử chỉnh sửa';

  @override
  String get docTracePaths => 'đường dẫn thư mục';

  @override
  String get docTracePreview => 'ảnh xem trước';

  @override
  String get docTraceTags => 'thông tin bài hát';

  @override
  String get docTracePhotoDetails => 'thông tin ảnh';

  @override
  String get docTraceOther => 'thông tin ẩn khác';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Đã làm sạch trước khi gửi: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Gửi nguyên trạng?';

  @override
  String get docCantCleanLine => 'Kryfo không làm sạch được tệp này. Tệp sẽ được gửi nguyên trạng.';

  @override
  String get docCantCleanLocked => 'Tệp được bảo vệ bằng mật khẩu nên Kryfo không làm sạch được. Tệp sẽ được gửi nguyên trạng.';

  @override
  String get docCantCleanSigned => 'Tệp có chữ ký số, làm sạch sẽ làm hỏng chữ ký. Tệp sẽ được gửi nguyên trạng.';

  @override
  String get docCantCleanPhoto => 'Kryfo không làm sạch được ảnh này. Ảnh sẽ được gửi nguyên trạng.';

  @override
  String get docSendAsItIs => 'Gửi nguyên trạng';

  @override
  String get deskBarMinimize => 'Thu nhỏ';

  @override
  String get deskBarMaximize => 'Phóng to';

  @override
  String get deskBarRestore => 'Khôi phục kích thước';

  @override
  String get appearanceSystemBar => 'Dùng thanh tiêu đề của hệ thống';

  @override
  String get appearanceSystemBarHint => 'Có hiệu lực từ lần mở Kryfo tiếp theo';

  @override
  String get reactHeart => 'Trái tim';

  @override
  String get reactThumbsUp => 'Thích';

  @override
  String get reactLaughing => 'Cười';

  @override
  String get reactSurprised => 'Ngạc nhiên';

  @override
  String get reactSad => 'Buồn';

  @override
  String get reactFire => 'Lửa';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, của bạn';
  }

  @override
  String get reactHoldHint => 'Phát hiệu ứng lớn';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, có của bạn. Chạm để gỡ';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Chạm để thêm của bạn';
  }

  @override
  String get fmtBarLabel => 'Định dạng';

  @override
  String get fmtBold => 'Đậm';

  @override
  String get fmtItalic => 'Nghiêng';

  @override
  String get fmtUnderline => 'Gạch chân';

  @override
  String get fmtStrike => 'Gạch ngang';

  @override
  String get fmtCode => 'Mã';

  @override
  String get fmtSpoiler => 'Ẩn nội dung';

  @override
  String get fmtLink => 'Liên kết';

  @override
  String get fmtQuote => 'Trích dẫn';

  @override
  String get fmtList => 'Danh sách';

  @override
  String get fmtLinkHint => 'Dán hoặc nhập liên kết';

  @override
  String get fmtLinkAdd => 'Thêm liên kết';

  @override
  String get fmtLinkCancel => 'Giữ nguyên chữ';

  @override
  String get fmtLinkSheetTitle => 'Mở liên kết này?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'Chữ hiển thị là “$words”. Liên kết thật sự dẫn tới:';
  }

  @override
  String get fmtLinkOpen => 'Mở';

  @override
  String get fmtLinkCopy => 'Sao chép địa chỉ';

  @override
  String get fmtLinkCopied => 'Đã sao chép địa chỉ';

  @override
  String get fmtSpoilerHidden => 'Chữ bị ẩn, chạm để xem';

  @override
  String get fmtCodeLabel => 'Mã';

  @override
  String get fmtCopy => 'Sao chép';

  @override
  String get fmtCopied => 'Đã sao chép';

  @override
  String get fmtCopyCode => 'Sao chép mã';

  @override
  String get reactHoldPill => 'Giữ ❤️ 🔥 😂 hoặc Fokia để có hiệu ứng lớn';

  @override
  String get fmtTipLead => 'Chọn chữ để định dạng, hoặc gõ';

  @override
  String get fmtTipSamples => '**đậm** _nghiêng_ ||tiết lộ||';

  @override
  String get backupTipPill => 'Thỉnh thoảng hãy sao lưu, phòng khi có chuyện gì xảy ra';

  @override
  String get linkCheckPillChecking => 'Đang kiểm tra liên kết…';

  @override
  String get linkCheckPillRetrying => 'Không kiểm tra được, đang thử lại';

  @override
  String get sendSheetOpenInGallery => 'Mở trong thư viện';

  @override
  String get pickNotOnPhone => 'Chưa nhận được ảnh nào. Nếu ảnh chỉ có trên đám mây, hãy mở nó trong Google Photos trước.';

  @override
  String get settingsBlockAi => 'Chặn AI và chụp màn hình';

  @override
  String get settingsBlockAiLine => 'Chặn chụp màn hình, và ngăn Gemini cùng các trợ lý khác đọc Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Chặn chụp và quay màn hình cửa sổ Kryfo, và giữ nó ngoài Windows Recall.';

  @override
  String get shareOfflineRow => 'Chia sẻ Kryfo ngoại tuyến';

  @override
  String get shareOfflineRowHint => 'Không cần internet';

  @override
  String get shareNoKryfoYet => 'Họ chưa có Kryfo?';

  @override
  String get shareGiveOffline => 'Đưa cho họ ngoại tuyến, từ điện thoại sang điện thoại';

  @override
  String get sharePickTitle => 'Chia sẻ Kryfo';

  @override
  String get sharePickHead => 'Không có internet?\n*Chuyền tay.*';

  @override
  String get sharePickLine => 'Đưa Kryfo cho người bên cạnh bạn. Không cửa hàng ứng dụng, không internet, không ai ở giữa.';

  @override
  String get shareHow => 'Cách';

  @override
  String get sharePhoneToPhone => 'Từ điện thoại sang điện thoại';

  @override
  String get shareBest => 'Tốt nhất';

  @override
  String get sharePhoneHint => 'Điện thoại của bạn tạo một Wi-Fi nhỏ. Họ quét rồi tải về.';

  @override
  String get sharePhoneHintOwn => 'Bật điểm phát sóng của bạn. Họ quét rồi tải về.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth hoặc ứng dụng bất kỳ';

  @override
  String get shareUsb => 'Lưu vào USB hoặc thẻ SD';

  @override
  String get shareUsbHint => 'Cho người bạn sẽ gặp sau';

  @override
  String get shareYourWords => '4 từ của Kryfo của bạn';

  @override
  String get shareTheirsShowSame => 'Kryfo của họ sẽ hiện đúng 4 từ này sau khi cài.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · cho điện thoại Android. iPhone chỉ cài được từ App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Bước 1/2 · điện thoại của họ';

  @override
  String get shareMakingWifi => 'Đang tạo một Wi-Fi nhỏ';

  @override
  String get shareMakingWifiLine => 'Chỉ cho điện thoại này và của họ. Vài giây thôi.';

  @override
  String get shareScanToJoin => 'Quét để vào Wi-Fi của tôi';

  @override
  String get shareQrJoinLabel => 'Mã QR để vào Wi-Fi';

  @override
  String get shareNetwork => 'Mạng';

  @override
  String get sharePassword => 'Mật khẩu';

  @override
  String get shareOnlyTheseTwo => 'Chỉ cho điện thoại này và của họ. Nó không kết nối internet.';

  @override
  String get shareLeftWifi => 'Điện thoại của bạn đã rời Wi-Fi của mình để làm việc này. Kryfo dùng dữ liệu di động cho đến khi bạn dừng chia sẻ.';

  @override
  String get shareTheyreConnected => 'Họ đã kết nối';

  @override
  String get shareStepOneHotspot => 'Bước 1/2 · điểm phát sóng của bạn';

  @override
  String get shareTurnOnHotspot => 'Bật điểm phát sóng';

  @override
  String get shareOwnLine => 'Trên phiên bản Android này, Kryfo không tự tạo Wi-Fi được. Chỉ cần một công tắc trong cài đặt.';

  @override
  String get shareOpenHotspotSettings => 'Mở cài đặt điểm phát sóng';

  @override
  String get shareOwnStep2 => 'Bật điểm phát sóng Wi-Fi';

  @override
  String get shareOwnStep3 => 'Quay lại Kryfo';

  @override
  String get shareHotspotOn => 'Điểm phát sóng đã bật';

  @override
  String get shareWaitingHotspot => 'Đang chờ điểm phát sóng';

  @override
  String get shareOwnJoinLine => 'Họ kết nối từ cài đặt Wi-Fi của họ, với tên và mật khẩu hiện trong cài đặt của bạn. Nếu dữ liệu di động của bạn đang bật, họ có thể dùng nó khi đang kết nối.';

  @override
  String get shareStepTwo => 'Bước 2/2 · camera của họ';

  @override
  String get shareScanToDownload => 'Quét để tải về';

  @override
  String get shareQrPageLabel => 'Mã QR để tải Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Hoặc mở $link';
  }

  @override
  String get shareWhileOpen => 'Mã này chỉ dùng được khi màn hình này đang mở.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'lượt tải xong',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Đang tải · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => 'Sẵn sàng cho người tiếp theo';

  @override
  String get shareWaitingThem => 'Đang chờ họ';

  @override
  String get shareTheirsWillShow => 'Kryfo của họ sẽ hiện';

  @override
  String get shareCheckTogether => 'Cùng kiểm tra';

  @override
  String get shareKeepOpen => 'Giữ màn hình này mở cho đến khi họ xong.';

  @override
  String get shareStop => 'Dừng chia sẻ';

  @override
  String get shareCheckTitle => 'Kiểm tra 4 từ';

  @override
  String get shareSameWords => 'Cùng *4 từ không?*';

  @override
  String get shareSameOk => '4 từ giúp bạn nhận ra khi bị nhầm lẫn. Để chắc chắn đó là bản thật, hãy chia sẻ qua Wi-Fi của chính bạn hoặc bằng cáp.';

  @override
  String get shareSameBad => 'Khác từ: bảo họ đừng dùng và hãy xóa nó.';

  @override
  String get shareBackToSharing => 'Quay lại chia sẻ';

  @override
  String get shareDoneHead => 'Đã *chuyền Kryfo*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString người đã nhận từ bạn.',
    );
    return '$_temp0 Nhờ họ kiểm tra 4 từ trước khi dùng.';
  }

  @override
  String get shareDoneOwn => 'Đã tắt chia sẻ. Điểm phát sóng vẫn bật, hãy tắt khi bạn xong.';

  @override
  String get shareNothingKept => 'Không lưu gì về những ai đã tải.';

  @override
  String get shareWifiOffKept => 'Wi-Fi nhỏ đã tắt lại. Không lưu gì về những ai đã tải.';

  @override
  String shareCheckVersionLine(String version) {
    return 'Máy của họ cũng phải hiện Kryfo $version. Phiên bản cũ hơn? Hãy nhờ họ xóa đi.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Bản sao này là Kryfo $version. Màn hình của bạn bè bạn phải hiện cùng phiên bản.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Đây là Kryfo $version. Khi mở lần đầu, nó hiện cùng phiên bản này.';
  }

  @override
  String get sharePageAfter => 'Sau khi cài, hãy xóa tệp đã tải và quên Wi-Fi này.';

  @override
  String get shareDeskOwnUnchecked => 'Chưa đối chiếu với bản phát hành. Kryfo sẽ kiểm tra khi Tor đã kết nối.';

  @override
  String get shareDeskOwnOther => 'Không khớp với bản phát hành nên Kryfo không chia sẻ nó.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo chỉ chia sẻ trình cài đặt đã kiểm tra';

  @override
  String get shareWifiOffKryfoKept => 'Wi-Fi nhỏ đã tắt lại. Kryfo không lưu gì về những ai đã tải.';

  @override
  String get shareShowMyQr => 'Hiện QR của tôi để thêm tôi';

  @override
  String get shareStopped => 'Đã dừng chia sẻ';

  @override
  String get shareStoppedZero => 'Lần này không ai tải. Wi-Fi nhỏ đã tắt lại.';

  @override
  String get shareStoppedZeroOwn => 'Lần này không ai tải. Điểm phát sóng vẫn bật, tắt trong cài đặt khi bạn muốn.';

  @override
  String get shareStoppedLeft => 'Bạn đã rời màn hình chia sẻ nên Kryfo dừng chia sẻ. Lượt tải đang chạy có 2 phút để xong.';

  @override
  String get shareStoppedLock => 'Kryfo đã khóa nên chia sẻ dừng lại. Lượt tải đang chạy có 2 phút để xong.';

  @override
  String get shareStoppedGuess => 'Có người thử quá nhiều liên kết sai nên Kryfo dừng để an toàn. Bắt đầu lại để có mã mới.';

  @override
  String get shareStartAgain => 'Bắt đầu lại';

  @override
  String get shareFailedHead => 'Điện thoại của bạn không bật Wi-Fi';

  @override
  String get shareFailedLine => 'Việc này xảy ra khi điểm phát sóng hoặc một chia sẻ Wi-Fi khác đang bật. Hãy tắt nó rồi thử lại.';

  @override
  String get shareFileInstead => 'Gửi tệp ứng dụng thay thế';

  @override
  String shareSignedSize(String size) {
    return '$size · được Kryfo ký';
  }

  @override
  String get shareFileLine => 'Quick Share và Bluetooth chạy không cần internet. Sau khi họ cài, hãy cùng kiểm tra 4 từ.';

  @override
  String get shareChooseApp => 'Chọn ứng dụng';

  @override
  String get shareUsbLine => 'Cắm USB hoặc lắp thẻ, rồi chọn nó. Kryfo lưu tệp ứng dụng và một ghi chú ngắn có 4 từ.';

  @override
  String get shareUsbNoteHint => '4 từ và cách kiểm tra';

  @override
  String get shareChooseWhere => 'Chọn nơi lưu';

  @override
  String get shareUsbPlace => 'USB hoặc thẻ';

  @override
  String get shareSaveToUsb => 'Lưu vào USB';

  @override
  String shareCopyingTo(String place) {
    return 'Đang chép Kryfo vào $place';
  }

  @override
  String get shareKeepPlugged => 'Giữ nguyên cho đến khi xong.';

  @override
  String shareSavedTo(String place) {
    return 'Đã lưu vào *$place*';
  }

  @override
  String get shareSavedLater => 'Người nhận sau này: cài ứng dụng, rồi kiểm tra 4 từ của nó khớp với ghi chú.';

  @override
  String shareNoSpace(String place) {
    return 'Không đủ chỗ trên $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo cần $need ở đó. Còn trống $free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo không lưu được vào đó';

  @override
  String get shareSaveFailedLine => 'Có thể USB hoặc thẻ đã bị rút ra. Thử lại hoặc chọn nơi khác.';

  @override
  String get shareChooseAnother => 'Chọn nơi khác';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version cho Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Cài $file rồi mở. Kryfo hiện 4 từ khi mở lần đầu. Chúng phải là:';
  }

  @override
  String get shareNoteSame => 'Mọi bản từ F-Droid, GitHub và kryfo.app đều hiện đúng các từ này. Khác từ? Đừng dùng. Hãy xóa.';

  @override
  String shareWordsSaid(String words) {
    return '4 từ: $words';
  }

  @override
  String get sharePageFriend => 'Có người đang chia sẻ Kryfo với bạn. Không cần internet.';

  @override
  String sharePageDownload(String size) {
    return 'Tải Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Cho điện thoại Android';

  @override
  String get sharePageForAndroidNewer => 'Cho điện thoại Android. Tệp này dành cho điện thoại mới hơn. Nếu điện thoại cũ báo “Chưa cài đặt ứng dụng”, hãy lấy Kryfo sau từ kryfo.app hoặc F-Droid.';

  @override
  String get sharePageThen => 'Sau đó';

  @override
  String get sharePageStep1 => 'Nếu trình duyệt hỏi, chạm Giữ lại';

  @override
  String get sharePageStep2 => 'Mở tệp và cho phép cài từ trình duyệt này';

  @override
  String get sharePageStep3 => 'Mở Kryfo và kiểm tra 4 từ với người chia sẻ';

  @override
  String get sharePageWordsLabel => 'Kryfo của người chia sẻ hiện 4 từ này';

  @override
  String get sharePageWordsLine => 'Kryfo hiện chúng khi bạn mở lần đầu. Khác từ? Đừng dùng. Hãy xóa.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Có AppVerifier? Dấu vân tay bắt đầu bằng $start và kết thúc bằng $end.';
  }

  @override
  String get sharePageIosA => 'Trang này có Kryfo cho điện thoại Android.';

  @override
  String get sharePageIosB => 'iPhone chỉ cài được ứng dụng từ App Store.';

  @override
  String get shareRxIsReal => 'Đây có phải Kryfo thật?';

  @override
  String get shareRxCompare => 'So sánh *4 từ* này';

  @override
  String get shareRxLine => 'Người chia sẻ thấy cùng 4 từ. Các từ này giúp bạn nhận ra khi bị nhầm lẫn. Để chắc chắn đó là bản thật, hãy nhận qua Wi-Fi của chính bạn bè hoặc bằng cáp.';

  @override
  String get shareRxSigned => 'Cùng các từ trên mọi bản Android từ F-Droid, GitHub và kryfo.app';

  @override
  String get shareRxDifferent => 'Khác từ? Đừng dùng. Hãy xóa và lấy Kryfo lại.';

  @override
  String get shareRxTheyDont => 'Không khớp';

  @override
  String get shareRxTheyMatch => 'Khớp';

  @override
  String get shareRxWelcome => 'Chào mừng đến với *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Các từ khớp. Cùng thiết lập nhé.';

  @override
  String get shareRxSetUp => 'Thiết lập Kryfo';

  @override
  String get shareGiveOfflinePc => 'Đưa cho họ không cần internet, từ máy tính này';

  @override
  String get shareKryfoWindows => 'Kryfo cho Windows';

  @override
  String get shareKryfoLinux => 'Kryfo cho Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo cho điện thoại Android';

  @override
  String get shareDeskPickLine => 'Đưa Kryfo cho người ở gần bạn, ngay từ máy tính này. Không cần cửa hàng ứng dụng, không qua ai cả.';

  @override
  String get shareDeskSmallWifi => 'Tạo một Wi-Fi nhỏ';

  @override
  String get shareDeskSmallHintWin => 'Chỉ cho máy tính này và của họ, cách an toàn nhất ở nơi công cộng. Nếu Windows không tạo được, chúng tôi mở cài đặt điểm phát sóng của nó.';

  @override
  String get shareDeskSmallHintLinux => 'Chỉ cho máy tính này và của họ, cách an toàn nhất ở nơi công cộng.';

  @override
  String get shareDeskLan => 'Trên Wi-Fi hoặc mạng này';

  @override
  String get shareDeskLanHint => 'Cho các máy tính khác. Họ mở liên kết, rồi tải về.';

  @override
  String get shareDeskLanPhones => 'Điện thoại Android nhận qua một Wi-Fi nhỏ hoặc USB, nên không ai trong mạng này tráo được tệp.';

  @override
  String get shareDeskLanPhonesUsb => 'Điện thoại Android nhận qua USB, nên không ai trong mạng này tráo được tệp.';

  @override
  String get sharePageAndroidLan => 'Máy tính này chỉ đưa Kryfo cho Android qua Wi-Fi của chính nó hoặc USB, nên không ai trong mạng dùng chung tráo được tệp. Hãy nhờ bạn bè một trong hai cách đó.';

  @override
  String get shareDeskReplaceHead => 'Thay các tệp cùng tên?';

  @override
  String get shareDeskReplaceLine => 'Thư mục này đã có tệp với các tên này. Bản sao của Kryfo sẽ thế chỗ chúng.';

  @override
  String get shareDeskReplace => 'Thay thế';

  @override
  String get shareDeskUsb => 'Lưu vào USB hoặc thư mục';

  @override
  String get shareDeskWhat => 'Máy tính này chia sẻ gì';

  @override
  String get shareDeskReady => 'Sẵn sàng';

  @override
  String get shareDeskNoCopy => 'Máy tính này chưa có bản sao trình cài đặt';

  @override
  String get shareDeskAndroidRow => 'Điện thoại Android';

  @override
  String get shareDeskAndroidGet => 'Chưa có trên máy tính này. Lấy một lần, qua Tor.';

  @override
  String get shareDeskMakingLine => 'Chỉ cho máy tính này và điện thoại của họ. Vài giây thôi.';

  @override
  String get shareDeskOnlyTwo => 'Chỉ cho máy tính này và điện thoại của họ. Nó không kết nối internet.';

  @override
  String get shareDeskOnlineLine => 'Chỉ cho máy tính này và điện thoại của họ. Khi đang kết nối, họ có thể dùng internet của máy tính này.';

  @override
  String get shareDeskLeftWifi => 'Máy tính này đã rời Wi-Fi của nó để làm việc này. Nó sẽ kết nối lại khi bạn dừng chia sẻ.';

  @override
  String get shareDeskStepWin => 'Bước 1/2 · điểm phát sóng Windows';

  @override
  String get shareDeskTurnOnWin => 'Bật Điểm phát sóng di động trong Windows';

  @override
  String get shareDeskWinLine => 'Wi-Fi của máy tính này không tạo được mạng cho Kryfo. Windows làm được, chỉ với một công tắc.';

  @override
  String get shareDeskWinStep2 => 'Bật Điểm phát sóng di động';

  @override
  String get shareDeskWinOn => 'Điểm phát sóng di động đang bật';

  @override
  String get shareDeskWinWaiting => 'Đang chờ Điểm phát sóng di động';

  @override
  String get shareDeskWinJoin => 'Họ kết nối bằng tên và mật khẩu Windows hiện ở đó. Nếu máy tính này đang online, họ có thể dùng internet của nó khi kết nối.';

  @override
  String get shareDeskOnWifi => 'Trên Wi-Fi này';

  @override
  String get shareDeskFirewall => 'Windows hỏi có cho Kryfo truy cập mạng này không. Hãy chọn mạng riêng.';

  @override
  String get shareDeskOnlyNetwork => 'Chỉ trên mạng này. Không truy cập được từ internet.';

  @override
  String get shareDeskOnlySmall => 'Chỉ trên Wi-Fi nhỏ này.';

  @override
  String get shareDeskNewLink => 'Liên kết mới mỗi lần bạn mở màn hình này.';

  @override
  String get shareDeskPublicHint => 'Ở quán cà phê hoặc Wi-Fi công cộng khác, hãy tạo một Wi-Fi nhỏ hoặc dùng USB.';

  @override
  String get shareDeskPublicHintUsb => 'Ở quán cà phê hoặc Wi-Fi công cộng khác, hãy dùng USB.';

  @override
  String get shareDeskCanGet => 'Họ có thể lấy gì · kiểm tra 4 từ';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command bắt đầu bằng $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Cùng các từ trên mọi bản Android từ F-Droid, GitHub và kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Điện thoại mở liên kết sẽ thấy “Máy tính này chỉ có $name”.';
  }

  @override
  String get shareDeskKeepOpen => 'Giữ cửa sổ này mở cho đến khi họ xong.';

  @override
  String get shareDeskBlockedHead => 'Thiết bị kia không kết nối được tới máy tính này';

  @override
  String get shareDeskBlockedWin => 'Kiểm tra hai bạn có cùng Wi-Fi không. Nếu Windows đã hỏi về Kryfo, hãy cho phép trên mạng riêng.';

  @override
  String get shareDeskBlockedLinux => 'Tường lửa trên máy tính này có thể đang chặn Kryfo. Hãy cho phép, hoặc dùng USB.';

  @override
  String get shareDeskUseUsb => 'Dùng USB thay thế';

  @override
  String get shareDeskUseUsbShort => 'Dùng USB';

  @override
  String get shareDeskPublicHead => 'Không thể chia sẻ trên mạng này';

  @override
  String get shareDeskPublicLine => 'Ở đây máy tính này có thể bị truy cập từ internet, nên Kryfo không mở trang trên đó. Hãy tạo một Wi-Fi nhỏ hoặc dùng USB.';

  @override
  String get shareDeskPublicLineUsb => 'Ở đây máy tính này có thể bị truy cập từ internet, nên Kryfo không mở trang trên đó. Hãy dùng USB.';

  @override
  String get shareDeskOfflineHead => 'Máy tính này không ở trong mạng nào';

  @override
  String get shareDeskOfflineLine => 'Kết nối một Wi-Fi, tạo một Wi-Fi nhỏ hoặc dùng USB.';

  @override
  String get shareDeskOfflineLineUsb => 'Kết nối một Wi-Fi hoặc mạng, hoặc dùng USB.';

  @override
  String get shareDeskFailedHead => 'Máy tính này không bật được Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Wi-Fi của nó có thể đang bận hoặc đã tắt. Thử lại, hoặc chia sẻ trên Wi-Fi này.';

  @override
  String get shareDeskNoPageHead => 'Kryfo không mở được trang của nó';

  @override
  String get shareDeskNoPageLine => 'Thử lại. Nếu vẫn bị, hãy dùng USB.';

  @override
  String get shareDeskPageOff => 'Trang đã tắt và cổng đã đóng.';

  @override
  String get shareDeskWinOffLine => 'Trang của Kryfo đã tắt. Hãy tắt Điểm phát sóng di động trong cài đặt Windows khi bạn xong.';

  @override
  String get shareDeskStoppedZero => 'Lần này không ai tải về. Trang đã tắt và cổng đã đóng.';

  @override
  String get shareDeskUsbLine => 'Chọn những gì cần lưu, rồi chọn USB hoặc thư mục. Kèm theo một ghi chú ngắn có 4 từ.';

  @override
  String get shareDeskNoteHint => '4 từ và các lệnh hash';

  @override
  String get shareDeskTotal => 'Tổng';

  @override
  String get shareDeskChooseFolder => 'Chọn thư mục';

  @override
  String get shareDeskOpenFolder => 'Mở thư mục';

  @override
  String get shareDeskSavedLater => 'Ai nhận sau này: hãy so 4 từ hoặc hash của tệp với ghi chú trước khi chạy.';

  @override
  String get shareDeskSpaceFewer => 'Bỏ chọn một tệp hoặc chọn nơi khác.';

  @override
  String get shareDeskSpaceOther => 'Chọn nơi khác.';

  @override
  String get shareDeskPickFewer => 'Chọn ít tệp hơn';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, chuyển tiếp không cần internet';
  }

  @override
  String get shareDeskNoteCheck => 'Kiểm tra tệp trước khi chạy hoặc cài đặt. Hash SHA-256 của tệp cho máy tính bắt đầu bằng các ký tự giống bên dưới. Tệp Android hiện 4 từ của nó khi Kryfo mở lần đầu.';

  @override
  String get shareDeskNoCopyHead => 'Máy tính này chưa có bản sao trình cài đặt của nó';

  @override
  String get shareDeskNoCopyWin => 'Kryfo giữ một bản khi được cài bằng tệp cài đặt. Bản zip và các bản cài cũ hơn không có.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo giữ một bản khi install.sh được đưa tệp tar.gz gốc.';

  @override
  String get shareDeskStillAndroid => 'Nó vẫn có thể đưa Kryfo cho điện thoại Android.';

  @override
  String get shareDeskGetAndroidLine => 'Nó có thể đưa Kryfo cho điện thoại Android sau khi bạn lấy về, qua Tor.';

  @override
  String get shareDeskGetAndroid => 'Lấy bản Android';

  @override
  String get shareDeskOtherTitle => 'Lấy các bản khác';

  @override
  String get shareDeskOtherHead => 'Lấy chúng *qua Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Đang lấy *qua Tor*';

  @override
  String get shareDeskOtherLine => 'Từ trang phát hành của Kryfo. Mỗi tệp được kiểm tra với checksum và khóa ký của Kryfo trước khi giữ lại.';

  @override
  String get shareDeskOtherKeep => 'Trong lúc đó bạn vẫn dùng Kryfo được.';

  @override
  String get shareDeskOtherTor => 'Chỉ các tệp của phiên bản Kryfo này. Không có gì tự bắt đầu.';

  @override
  String shareDeskAlready(String size) {
    return 'Đã có trên máy tính này · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · hầu hết điện thoại';

  @override
  String get shareDeskAndroidOlder => 'Android · điện thoại cũ';

  @override
  String get shareDeskMostHint => 'Tệp nhỏ hơn, cho hầu hết điện thoại';

  @override
  String get shareDeskChecked => 'Đã kiểm tra';

  @override
  String get shareDeskNext => 'Tiếp theo';

  @override
  String get shareDeskNotKept => 'Không giữ';

  @override
  String get shareDeskConnecting => 'Đang kết nối qua Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done/$total';
  }

  @override
  String get shareDeskFetchSig => 'Không do Kryfo ký, nên đã bị xóa';

  @override
  String get shareDeskFetchHash => 'Không khớp checksum của Kryfo, nên đã bị xóa';

  @override
  String get shareDeskFetchSpace => 'Máy tính này không đủ dung lượng';

  @override
  String get shareDeskFetchNet => 'Mất kết nối. Thử lại để tiếp tục từ chỗ đã dừng.';

  @override
  String get shareDeskStoppedGetting => 'Đã dừng. Thử lại để tiếp tục từ chỗ đã dừng.';

  @override
  String get shareDeskGetThem => 'Lấy về';

  @override
  String get shareDeskStopGetting => 'Dừng lấy';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Tải $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Cũng có ở đây:';

  @override
  String get sharePageBeforeRun => 'Trước khi chạy';

  @override
  String get sharePageCheckPs => 'Kiểm tra tệp trong PowerShell:';

  @override
  String get sharePageCheckTerm => 'Kiểm tra tệp trong terminal:';

  @override
  String sharePageHashStarts(String hex) {
    return 'Hash bắt đầu bằng $hex. Màn hình của bạn bè bạn hiện giống vậy, cùng 4 từ này:';
  }

  @override
  String get sharePageSmartScreen => 'Windows có thể báo đã bảo vệ máy tính của bạn. Chọn “Thông tin thêm”, rồi “Vẫn chạy”.';

  @override
  String get sharePageDiffStart => 'Phần đầu khác? Đừng chạy. Hãy xóa nó.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Máy tính này chỉ có $name.';
  }

  @override
  String get sharePageAskAndroid => 'Nhờ bạn bè lấy bản Android trước, hoặc gửi tệp ứng dụng cho bạn theo cách khác.';

  @override
  String get shareRxBadHead => 'Đừng dùng bản này';

  @override
  String get shareRxBadLine => 'Hãy xóa ngay. Rồi lấy Kryfo từ kryfo.app, F-Droid hoặc từ người bạn tin.';

  @override
  String get shareRxDelete => 'Xóa ứng dụng này';

  @override
  String get shareRxCompareAgain => 'So sánh lại';

  @override
  String get shareRxRedHead => 'Bản này không do Kryfo ký';

  @override
  String get shareRxRedLine => '4 từ của nó không phải của Kryfo. Đừng dùng. Hãy xóa và lấy Kryfo lại.';

  @override
  String shareRxRedCard(String words) {
    return 'Các từ của Kryfo là $words, trên mọi bản từ F-Droid, GitHub và kryfo.app.';
  }

  @override
  String get shareAppFile => 'Gửi tệp ứng dụng';

  @override
  String get shareWordsAskLine => 'Nhờ họ đọc to 4 từ mà Kryfo của họ hiện. Đây là của bạn.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $n ảnh',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $n video',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $n ảnh và video',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Đã lưu $saved trên $total. Mở những mục còn lại trong trình xem để lưu.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'khoảng $size';
  }

  @override
  String get voiceHowTitle => 'Cách hoạt động';

  @override
  String get voiceHowWhat => 'Tin nhắn thoại được chuyển thành chữ để bạn đọc ngay bên dưới.';

  @override
  String get voiceHowHere => 'Mọi thứ chạy ngay trên điện thoại này, kể cả khi không có mạng. Những gì bạn nghe không được gửi đi đâu cả.';

  @override
  String get voiceHowHereDesk => 'Mọi thứ chạy ngay trên máy tính này, kể cả khi không có mạng. Những gì bạn nghe không được gửi đi đâu cả.';

  @override
  String voiceHowSize(String size) {
    return 'Mô hình giọng nói Whisper nặng khoảng $size. Nhờ vậy nó hiểu được nhiều ngôn ngữ mà không cần mạng. Chỉ tải một lần, chỉ qua Wi-Fi trừ khi bạn đổi cài đặt.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Để xóa, chạm vào thùng rác cạnh $model. Các bản chép lời đã tạo vẫn được giữ.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n tin nhắn mới',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m tin nhắn mới trong $c cuộc trò chuyện',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Khi tôi đóng cửa sổ';

  @override
  String get desktopCloseKeep => 'Tiếp tục chạy';

  @override
  String get desktopCloseQuit => 'Thoát Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo ở lại khay hệ thống và tin nhắn vẫn tiếp tục đến.';

  @override
  String get desktopCloseQuitLine => 'Kryfo sẽ thoát. Tin nhắn sẽ đến khi bạn mở lại.';

  @override
  String get desktopStartRowWindows => 'Khởi động Kryfo cùng Windows';

  @override
  String get shareInChat => 'Gửi trong cuộc trò chuyện Kryfo';

  @override
  String get shareInChatHint => 'Cho một người liên hệ dùng Kryfo bản mới nhất, người có thể chuyền tay tiếp';

  @override
  String get shareChatLimit => 'Tệp tối đa 50 MB. Chỉ tệp ứng dụng của chính Kryfo mới được lớn hơn.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version cho Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo cho Android';

  @override
  String get shareChatNeedsLatest => 'Cần Kryfo bản mới nhất';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name cần Kryfo bản mới nhất để nhận tệp này. Khi họ cập nhật xong, hãy thử lại.';
  }

  @override
  String get shareChatUnknown => 'Kryfo biết phiên bản của họ khi họ nhắn cho bạn';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo biết $name dùng phiên bản nào khi họ nhắn cho bạn. Sau đó hãy thử lại.';
  }

  @override
  String get shareChatCantTake => 'Kryfo của họ không nhận được tệp ứng dụng';

  @override
  String get shareChatOnPhone => 'Mở trên điện thoại của bạn';

  @override
  String get shareChatNotSent => 'Kryfo không xác nhận được chữ ký của bản này, nên nó vẫn ở đây.';

  @override
  String shareChatSending(int done, int total) {
    return 'Đang gửi · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Tải xuống · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Không đủ chỗ. Cần $need, còn trống $free.';
  }

  @override
  String shareChatWords(String words) {
    return '4 từ của nó: $words';
  }

  @override
  String get shareChatSave => 'Lưu';

  @override
  String get shareChatPass => 'Chuyền tay';

  @override
  String get shareChatInstallLine => 'Tệp đã lưu được cài từ ứng dụng Tệp.';

  @override
  String get shareChatRefused => 'Tệp này không do Kryfo ký, nên Kryfo đã xóa nó.';

  @override
  String get linkConfirmTitle => 'Xác nhận trên điện thoại của bạn';

  @override
  String get linkConfirmLine => 'Mở Kryfo trên điện thoại của bạn. Khi điện thoại xác nhận máy tính này vẫn được liên kết, tin nhắn của bạn sẽ gửi từ đây.';

  @override
  String get devicesLinkOwnWarning => 'Chỉ liên kết máy tính của chính bạn và đang ở ngay trước mặt bạn. Bất kỳ ai bạn liên kết đều có thể đọc và gửi mọi tin nhắn của bạn.';

  @override
  String get devicesNewComputerNotice => 'Đã liên kết máy tính mới';

  @override
  String get devicesNewComputerShade => 'Máy này có thể đọc và gửi tin nhắn của bạn. Nếu không phải của bạn, hãy mở Kryfo và gỡ bỏ.';

  @override
  String get notesSyncedWithDevices => 'Đã đồng bộ với các thiết bị của bạn';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version đã sẵn sàng';
  }

  @override
  String get pcUpdateReadyLine => 'Đã tải về và kiểm tra. Kryfo sẽ khởi động lại để cập nhật.';

  @override
  String get pcUpdateNow => 'Cập nhật';

  @override
  String get pcUpdateLater => 'Để sau';

  @override
  String get pcUpdateRefused => 'Bản tải này không khớp với bản phát hành đã ký, nên không có gì được cài. Hãy lấy Kryfo từ trang tải về.';

  @override
  String get pcUpdateNoFolder => 'Kryfo không thể cập nhật thư mục của chính nó ở đây. Trang tải về có phiên bản mới.';

  @override
  String get pcUpdateCouldNotStart => 'Không thể bắt đầu cập nhật. Hãy thử lại sau giây lát.';

  @override
  String get findNameRow => 'Tìm theo @name';

  @override
  String get findNameRowLine => 'Tìm ai đó bằng tên công khai';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Nhập ít nhất 3 chữ cái hoặc chữ số';

  @override
  String get settingsCantStop => 'Những gì Kryfo không thể ngăn';

  @override
  String get cantStopLede => 'Mỗi tính năng trong Kryfo làm đúng như nó nói. Đây là nơi mỗi tính năng dừng lại.';

  @override
  String get cantStopShotsHead => 'Chặn chụp màn hình trong trò chuyện, nhóm và phòng';

  @override
  String get cantStopShotsA11y => 'Các ứng dụng bạn cho phép đọc màn hình (ứng dụng hỗ trợ tiếp cận) vẫn đọc được cuộc trò chuyện.';

  @override
  String get cantStopShotsMod => 'Một điện thoại đã root hoặc bị sửa đổi, hay một bản Kryfo bị sửa để bỏ qua việc chặn.';

  @override
  String get cantStopShotsDesk => 'Trên máy tính Linux không thể chặn chụp màn hình. Trên Windows, Chặn AI và chụp màn hình lo việc này.';

  @override
  String get cantStopAiHead => 'Chặn AI và chụp màn hình';

  @override
  String get cantStopAiA11y => 'Trên Android 8 đến 13, các ứng dụng bạn cho quyền truy cập màn hình (hỗ trợ tiếp cận) vẫn đọc được Kryfo. Từ Android 14, chỉ những công cụ hỗ trợ tiếp cận thật như TalkBack mới đọc được.';

  @override
  String get cantStopAiGemini => 'Tính năng tự động thao tác màn hình mới hơn của Gemini (Android 16, một số điện thoại Pixel và Galaxy) chỉ chạy trong các ứng dụng bạn chọn, và Kryfo không nằm trong số đó. Chúng tôi chưa thử được.';

  @override
  String get cantStopAiKeyboard => 'Ứng dụng bàn phím thấy những gì bạn gõ, trong Kryfo cũng như trong mọi ứng dụng. Hãy dùng bàn phím bạn tin tưởng.';

  @override
  String get cantStopAiDesk => 'Trên Windows, Recall và việc quay chụp màn hình bị chặn. Linux không chặn được chúng.';

  @override
  String get cantStopIconHead => 'Ẩn biểu tượng ứng dụng';

  @override
  String get cantStopIconApps => 'Các ứng dụng khác trên điện thoại vẫn thấy được Kryfo đã được cài.';

  @override
  String get cantStopIconAndroid => 'Các hộp thoại và lời nhắc riêng của Android có thể hiện tên của nó.';

  @override
  String get cantStopDeviceHead => 'Gỡ một thiết bị đã liên kết';

  @override
  String get cantStopDeviceKept => 'Thiết bị đã bị ai đó can thiệp có thể giữ lại những tin nhắn nó đã có.';

  @override
  String get cantStopCleanHead => 'Làm sạch ảnh và video';

  @override
  String get cantStopCleanMarks => 'Hình mờ vô hình và dấu vân tay riêng của cảm biến máy ảnh vẫn còn trong ảnh.';

  @override
  String get cantStopCleanShown => 'Những gì bức ảnh cho thấy (khuôn mặt, địa điểm, hình phản chiếu) cũng vẫn còn.';

  @override
  String get cantStopPassHead => 'Cụm mật khẩu trên máy tính';

  @override
  String get cantStopPassGuess => 'Ai sao chép thư mục của Kryfo có thể thử cụm mật khẩu trên máy tính của họ. Bốn từ ngẫu nhiên trở lên trụ được; một cụm mật khẩu ngắn thì không.';

  @override
  String get cantStopOnSite => 'Đọc trên kryfo.app';

  @override
  String get trayVideoDeskLine => 'Từ máy tính, video được gửi với chất lượng đầy đủ.';

  @override
  String get fileNeedsTor => 'Tệp lớn đi qua Tor. Chạm vào để gửi khi Tor đã kết nối.';

  @override
  String get shareKryfoOlder => 'Kryfo cho điện thoại cũ';

  @override
  String get sharePickFirst => 'Chọn cái đầu tiên. Nếu không cài được, hãy thử cái còn lại.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Tải trước · $size';
  }

  @override
  String get shareOlderHint => 'Cho điện thoại không cài được cái đầu tiên';

  @override
  String get shareFetchSpacePhone => 'Điện thoại này không đủ dung lượng';

  @override
  String shareGetFirstAbout(String size) {
    return 'Tải trước · khoảng $size';
  }

  @override
  String get nameOfferTitle => 'Lấy một @name';

  @override
  String get nameOfferLine => 'Để mọi người thêm bạn bằng tên';

  @override
  String get nameOfferYours => '@name của bạn';

  @override
  String handleRemoveLock(Object handle) {
    return 'Trong 30 ngày không ai đăng ký được @$handle.';
  }

  @override
  String handleRemoved(Object handle) {
    return 'Đã gỡ @$handle';
  }

  @override
  String get handleListOff => 'Tắt: mọi người vẫn thêm được bạn khi gõ đúng @name của bạn.';

  @override
  String get handleListOn => 'Bật: @name của bạn hiện ra khi ai đó gõ một phần của nó khi tìm kiếm.';

  @override
  String get handleTakeBack => 'Bạn vừa bỏ nó gần đây. Chỉ bạn có thể lấy lại.';

  @override
  String get contactWhoTheyAre => 'Họ là ai';

  @override
  String get contactWordsAreTheirs => 'Ba từ của họ. Số an toàn chứng minh đúng là họ.';
}
