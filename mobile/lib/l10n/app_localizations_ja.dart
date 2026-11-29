// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get atmosphereNone => 'なし';

  @override
  String get atmosphereEmber => '残り火';

  @override
  String get atmosphereDusk => '夕暮れ';

  @override
  String get atmosphereMoss => '苔';

  @override
  String get atmosphereRose => 'ローズ';

  @override
  String get atmosphereDots => 'ドット';

  @override
  String get atmosphereGrid => 'グリッド';

  @override
  String get atmosphereWaves => '波';

  @override
  String get atmosphereDoodle => '落書き';

  @override
  String get atmosphereRain => '雨';

  @override
  String get atmosphereLateNight => '深夜';

  @override
  String get atmosphereWarmAfternoon => '暖かな午後';

  @override
  String get atmosphereSnow => '雪';

  @override
  String get atmosphereDesert => '砂漠';

  @override
  String get atmospherePaper => '紙';

  @override
  String get accentYellow => 'イエロー';

  @override
  String get accentGrey => 'グレー';

  @override
  String get accentPurple => 'パープル';

  @override
  String get accentLime => 'ライム';

  @override
  String get accentVelvet => 'ベルベット';

  @override
  String get accentBlue => 'ブルー';

  @override
  String get appearancePreview => 'この色でのチャットのプレビュー';

  @override
  String get appearanceSampleIn => '今夜の約束、変わりない？';

  @override
  String get appearanceSampleOut => 'うん。8時にいつもの場所で。';

  @override
  String get appearanceSampleButton => '返信';

  @override
  String get appearanceAccentHint => 'ボタン、自分のメッセージ、リンクにこの色が使われます。アプリのアイコンは黄色のままです。';

  @override
  String get appearanceChatWallpaper => 'チャットの壁紙';

  @override
  String get appearanceEveryChat => 'すべてのチャット';

  @override
  String get appearanceWallpaperHint => 'チャットのメニューから個別に設定した壁紙が優先されます。写真はこのスマホにだけ保存され、チャットと一緒に暗号化されます。';

  @override
  String get appearanceWallpaperHintDesk => 'チャットのメニューから個別に設定した壁紙が優先されます。写真はこのパソコンにだけ保存され、チャットと一緒に暗号化されます。';

  @override
  String get backupThatPassphraseDoesNot => 'このパスフレーズではこのファイルを開けません';

  @override
  String get backupThatFileIsNot => 'このファイルはKryfoのバックアップではありません';

  @override
  String get backupThisBackupIsFrom => 'このバックアップは新しいバージョンのKryfoで作られています。アプリを更新してから、もう一度お試しください';

  @override
  String get backupThisFileIsDamaged => 'このファイルは壊れていて読み込めません';

  @override
  String get backupTheRestoreStoppedPartway => '復元が途中で止まりました';

  @override
  String get backupCouldNotMakeThe => '鍵を作成できませんでした';

  @override
  String get contactCardMessageMeOn => '連絡はこちらで';

  @override
  String get contactCardScanToAdd => 'Kryfoでスキャンすると私を追加できます。\nこのカードはそれ以外、あなたについて何も知りません。';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Kryfoでメッセージをどうぞ · $haloId';
  }

  @override
  String get contactStatusBlocked => 'ブロック中';

  @override
  String get contactStatusKeysVerifiedInPerson => '対面で鍵を確認済み';

  @override
  String get contactStatusWaitingInRequests => 'リクエストで待機中';

  @override
  String get deliveryModeAlwaysOn => '常時接続';

  @override
  String get deliveryModeCheckIns => '定期確認';

  @override
  String get deliveryModeThroughAHelperApp => 'ヘルパーアプリ経由';

  @override
  String get deliveryModeNotYet => 'まだ';

  @override
  String get deliveryModeJustNow => 'たった今';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString分前',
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
      other: '$countString時間前',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => '昨日';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日前',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => '接続済み';

  @override
  String get deliveryModeConnecting => '接続中';

  @override
  String get deliveryModeNotConnected => '未接続';

  @override
  String get deliveryModeCheckingNow => '確認中';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return '前回の確認 $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'まだ確認していません';

  @override
  String deliveryModeConnectedNow(Object last) {
    return '接続中 · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return '接続しています · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'まだ確認していません';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return '前回の確認 $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'ヘルパーアプリ';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return '$whoが起動 · まだ起動なし';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return '$whoが起動 · 前回の起動 $agoLine';
  }

  @override
  String get introBudgetTomorrow => '明日';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日後',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => '1時間後';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString時間後',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => '数分後';

  @override
  String get lockStateUnlockKryfo => 'Kryfoのロック解除';

  @override
  String get appInvalidUri => '無効なURI';

  @override
  String appBundleError(Object e) {
    return 'バンドルエラー：$e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return '保存済み：$parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line 長時間枠';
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
      other: '$pStringページ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eStringイベント',
    );
    return '$line（$heldString/$subsString、接続$c秒、$_temp0、$_temp1）';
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
      other: '$pStringページ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eStringイベント',
    );
    return '$line（接続$c秒、$_temp0、$_temp1）';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs秒で切断';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs秒';
  }

  @override
  String get appTorWouldNotWake => 'Torが起動しません';

  @override
  String get appCheckStarted => '開始';

  @override
  String get appTorNotReadyIn => 'Torが75秒以内に準備できず';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK、リレーの応答なし';

  @override
  String get appNoRelayReached => 'リレーに接続できず';

  @override
  String get appOkCapped => 'OK、時間切れ';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how、$secsString秒、プッシュで起動',
        'other': '$how、$secsString秒、定期ジョブで起動',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => '添付ファイルをこのスマホに保存できませんでした';

  @override
  String get appAnAttachmentCouldNotDesk => '添付ファイルをこのパソコンに保存できませんでした';

  @override
  String get appGroup2 => 'グループ';

  @override
  String get appVoiceMessage => 'ボイスメッセージ';

  @override
  String get appPhoto => '写真';

  @override
  String get appNewRequest => '新しいリクエスト';

  @override
  String get appSomeoneYouHaveNot => '追加していない人からメッセージが届きました';

  @override
  String appRequestFrom(String name) {
    return '$name からメッセージが届きました';
  }

  @override
  String get appSettingUpYourKeys => '鍵を準備しています';

  @override
  String get appOpeningYourChats => 'チャットを開いています';

  @override
  String get appStartingTor => 'Torを起動中';

  @override
  String get appTimedMessagesAreNot => '時限メッセージが消えていません。Kryfoを再起動してください';

  @override
  String get appVoiceMessage2 => 'ボイスメッセージ';

  @override
  String appYou(Object body) {
    return '自分：$body';
  }

  @override
  String get appThisRoomHasAlready => 'このルームはすでに期限切れです';

  @override
  String get appYouAreAlreadyIn => 'このルームにはすでに参加しています';

  @override
  String get appCouldNotMakeA => 'ルームの鍵を作成できませんでした';

  @override
  String appJoined(Object linkName) {
    return '$linkNameに参加しました';
  }

  @override
  String get roomJoinWaitingToJoin => '参加待ち';

  @override
  String get roomJoinNotAnswering => '応答なし';

  @override
  String roomJoinWaitingFor(Object room) {
    return '$roomが参加を許可するのを待っています…';
  }

  @override
  String get roomJoinWaitingLine => '参加するとここに書き込めます。';

  @override
  String get roomJoinNoAnswer => 'このルームは応答していません。';

  @override
  String get roomJoinMayHaveEnded => '終了したのかもしれません。';

  @override
  String get roomJoinFullShort => '満員';

  @override
  String get roomJoinFull => 'このルームは満員です。';

  @override
  String get roomJoinFullLine => '今は空きがありません。あとでもう一度試すか、リンクを共有した人に聞いてみてください。';

  @override
  String get appBooting => '起動中...';

  @override
  String get appSettingUpYourIdentity => 'アイデンティティを準備しています...';

  @override
  String get appAddSomeone => '相手を追加';

  @override
  String get appScanTheirCodeOr => '相手のコードをスキャンするか、もらったものを貼り付けてください：リンク、@ユーザー名、ルームのリンク。';

  @override
  String get appScanTheirCodeOrDesk => '相手からもらったものを貼り付けてください：リンク、@ユーザー名、ルームのリンク。';

  @override
  String get appScanTheirCode => '相手のコードをスキャン';

  @override
  String get appAKryfoLinkA => 'Kryfoのリンク、ルームのリンク、@name';

  @override
  String get appAddThem => '追加する';

  @override
  String get appEveryWayToAdd => 'すべての追加方法';

  @override
  String get appShowYourCodeSend => 'コードを見せる、リンクを送る、ユーザー名を取る';

  @override
  String get appHelloFromTheOther => '向こう側からこんにちは';

  @override
  String get appIdentityRestored => 'アイデンティティを復元しました';

  @override
  String get appIdentityCreated => 'アイデンティティを作成しました';

  @override
  String get appStartingTor30s => 'Torを起動中（約30秒）...';

  @override
  String get appScanOrImportA => '先に相手をスキャンかインポートしてください';

  @override
  String get appEncryptingSending30s => '暗号化して送信中（約30秒）...';

  @override
  String get appTapStartListeningFirst => '先に「待ち受け開始」をタップしてください';

  @override
  String get appYourKryfo => 'あなたのKryfo';

  @override
  String get appUriCopied => 'URIをコピーしました';

  @override
  String get appCopyUri => 'URIをコピー';

  @override
  String get appAddAKryfo => 'Kryfoを追加';

  @override
  String get appScanQr => 'QRをスキャン';

  @override
  String get appPairingCode => 'ペアリングコード';

  @override
  String get appOrPaste => '- または貼り付け -';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get appImport => 'インポート';

  @override
  String get appDev => '開発';

  @override
  String get appYourKryfo2 => 'あなたのKryfo：';

  @override
  String get appRestoredFromDisk => 'ディスクから復元しました';

  @override
  String get appStartListening => '待ち受け開始';

  @override
  String get appListening => '待ち受け中';

  @override
  String get appShowMyQr => '自分のQRを表示';

  @override
  String get appImportPeer => '相手をインポート';

  @override
  String get appPeer => '相手：';

  @override
  String get appMessageWillBeEncrypted => 'メッセージ（暗号化されます）';

  @override
  String get appEncryptSend => '暗号化して送信';

  @override
  String appStatus(Object status) {
    return '状態：$status';
  }

  @override
  String get appSpeedPrivacy => '速度とプライバシー →';

  @override
  String get appDisableAppLock => 'アプリのロックをオフにしますか？';

  @override
  String get appThePinWillBe => 'PINが削除されます。スマホを手にした人は誰でも、開くとKryfoを見られます。';

  @override
  String get appDisable => 'オフにする';

  @override
  String get appAppLockOn => 'アプリロック · オン →';

  @override
  String get appAppLockOff => 'アプリロック · オフ →';

  @override
  String get appTorIsOff => 'Torはオフです';

  @override
  String get appConnectedRoutedThrough3 => '接続済み · 3つのリレーを経由';

  @override
  String get appReadyToChatAddressFinishing => 'チャットできます · アドレスを準備中';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Torはオフです。オンにすると非公開で接続できます。';

  @override
  String get appTheFirstConnectionTakes => '最初の接続には1〜2分かかります。Torが非公開の経路を作るためです。その後は保存されるので、次からKryfoはずっと速く開きます。';

  @override
  String get appTorNoRelayYet => 'Torは起動しましたが、まだ応答するリレーがありません。Kryfoは試し続け、応答があるまでメッセージはここで待ちます。';

  @override
  String get appRelayAndFastModes => '高速はTorを通らないぶん速くなります。設定の「速度とプライバシー」にあり、何と引き換えになるかも書いてあります。';

  @override
  String get appOffline => 'オフライン';

  @override
  String get appTorOff => 'Torオフ';

  @override
  String get appTorReady => 'Tor準備完了';

  @override
  String get appConnecting2 => '接続中';

  @override
  String get appWaitingForARelay => 'リレーを待機中';

  @override
  String appStartingTorPct(Object pct) {
    return 'Torを起動中 · $pct';
  }

  @override
  String get appGettingNewMessages => '新着を受信中';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return '一時停止 · $count/$count2 · 残りを待機中';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'メディアを受信中 · $v';
  }

  @override
  String get mediaProgressCancelSending => '送信をキャンセル';

  @override
  String get metaReaderEndsBeforeItShould => '途中で終わっている';

  @override
  String get metaReaderCouldNotBeRead => '読み取れません';

  @override
  String get metaReaderExifThatCannotBe => '読み取れないexif';

  @override
  String get metaReaderSamsungTrailer => 'samsungの末尾データ';

  @override
  String metaReaderChunk(Object type) {
    return 'チャンク $type';
  }

  @override
  String get metaReaderExifFlagSet => 'exifフラグあり';

  @override
  String get metaReaderXmpFlagSet => 'xmpフラグあり';

  @override
  String metaReaderAppBlock(Object id) {
    return 'アプリブロック $id';
  }

  @override
  String get metaReaderUuidBox => 'uuidボックス';

  @override
  String metaReaderBox(Object printable) {
    return '$printableボックス';
  }

  @override
  String get metaReaderAttachedData => '添付データ';

  @override
  String metaReaderItem(Object printable) {
    return '$printable項目';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'バックグラウンドでの実行は許可済みです';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Kryfoをバックグラウンドで実行させる';

  @override
  String get miuiAutostartYourPhonePausesApps => 'スマホは電池を節約するためにアプリを一時停止します。例外にしないと、閉じている間Kryfoはメッセージを受け取れません。';

  @override
  String get commonAllow => '許可';

  @override
  String get commonSkip => 'スキップ';

  @override
  String get miuiAutostartOpenSettings => '設定を開く';

  @override
  String get miuiAutostartCouldnTOpenIt => '開けませんでした。スマホの設定で「自動起動」を探してください';

  @override
  String get batteryGuideHuawei => 'HuaweiとHonorは自動管理しているアプリを閉じます。次の画面でKryfoを探して「自動管理」をオフにし、「自動起動」「関連起動」「バックグラウンドで実行」はオンのままにしてください。';

  @override
  String get batteryGuideOppo => 'OppoとRealmeはバックグラウンドのアプリを停止します。次の画面でKryfoを探して「自動起動」を許可してください。「バッテリー」でもバックグラウンド動作を許可してください。';

  @override
  String get batteryGuideVivo => 'Vivoはバックグラウンドのアプリを停止します。次の画面でKryfoを探して、バックグラウンドでの起動を許可してください。「バッテリー」でもバックグラウンドでの高い電力使用を許可してください。';

  @override
  String get batteryGuideSamsung => 'Samsungは使われていないと判断したアプリをスリープさせます。次の画面で「バックグラウンドでの使用制限」を開き、Kryfoを「スリープしないアプリ」に追加してください。';

  @override
  String get batteryGuideOnePlus => 'OnePlusはバックグラウンドのアプリを停止します。次の画面でKryfoを探して「自動起動」を許可してください。「バッテリー」では「最適化しない」に設定してください。';

  @override
  String get batteryGuideXiaomiTitle => 'Kryfoを動かし続ける';

  @override
  String get batteryGuideXiaomi => 'Xiaomiは自動起動がオンでもバックグラウンドのアプリを停止します。メッセージを受け取り続けるには:';

  @override
  String get batteryGuideXiaomiStep1 => '自動起動: Kryfoをオンにします。';

  @override
  String get batteryGuideXiaomiStep2 => 'バッテリーセーバー: Kryfoを「制限なし」にします。';

  @override
  String get batteryGuideXiaomiStep3 => '最近のアプリ: Kryfoを長押しして鍵をタップします。「すべて消去」やスマホのクリーンアップでも動き続けます。';

  @override
  String get batteryGuideXiaomiAfter => 'それでもスマホがKryfoを停止した場合、もう一度開くまで何も届きません。';

  @override
  String get notificationsNewEncryptedMessagesFrom => '連絡先からの新しい暗号化メッセージ';

  @override
  String get notificationsNewMessage => '新着メッセージ';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => '連絡先からの新しい暗号化メッセージ';

  @override
  String get notificationsNewMessage2 => '新着メッセージ';

  @override
  String get notificationsSomeone => '誰か';

  @override
  String get notificationsEncrypted => '暗号化済み';

  @override
  String get rooms24h => '24時間';

  @override
  String roomsD(Object inDays) {
    return '$inDays日';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours時間';
  }

  @override
  String get rooms24Hours => '24時間';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => '1時間';

  @override
  String get roomsAboutAnHour => '約1時間';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString時間',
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
      other: '約$countString時間',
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
      other: '$countString分',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => '1分';

  @override
  String get roomsExpired => '期限切れ';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays日$h時間';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours時間$m分';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes分';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return '$shownだと名乗っています。ここで既に誰かが使っている名前です';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed。会ったことのない人にお金やコードを送らないでください。';
  }

  @override
  String get scamShieldAsksForSecret => 'コード、PIN、復元用の単語を求めています';

  @override
  String get scamShieldAsksForMoneyFast => '急いでお金を求めています';

  @override
  String get scamShieldPromisesProfit => '楽に儲かると言っています';

  @override
  String get scamShieldClaimsSupport => 'Kryfoやサポートチームを名乗っています';

  @override
  String get scamShieldDismiss => '閉じる';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return '名前が連絡先の$shownと同じです';
  }

  @override
  String get scamShieldLinksToALookalike => '有名サイトの偽物へのリンクがあります';

  @override
  String get commonBack => '戻る';

  @override
  String get archivedArchived => 'アーカイブ済み';

  @override
  String get archivedCount0 => '0件';

  @override
  String get archivedCount1 => '1件';

  @override
  String get archivedCount2 => '2件';

  @override
  String get archivedCount3 => '3件';

  @override
  String get archivedCount4 => '4件';

  @override
  String get archivedCount5 => '5件';

  @override
  String get archivedCount6 => '6件';

  @override
  String get archivedCount7 => '7件';

  @override
  String get archivedCount8 => '8件';

  @override
  String get archivedCount9 => '9件';

  @override
  String get archivedCount10 => '10件';

  @override
  String get archivedChatRestingHereIt => 'チャットはここで休んでいます。相手が書くまで静かなままで、書いたら一番上に戻ります。';

  @override
  String get archivedChatsRestingHere => 'チャットはここで休んでいます。誰かが書くまで静かなままで、書いたら一番上に戻ります。';

  @override
  String get archivedNothingArchived => 'アーカイブはありません';

  @override
  String get archivedArchivedChatsAreStill => 'アーカイブしたチャットもエンドツーエンドで暗号化されたままです';

  @override
  String get archivedUnarchive => 'アーカイブ解除';

  @override
  String get avatarPickerThePeopleYouMessage => 'メッセージする相手にも表示されます';

  @override
  String get avatarPickerBackToYourInitial => '頭文字に戻す';

  @override
  String get avatarPickerThatOneIsYours => 'それが今のアイコンです';

  @override
  String get avatarPickerPickAFace => 'アイコンを選ぶ';

  @override
  String get commonSave => '保存';

  @override
  String get backupPassphraseMustBeAt => 'パスフレーズは12文字以上にしてください';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString文字以上';
  }

  @override
  String get backupPassphrasesDonTMatch => 'パスフレーズが一致しません';

  @override
  String get backupBackupSavedKeepThe => 'バックアップを保存しました · パスフレーズは大切に保管してください';

  @override
  String get backupKryfoBackup => 'Kryfoのバックアップ';

  @override
  String get backupYourEncryptedKryfoBackup => '暗号化されたKryfoのバックアップです。このファイルとパスフレーズを大切に保管してください。復元には両方が必要です。';

  @override
  String get backupBackUpKryfo => 'Kryfoをバックアップ';

  @override
  String get backupBackUp => 'バックアップ';

  @override
  String get backupACopyToKeep => '保管用のコピーです。このスマホはそのまま使えます。';

  @override
  String get backupACopyToKeepDesk => '保管用のコピーです。このパソコンはそのまま使えます。';

  @override
  String get backupMoveToAnotherDevice => '別の端末に移行';

  @override
  String get backupTheFileTakesThis => 'このファイルはこのアイデンティティを持っていきます。作成した時点でこのスマホは止まります。新しいものは何も届かず、ここから送ったものは誰にも届きません。';

  @override
  String get backupTheFileTakesThisDesk => 'このファイルはこのアイデンティティを持っていきます。作成した時点でこのパソコンは止まります。新しいものは何も届かず、ここから送ったものは誰にも届きません。';

  @override
  String get backupOneEncryptedFileYour => '1つの暗号化ファイルに、あなたのアイデンティティ、連絡先、すべてのメッセージ、すべての写真・ボイスメッセージ・ファイルが入ります。別の端末でパスフレーズを使って読み込んでください。読み込むまでは、気が変わってこのスマホに残ることもできます。';

  @override
  String get backupOneEncryptedFileYourIdentityYour => '1つの暗号化ファイルに、あなたのアイデンティティ、連絡先、すべてのメッセージ、そして今このスマホにあるすべての写真・ボイスメッセージ・ファイルが入ります。今日より後のやりとりは入らないので、大事なときはまた作ってください。復元にはファイルとパスフレーズの両方が必要です。';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => '1つの暗号化ファイルに、あなたのアイデンティティ、連絡先、すべてのメッセージ、そして今このパソコンにあるすべての写真・ボイスメッセージ・ファイルが入ります。今日より後のやりとりは入らないので、大事なときはまた作ってください。復元にはファイルとパスフレーズの両方が必要です。';

  @override
  String get backupPassphrase => 'パスフレーズ';

  @override
  String get backupConfirmPassphrase => 'パスフレーズの確認';

  @override
  String backupWriting(Object progress) {
    return '書き込み中… $progress';
  }

  @override
  String get backupSaveComesAfter => '準備ができたら、保存先を選べます。';

  @override
  String get backupSaving => '保存中…';

  @override
  String backupSavedIn(String place) {
    return 'バックアップを$placeに保存しました · パスフレーズは大切に保管してください';
  }

  @override
  String get backupNotSaved => 'バックアップは保存されませんでした。ファイルはまだここにあります。';

  @override
  String get backupNotSavedNoSpace => '選んだ保存先に空き容量が足りませんでした。ファイルはまだここにあるので、別の場所を選ぶか空き容量を増やしてください。';

  @override
  String get backupShareInstead => '共有にする';

  @override
  String get backupSavedUnchecked => 'バックアップを保存しましたが、Kryfoはコピーを確認できませんでした';

  @override
  String get backupHandedOver => '選んだアプリにバックアップを渡しました · 届いたか確認してください';

  @override
  String get backupMoveReachedTitle => 'ファイルは新しいスマホに届きましたか？';

  @override
  String get backupMoveReachedTitleDesk => 'ファイルは新しい端末に届きましたか？';

  @override
  String get backupMoveReachedLine => '向こうで開くまで、このスマホは手放さないでください。';

  @override
  String get backupMoveReachedLineDesk => '向こうで開くまで、このパソコンは手放さないでください。';

  @override
  String get backupFinishTheMove => '移行を完了';

  @override
  String get backupNotYet => 'まだ';

  @override
  String get backupCreating => '作成中…';

  @override
  String get backupMakeTheFileAnd => 'ファイルを作成して移行';

  @override
  String get backupCreateBackup => 'バックアップを作成';

  @override
  String get backupNotMade => 'バックアップを作成できませんでした。もう一度お試しください。';

  @override
  String get backupNoSpace => 'このスマホにはバックアップを作る空き容量が足りません。空き容量を増やしてもう一度お試しください。';

  @override
  String get backupNoSpaceDesk => 'このパソコンにはバックアップを作る空き容量が足りません。空き容量を増やしてもう一度お試しください。';

  @override
  String get commonPhoneFull => 'スマホの空き容量がありません。空き容量を増やしてから、もう一度お試しください。';

  @override
  String get commonPhoneFullDesk => 'パソコンの空き容量がありません。空き容量を増やしてから、もう一度お試しください。';

  @override
  String get backupHiddenNotIn => '非表示のチャットは入りません。';

  @override
  String get backupHiddenIncluded => '非表示のチャットも入ります。';

  @override
  String get backupMoveHiddenStay => '非表示のチャットはこのスマホに残り、スマホと一緒に消去されます。';

  @override
  String get backupMoveHiddenStayDesk => '非表示のチャットはこのパソコンに残り、パソコンと一緒に消去されます。';

  @override
  String get backupHiddenGone => 'Kryfoがロックされたとき、非表示のチャットは閉じました。そのPINで開いてから、そこでバックアップしてください。';

  @override
  String get blockedBlocked => 'ブロック中';

  @override
  String get blockedNoOneIsBlocked => 'ブロック中の人はいません';

  @override
  String get commonUnblock => 'ブロック解除';

  @override
  String get bridgesConnected => '接続済み';

  @override
  String get bridgesFromTheTorProject => 'Tor Projectから取得';

  @override
  String get bridgesPasteFromClipboard => 'クリップボードから貼り付け';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString行を保存しました',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'ブリッジを求めると、Tor Projectにはあなたのアドレスが見えます。これは普通のことです。Tor BrowserやすべてのTorアプリもこの方法でブリッジを取得しており、相手に分かるのは誰かがブリッジを求めたということだけです。チャットについては何も分かりません。';

  @override
  String get cameraNoCameraOnThis => 'このスマホにはカメラがありません';

  @override
  String get cameraCameraNotAvailable => 'カメラを使えません';

  @override
  String get cameraCameraPermissionIsOff => 'カメラの許可がオフです';

  @override
  String get cameraOpenSettings => '設定を開く';

  @override
  String get cameraCouldNotStripThat => 'その写真の情報を削除できなかったため、破棄しました';

  @override
  String get cameraNoPhotoCameOut => '写真が撮れませんでした';

  @override
  String get cameraCouldNotStartRecording => '録画を開始できませんでした';

  @override
  String get cameraTheRecordingWasLost => '録画が失われました';

  @override
  String get cameraACopyIsIn => '写真にコピーがあります';

  @override
  String get cameraCouldNotSaveA => 'このスマホにコピーを保存できませんでした';

  @override
  String get cameraTooLongForA => 'メッセージには長すぎます · 最大50 MB';

  @override
  String get cameraNeverSavedToYour => '写真には保存されません';

  @override
  String get cameraNoExifNeverSaved => 'EXIFなし、写真には保存されません';

  @override
  String get cameraRec => '録画';

  @override
  String get cameraSwitchCamera => 'カメラを切り替え';

  @override
  String get cameraStopRecording => '録画を停止';

  @override
  String get cameraStartRecording => '録画を開始';

  @override
  String get cameraTakeAPhoto => '写真を撮る';

  @override
  String get cameraKeepACopy => 'コピーを残す';

  @override
  String get cameraUseThis => 'これを使う';

  @override
  String get chatYouAreOfflineThis => 'オフラインです · 再接続すると自動で送信されます';

  @override
  String get chatStillConnectingToTor => 'Torに接続中です · 接続したら自動で送信されます';

  @override
  String chatS(Object seconds) {
    return '$seconds秒';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds分';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds時間';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds日';
  }

  @override
  String get chat0s => '0秒';

  @override
  String chatHM(Object h, Object m) {
    return '$h時間$m分';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m分$s秒';
  }

  @override
  String chatS2(Object s) {
    return '$s秒';
  }

  @override
  String get chatNewMessages => '新着メッセージ';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '以前のメッセージが$countString件届きました',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => '保存を解除';

  @override
  String get chatForward => '転送';

  @override
  String get commonShare => '共有';

  @override
  String get commonCopied => 'コピーしました';

  @override
  String get commonCopy => 'コピー';

  @override
  String get chatUnpin => 'ピン留めを解除';

  @override
  String get chatPin => 'ピン留め';

  @override
  String get chatStopSending => '送信を中止';

  @override
  String get chatUnsend => '送信取消';

  @override
  String get commonEdit => '編集';

  @override
  String get chatYou => 'あなた';

  @override
  String get chatUnsendMessage => 'メッセージの送信を取り消す';

  @override
  String get chatItDisappearsWithNo => '全員に対して削除されます。';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このチャットには既に$countString件のピン留めがあります',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'このメッセージのピン留めを解除しますか？';

  @override
  String get chatPinThisMessage => 'このメッセージをピン留めしますか？';

  @override
  String get chatItLeavesThePinned => '2人ともピン留めの一覧から外れます。';

  @override
  String get chatItGoesUnderThe => '2人ともチャットの一番上のピン留めに表示されます。';

  @override
  String get chatPinIt => 'ピン留め';

  @override
  String get chatNotNow => '後で';

  @override
  String get chatEditMessage => 'メッセージを編集';

  @override
  String get chat30Seconds => '30秒';

  @override
  String get chat1Minute => '1分';

  @override
  String get chat5Minutes => '5分';

  @override
  String get chat1Hour => '1時間';

  @override
  String get chat24Hours => '24時間';

  @override
  String get chatGhostTimer => '時限メッセージ';

  @override
  String get chatHowLongAfterReading => '読まれてからどれくらいでメッセージを消しますか？自分のメッセージは送信した時から数えます。';

  @override
  String get chatCamera => 'カメラ';

  @override
  String get chatNoExifNeverSaved => 'exifなし、写真には保存されません';

  @override
  String get chatGallery => 'ギャラリー';

  @override
  String get chatVideo => '動画';

  @override
  String get chatGifFromPhone => 'スマホのGIF';

  @override
  String get chatGifFromPhoneDesk => 'パソコンのGIF';

  @override
  String get chatFile2 => 'ファイル';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'これらのファイルを送信しますか？',
      one: 'このファイルを送信しますか？',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => '送信';

  @override
  String get chatCouldNotReadThat => 'そのファイルを読み込めませんでした';

  @override
  String get chatFileEmpty => 'そのファイルは空です';

  @override
  String get chatCouldNotCleanThat => 'その動画をクリーンにできませんでした';

  @override
  String get chatGifTooBig8 => 'GIFが大きすぎます · 最大8 MB';

  @override
  String get chatCouldNotCleanThatGif => 'そのGIFをクリーンにできませんでした';

  @override
  String get chatTorIsNotUp => 'Torがまだ接続されていません · リンクのプレビューなし';

  @override
  String get chatCouldnTReachIt => 'ページにアクセスできませんでした · リンクのプレビューなし';

  @override
  String get chatNoTitleCameBack => 'そのページにはタイトルがありません · リンクのプレビューなし';

  @override
  String get chatCouldnTFetchIt => 'プレビューを読み込めませんでした';

  @override
  String get chatNoSignalSessionRe => 'Signalセッションがありません: もう一度ペアリングしてください';

  @override
  String get chatMessageUnavailable => 'メッセージを表示できません';

  @override
  String get chatYou2 => 'あなた';

  @override
  String get chatThem => '相手';

  @override
  String get chatVoiceMessage => 'ボイスメッセージ';

  @override
  String get chatQuotedPhoto => '写真';

  @override
  String get chatViewContact => '連絡先を表示';

  @override
  String get chatUnmuteNotifications => '通知のミュートを解除';

  @override
  String get chatMuteNotifications => '通知をミュート';

  @override
  String get chatArchiveChat => 'チャットをアーカイブ';

  @override
  String get chatWallpaper => '壁紙';

  @override
  String get chatNoteOnThisContact => 'この連絡先のメモ';

  @override
  String get chatPinToTop => '一番上にピン留め';

  @override
  String get chatBlockContact => '連絡先をブロック';

  @override
  String get chatUnpinned => 'ピン留めを解除しました';

  @override
  String get chatPinnedToTop => '一番上にピン留めしました';

  @override
  String get chatJustForYouNever => 'あなただけのものです。送信されず、このスマホから出ることはありません。';

  @override
  String get chatJustForYouNeverDesk => 'あなただけのものです。送信されず、このパソコンから出ることはありません。';

  @override
  String get chatAQuietReminder => 'ちょっとしたメモ…';

  @override
  String get chatNoteSaved => 'メモを保存しました';

  @override
  String get chatEveryMessageHereIs => 'ここにあるすべてのメッセージがこのスマホから消去されます。消えるのはあなたのコピーだけで、相手の端末には影響しません。';

  @override
  String get chatEveryMessageHereIsDesk => 'ここにあるすべてのメッセージがこのパソコンから消去されます。消えるのはあなたのコピーだけで、相手の端末には影響しません。';

  @override
  String get chatClear => 'クリア';

  @override
  String get chatClearChatTitle => 'チャットをクリア';

  @override
  String chatClearAlsoFor(String name) {
    return '$name側もクリア';
  }

  @override
  String get chatClearOnlyYou => '自分の側だけクリアしますか？';

  @override
  String get chatClearForBoth => 'お互いの側でクリアしますか？';

  @override
  String get chatClearNeedsLatest => '相手側に最新のKryfoが必要です';

  @override
  String get chatBlockThisContact => 'この連絡先をブロックしますか？';

  @override
  String get chatTheirMessagesStopArriving => '相手のメッセージは届かなくなり、チャットの一覧からも消えます。相手に通知されることはありません。設定からいつでもブロックを解除できます。';

  @override
  String get commonBlock => 'ブロック';

  @override
  String get chatSaved => '保存済み';

  @override
  String get chatRemovedFromSaved => '保存済みから外しました';

  @override
  String get chatForwardTo => '転送先';

  @override
  String get chatNoContactsToForward => '転送できる連絡先がありません';

  @override
  String get chatToday => '今日';

  @override
  String get chatYesterday => '昨日';

  @override
  String get chatThisMessageCanT => 'このメッセージは表示できません';

  @override
  String get chatJumpToTheNewest => '最新へ移動';

  @override
  String get chatBuildingAPrivateRoute => '非公開の経路を作成中 · 遅いのは最初の接続だけで、次からはすぐです。今送ったものは順番待ちになり、自動で届きます。';

  @override
  String get chatTheNextPhotoYou => '次に送る写真は保護された状態で開きます · Kryfoがスクリーンショットをブロックします';

  @override
  String get chatPhotoProtectionOff => '写真の保護はオフ';

  @override
  String get chatAcceptToReplyThey => '返信するには承認してください。承認するまで、相手はあと1件メッセージを送れます。';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducerがあなたを紹介しました。返信するには承認してください。';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return '$vouchNamesがあなたたちを紹介しました。あいさつしましょう。相手にもあなたの名刺が届いています。';
  }

  @override
  String get chatIntroduceTo => '紹介する…';

  @override
  String get chatAcceptThemFirst => '先に承認してください';

  @override
  String get chatMessageRequest => 'メッセージリクエスト';

  @override
  String get chatSeesInRequests => '相手のリクエストに届き、そこで承認できます。';

  @override
  String get chatWaitingForThemTo => '相手がリクエストを承認するのを待っています';

  @override
  String get chatWaitsToSend => '送信待ち';

  @override
  String get chatSendsWhenAccepted => '相手が承認すると送信されます';

  @override
  String get chatTheyMayNotKnow => '承認したことが相手に伝わっていない可能性があります';

  @override
  String get chatYouBlockedThisContact => 'この連絡先をブロックしています';

  @override
  String get chatSupporter => 'サポーター';

  @override
  String get chatEncryptedDirect => '暗号化 · 直接';

  @override
  String get chatEncryptedOverTor => '暗号化 · Tor経由';

  @override
  String get chatSearchThisChat => 'このチャットを検索';

  @override
  String get chatContactOptions => '連絡先のオプション';

  @override
  String get commonClose => '閉じる';

  @override
  String get chatFindInConversation => '会話内を検索';

  @override
  String get chatNoMatches => '一致なし';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString*/$countString件',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => '前の一致';

  @override
  String get chatNextMatch => '次の一致';

  @override
  String get chatPhotoUnavailable => '写真を表示できません';

  @override
  String get chatDelivered => '配信済み';

  @override
  String get chatEdited => '編集済み';

  @override
  String get chatFailedTapToRetry => '失敗 · タップして再試行';

  @override
  String get chatReplyingTo => '相手に返信';

  @override
  String get chatReplyingToYourself => '自分に返信';

  @override
  String get chatReply => '返信';

  @override
  String get chatSayHi => 'あいさつしましょう。';

  @override
  String get chatTheirWordsComing => 'メッセージが届くところです…';

  @override
  String get chatJustTheTwoOf => '2人だけの、エンドツーエンドで暗号化された会話です。';

  @override
  String get chatSealLine => 'エンドツーエンドで暗号化';

  @override
  String get chatSayHiSoThey => 'あいさつして相手に知らせましょう';

  @override
  String get chatTheyWonTKnow => '最初のメッセージが届くまで、相手はあなたに追加されたことを知りません。';

  @override
  String get chatWave => '手を振る';

  @override
  String get chatMicPermissionNeeded => 'マイクの許可が必要です';

  @override
  String get chatTheMicWouldNot => 'マイクを起動できませんでした。もう一度お試しください';

  @override
  String get chatReleaseToCancel => '指を離してキャンセル';

  @override
  String get chatVoiceHiddenSlideTo => 'ボイスチェンジ中 · スライドしてキャンセル';

  @override
  String get chatSlideToCancel => 'スライドしてキャンセル';

  @override
  String get chatGhostMode => '時限メッセージ';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return '$humanBurn後に消える';
  }

  @override
  String get chatTimedMessages => '時限メッセージ';

  @override
  String get chatOpenTheCamera => 'カメラを開く';

  @override
  String get chatMessage => 'メッセージ';

  @override
  String get commonSend => '送信';

  @override
  String get chatHoldToRecord => '長押ししてボイスメッセージを録音';

  @override
  String get chatSecurityCodeChanged => 'セキュリティコードが変わりました';

  @override
  String get chatCompareTitle => '安全番号を照合';

  @override
  String chatCompareLine(Object peerName) {
    return '3つの単語は真似できます。このチャットの相手が本当に$peerNameか確かめるには、直接会うか通話で安全番号を照合してください。';
  }

  @override
  String get chatCompareLater => '後で';

  @override
  String get chatCompareNow => '照合';

  @override
  String chatKeyHeldLine(Object peerName) {
    return '$peerNameは以前に確認済みです。新しい番号を確かめるか新しい鍵を受け入れるまで、何も送信されません。相手のメッセージは引き続き届きます。';
  }

  @override
  String get chatCheckTheNumber => '番号を確かめる';

  @override
  String get chatAcceptNewKey => '新しい鍵を受け入れる';

  @override
  String get chatAcceptNewKeyTitle => '相手の新しい鍵を受け入れますか？';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return '以後Kryfoは確認なしで新しい鍵に送信し、$peerNameは確認済みではなくなります。いつでもまた確認できます。';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerNameがアプリを入れ直したか、誰かがなりすましている可能性があります。確かめるには安全番号を照合してください。';
  }

  @override
  String get chatOk => 'OK';

  @override
  String get chatVerify => '確認';

  @override
  String get cleanKryfoCanTClean => 'Kryfoはこの種類のファイルをまだクリーンにできません。';

  @override
  String get cleanThisIsAMotion => 'これはモーションフォトです。';

  @override
  String get cleanThisPictureIsToo => 'この画像は大きすぎてここではクリーンにできません。';

  @override
  String get cleanThisFileIsDamaged => 'このファイルは壊れているか途中で切れています。';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfoはこのファイルをクリーンにできませんでした。';

  @override
  String get cleanNotEnoughRoomOn => 'スマホの空き容量が足りません。';

  @override
  String get cleanNotEnoughRoomOnDesk => 'パソコンの空き容量が足りません。';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfoはそのファイルを開けませんでした。';

  @override
  String get cleanItCleansJpegPng => 'JPEG、PNG、WebP、HEIC、AVIF、GIF、MP4、MOVをクリーンにできます。何も変更していません。';

  @override
  String get cleanItHoldsAShort => '画像の横に短い動画が入っていて、Kryfoはその部分をまだクリーンにできません。カメラでモーションをオフにするか、スクリーンショットを送ってください。';

  @override
  String get cleanPicturesOver64Mb => '64 MBを超える画像はスマホではクリーンにしません。何も変更していません。';

  @override
  String get cleanPicturesOver64MbDesk => '64 MBを超える画像はパソコンではクリーンにしません。何も変更していません。';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfoは最後まで読み込めなかったので、クリーンとは言えません。コピーは作っていません。';

  @override
  String get cleanSomethingInsideIsOf => '削除方法の分からない種類のものが中に入っているため、コピーは作っていません。';

  @override
  String get cleanFreeSomeSpaceAnd => '空き容量を増やしてもう一度お試しください。何も変更していません。';

  @override
  String get cleanTheAppThatShared => '共有元のアプリがファイルを取り消した可能性があります。もう一度共有してください。';

  @override
  String get cleanTheAppThatSharedDesk => '移動されたか、別のアプリが使用中の可能性があります。もう一度選んでください。';

  @override
  String get cleanNoAppOnThis => 'このスマホにはファイルを受け取るアプリがありませんでした。';

  @override
  String get cleanCouldNotSaveIt => '保存できませんでした。スマホの空き容量を確認してください。';

  @override
  String get cleanCouldNotSaveItDesk => '保存できませんでした。パソコンの空き容量を確認してください。';

  @override
  String get cleanTheOriginalIsGone => '元のファイルは削除しました。クリーンなコピーは残っています。';

  @override
  String get cleanAndroidWouldNotDelete => 'Androidが削除を許可しませんでした。ギャラリーから手動で削除してください。';

  @override
  String get cleanCleanCopy => 'クリーンなコピー';

  @override
  String get cleanShareCleanCopy => 'クリーンなコピーを共有';

  @override
  String get cleanSaveToGallery => 'ギャラリーに保存';

  @override
  String get cleanSaveToGalleryDesk => 'クリーンなコピーを保存';

  @override
  String get commonStop => '停止';

  @override
  String get cleanReadingTheFile => 'ファイルを読み込み中';

  @override
  String get cleanCleaning => 'クリーン中';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'すべてこのスマホの中に残ります。';

  @override
  String get cleanEverythingStaysOnThisDesk => 'すべてこのパソコンの中に残ります。';

  @override
  String get cleanAlreadyClean => 'もともとクリーンです。';

  @override
  String get cleanClean => 'クリーンです。';

  @override
  String get cleanThereWasNothingTo => '見つかるものはありませんでした。';

  @override
  String get cleanNothingLeftToFind => 'もう何も見つかりません。';

  @override
  String get cleanSameVideoSameQuality => '同じ動画、同じ画質';

  @override
  String get cleanSamePictureSameQuality => '同じ画像、同じ画質';

  @override
  String get cleanSamePicture => '同じ画像';

  @override
  String cleanRemoved(Object label) {
    return '$label、削除済み';
  }

  @override
  String get cleanRemoved2 => '削除済み';

  @override
  String get cleanWithTheLocationInside => '位置情報が入ったままです。それを手にした人には、あなたのいる通りまで分かります。';

  @override
  String get cleanWithEverythingItKnew => '知っていたことがすべて入ったままです。';

  @override
  String get cleanOriginal => '元のファイル';

  @override
  String get cleanClean2 => 'クリーン';

  @override
  String get cleanSavedToYourGallery => 'ギャラリーに保存しました。';

  @override
  String get cleanSavedToYourGalleryDesk => '選んだ場所に保存しました。';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return '元のファイルもまだあります。$what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return '元のファイルはまだ元の場所にあります。${what}Kryfoはここから削除できないので、元のアプリで削除してください。';
  }

  @override
  String get cleanDeleteTheOriginal => '元のファイルを削除';

  @override
  String get cleanKeepBoth => '両方残す';

  @override
  String get commonDone => '完了';

  @override
  String get cleanAndroidWillAskYou => 'ANDROIDが確認を求めます';

  @override
  String get contactYourNameForThem => 'あなたが付ける名前';

  @override
  String get contactStaysOnThisPhone => 'このスマホにだけ保存されます。相手に見られることはありません。';

  @override
  String get contactStaysOnThisPhoneDesk => 'このパソコンにだけ保存されます。相手に見られることはありません。';

  @override
  String get contactClear => 'クリア';

  @override
  String get contactMessage => 'メッセージ';

  @override
  String get contactKeysVerified => '鍵を確認済み';

  @override
  String get contactVerifyKeys => '鍵を確認';

  @override
  String get contactVouches => '推薦';

  @override
  String get contactUnmute => 'ミュート解除';

  @override
  String get contactMute => 'ミュート';

  @override
  String get contactUnpin => 'ピン留めを解除';

  @override
  String get contactPinToTop => '一番上にピン留め';

  @override
  String get contactArchive => 'アーカイブ';

  @override
  String get contactOutOfTheList => '相手がまた書くまで一覧から外れます';

  @override
  String contactBlock(Object name) {
    return '$nameをブロックしますか？';
  }

  @override
  String get contactTheirMessagesStopArriving => '相手のメッセージは届かなくなります。相手に通知されることはありません。';

  @override
  String get contactDeleteChat => 'チャットを削除';

  @override
  String get contactMessagesAndContactGone => 'メッセージと連絡先がこのスマホから消えます';

  @override
  String get contactMessagesAndContactGoneDesk => 'メッセージと連絡先がこのパソコンから消えます';

  @override
  String get contactDeleteThisChat => 'このチャットを削除しますか？';

  @override
  String get contactEveryMessageAndThe => 'すべてのメッセージと連絡先がこのスマホから消えます。相手には何も送信されません。';

  @override
  String get contactEveryMessageAndTheDesk => 'すべてのメッセージと連絡先がこのパソコンから消えます。相手には何も送信されません。';

  @override
  String get commonDelete => '削除';

  @override
  String get contactDeleted => '削除しました';

  @override
  String get contactToday => '今日';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => '確認済み';

  @override
  String get contactChatting => 'チャット期間';

  @override
  String get contactNothingSharedYet => 'まだ共有されたものはありません';

  @override
  String contactSharedMedia(Object count) {
    return '共有したメディア · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'バッジがもらえます';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => '手動 · バッジなし';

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
        'supporter': '以前のbitcoinでの支払いを確認しました · サポーターバッジを獲得',
        'patron': '以前のbitcoinでの支払いを確認しました · パトロンバッジを獲得',
        'guardian': '以前のbitcoinでの支払いを確認しました · ガーディアンバッジを獲得',
        'other': '以前のbitcoinでの支払いを確認しました · サポーターバッジを獲得',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => '支援';

  @override
  String get donateKeepKryfo => 'Kryfoを*独立*したままに';

  @override
  String get donateNoAdsNoInvestors => '広告も投資家も、売るものもありません。支援者からの寄付で動いています。';

  @override
  String get donateBackItAnonymouslyBadge => '匿名で支援できます。バッジは希望者のみ。\n*プライバシー機能はすべて無料です。*';

  @override
  String get donateAuditTitle => 'セキュリティ監査の資金を支援';

  @override
  String get donateAuditLine => 'ここでの寄付は独立したセキュリティ監査に使われます。報告書はすべて公開されます。';

  @override
  String get donateCard => 'カード';

  @override
  String get donateCardOneTime => 'ブラウザで行う一回限りの寄付です。金額は自由に選べます。';

  @override
  String get donateCardMarios => '財務管理団体の準備が整うまで、カードでの支払いはMariosに直接届きます。';

  @override
  String get donateCardSeesName => '決済会社にはあなたの名前が見えます。暗号資産なら非公開で支援できます。';

  @override
  String get donateCardPay => 'カードで支払う';

  @override
  String get donateNoBitcoinCard => 'Bitcoinがない場合はカードで';

  @override
  String get donateCardNoBadge => 'カードでの寄付ではバッジはもらえません。';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinNameのアドレス · ウォレットと照合してください';
  }

  @override
  String get donateAddressCopiedClearsIn => 'アドレスをコピーしました · 60秒後に消去';

  @override
  String get donateCopyAddress => 'アドレスをコピー';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoinは私たち自身のノードで確認するので、支払いが届けばバッジは自動でもらえます。';

  @override
  String get donateWeCanTVerify => 'このチェーンは、あなたのことを外部サービスに問い合わせない限り確認できないので、確認しません。送るのは自由ですが、バッジはもらえません。';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Bitcoinのバッジにはプライベートが必要です';

  @override
  String get donateSwitchToOnion => 'プライベートに切り替える';

  @override
  String get donatePayWithBitcoin => 'bitcoinで支払う  →';

  @override
  String get donateBadgesStartAt20 => 'バッジは\$20から';

  @override
  String get donateShowTheAddress => 'アドレスを表示';

  @override
  String donateReviewAmount(String amount) {
    return 'bitcoinで$amount';
  }

  @override
  String get donateWhatTheBadgeGives => 'バッジでできること';

  @override
  String get donateGivesMark => '名前の横に印が付きます。誰に見せるか、見せないかはあなたが決めます。';

  @override
  String get donateGivesReceipt => '署名付きの領収書がこのスマホに保存されます。アカウントなしでバッジを証明できます。';

  @override
  String get donateGivesReceiptDesk => '署名付きの領収書がこのパソコンに保存されます。アカウントなしでバッジを証明できます。';

  @override
  String get donateGivesFree => 'バッジの有無にかかわらず、プライバシー機能はすべて無料のままです。';

  @override
  String get donateAddressOnTap => 'アドレスは下をタップしたときに作られます。1時間はあなた専用なので、戻ってきても同じアドレスです。';

  @override
  String get donateBitcoinBusy => 'Bitcoinは今混み合っています。後でもう一度試すか、カードで支払ってください。';

  @override
  String get donateBusyPlainAddress => '下のアドレスにbitcoinを送ることはできます。バッジはもらえません。';

  @override
  String get donateSameAddressAgain => 'これは前に開いたアドレスです。既に送った場合は、ここでお待ちください。';

  @override
  String get donateReachingThePaymentService => 'Tor経由で決済サービスに接続中…';

  @override
  String get donateThisCanTakeUp => '1〜2分かかることがあります';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited秒 · 1〜2分かかることがあります';
  }

  @override
  String get donateUseTheAddressInstead => '代わりにアドレスを使う';

  @override
  String get donateThePaymentServiceIs => '決済サービスはonionなので、プライベートでしか接続できません。何も送信していません。';

  @override
  String get donateTorWasSlowTo => 'Torから決済サービスへの接続に時間がかかりました。下のアドレスに寄付はできますが、バッジは自動ではもらえません。バッジが必要なら後でもう一度お試しください。';

  @override
  String get donateThePaymentServiceIsHavingTrouble => '決済サービスに今問題が起きています。下のアドレスに寄付はできますが、バッジは自動ではもらえません。バッジが必要なら後でもう一度お試しください。';

  @override
  String get commonTryAgain => 'もう一度';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'この金額をそのまま送ってください · 残り$fmtLeftで期限切れ';
  }

  @override
  String get donateOpenWallet => 'ウォレットを開く';

  @override
  String get donateThisScreenUpdatesItself => '支払いが確認されると、この画面はすぐに自動で更新されます。\n開いたままにしてください。何も保存されず、あなたを特定するものもありません。';

  @override
  String get donateWatchingTheChainFor => 'チェーン上であなたの支払いを待っています';

  @override
  String get donateThisInvoiceExpired => 'この請求は期限切れです';

  @override
  String get donateInvoicesTimeOutIf => '請求には期限があります。既に支払った場合はこの画面を開いたままにしてください。しばらくは1分ごとに、そして次に「支援」を開いたときにも、サービスに再確認します。新しい請求はいつでも作れます。';

  @override
  String get donateNewInvoice => '新しい請求';

  @override
  String get donateIPaidCheckAgain => '支払い済み、再確認';

  @override
  String get donateNoWallet => 'ここにはbitcoinのリンクを開けるウォレットアプリがありません。代わりにアドレスをコピーしてください。';

  @override
  String get donateChecking => '確認中…';

  @override
  String get donateNotSeenYet => 'まだ確認できません。支払いが表示されるまで数分かかることがあります。';

  @override
  String get donatePaymentConfirmed => '支払いを確認しました';

  @override
  String get donateThankYouForKeeping => 'Kryfoの独立を支えてくれてありがとうございます。';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'チェーン上で確認しました。あなたはサポーターです。誰にも取り消せません。',
        'patron': 'チェーン上で確認しました。あなたはパトロンです。誰にも取り消せません。',
        'guardian': 'チェーン上で確認しました。あなたはガーディアンです。誰にも取り消せません。',
        'other': 'チェーン上で確認しました。あなたはサポーターです。誰にも取り消せません。',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'チェーン上で確認しました。再びの支援ありがとうございます。サポーターバッジはそのままです。',
        'patron': 'チェーン上で確認しました。再びの支援ありがとうございます。パトロンバッジはそのままです。',
        'guardian': 'チェーン上で確認しました。再びの支援ありがとうございます。ガーディアンバッジはそのままです。',
        'other': 'チェーン上で確認しました。再びの支援ありがとうございます。サポーターバッジはそのままです。',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'バッジを付ける';

  @override
  String get donateJustGladToHelp => '役に立てればそれでいい';

  @override
  String get gettingMessagesAlwaysOn => '常時接続';

  @override
  String get gettingMessagesMostPrivate => '最もプライベート';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => '電池を最も使います。\nすぐに届き、Torの外には何も出ません。';

  @override
  String get gettingMessagesArriveInstantlyFast => '電池を最も使います。\n高速ならすぐに届きます。';

  @override
  String get gettingMessagesCheckIns => '定期確認';

  @override
  String get gettingMessagesLightest => '最も軽い';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfoは15分ごとに確認するので、メッセージが遅れることがあります。\n電池にやさしい方法です。';

  @override
  String get gettingMessagesAGenericAlertWith => '送信者もメッセージ本文もない、一般的な通知';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Kryfoがロック中でも、通知にメッセージ本文を表示します。';

  @override
  String get gettingMessagesWhenThePhoneSits => 'スマホを動かさずに置いておくと、Androidは定期確認の間隔を空けます。上の行には実際の最後の確認が表示されます。Kryfoを開いている間は接続したままです。';

  @override
  String get groupChatJumpToTheNewest => '最新へ移動';

  @override
  String get groupChatYou => 'あなた';

  @override
  String get groupChatVoiceMessage => 'ボイスメッセージ';

  @override
  String get groupChatQuotedPhoto => '写真';

  @override
  String get groupChatMessageUnavailable => 'メッセージを表示できません';

  @override
  String get groupChatTorIsNotUp => 'Torがまだ接続されていません · リンクのプレビューなし';

  @override
  String get groupChatCouldnTReachIt => 'ページにアクセスできませんでした · リンクのプレビューなし';

  @override
  String get groupChatNoTitleCameBack => 'そのページにはタイトルがありません · リンクのプレビューなし';

  @override
  String get groupChatCouldnTFetchIt => 'プレビューを読み込めませんでした';

  @override
  String get groupChatCamera => 'カメラ';

  @override
  String get groupChatGallery => 'ギャラリー';

  @override
  String get groupChatVideo => '動画';

  @override
  String get groupChatGifFromPhone => 'スマホのGIF';

  @override
  String get groupChatGifFromPhoneDesk => 'パソコンのGIF';

  @override
  String get groupChatCouldNotReadThat => 'そのファイルを読み込めませんでした';

  @override
  String get groupChatGifTooBig8 => 'GIFが大きすぎます · 最大8 MB';

  @override
  String get groupChatCouldNotCleanThat => 'そのGIFをクリーンにできませんでした';

  @override
  String get groupChatCouldNotCleanThatVideo => 'その動画をクリーンにできませんでした';

  @override
  String get groupChatToday => '今日';

  @override
  String get groupChatYesterday => '昨日';

  @override
  String get groupChatYou2 => 'あなた';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このチャットには既に$countString件のピン留めがあります',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'このメッセージのピン留めを解除しますか？';

  @override
  String get groupChatPinThisMessage => 'このメッセージをピン留めしますか？';

  @override
  String get groupChatItLeavesThePinned => 'ここにいる全員のピン留めの一覧から外れます。';

  @override
  String get groupChatItGoesUnderThe => 'ここにいる全員のチャットの一番上のピン留めに表示されます。';

  @override
  String get groupChatUnpin => 'ピン留めを解除';

  @override
  String get groupChatPinIt => 'ピン留め';

  @override
  String get groupChatNotNow => '後で';

  @override
  String get groupChatSaved => '保存済み';

  @override
  String get groupChatRemovedFromSaved => '保存済みから外しました';

  @override
  String get groupChatForwardTo => '転送先';

  @override
  String get groupChatNoContactsToForward => '転送できる連絡先がありません';

  @override
  String get groupChatEditMessage => 'メッセージを編集';

  @override
  String get groupChatUnsendMessage => 'メッセージの送信を取り消す';

  @override
  String get groupChatItDisappearsWithNo => '全員に対して削除されます。';

  @override
  String get groupChatUnsend => '送信取消';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'このルームと中のすべては$expiryWords後に消えます';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return '時限メッセージ · $fmtBurn後に消える';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'グループを作成しました。あいさつしましょう。';

  @override
  String get groupChatNoMessagesYet => 'まだメッセージはありません。';

  @override
  String get groupChatEveryoneHereReads => 'ここにいる全員があなたの書いたことを読めます。';

  @override
  String get groupChatNobodyHereYet => 'まだ誰もいません。';

  @override
  String get groupChatShareTheRoomLink => 'ルームのリンクを共有しましょう。参加した人は、その時から書かれたことを読めます。';

  @override
  String get groupChatNobodyToReadIt => 'ここには読む人が他に誰もいません。';

  @override
  String get groupChatThisMessageCanT => 'このメッセージは表示できません';

  @override
  String groupChatS(Object s) {
    return '$s秒';
  }

  @override
  String groupChatM(Object s) {
    return '$s分';
  }

  @override
  String groupChatH(Object s) {
    return '$s時間';
  }

  @override
  String groupChatD(Object s) {
    return '$s日';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString人が参加中',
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
      other: 'メンバー$countString人',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'このチャットを検索';

  @override
  String groupChatReplyingTo(Object name) {
    return '$nameに返信';
  }

  @override
  String get groupChatReplyingToYou => 'あなたに返信';

  @override
  String get groupChatOpenTheCamera => 'カメラを開く';

  @override
  String get groupChatMessage => 'メッセージ';

  @override
  String get groupChatSupporter => 'サポーター';

  @override
  String get groupChatEdited => '編集済み';

  @override
  String get groupChatTapToRetry => '! タップして再試行';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: '送信済み · $countString人中$haveString人が受信',
      zero: '送信済み · 配信中',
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
      other: '送信済み · $countString人に届きませんでした',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => '返信';

  @override
  String get groupChatPin => 'ピン留め';

  @override
  String get groupChatUnsave => '保存を解除';

  @override
  String get groupChatForward => '転送';

  @override
  String get groupInfoGroup => 'グループ';

  @override
  String get groupInfoRenameGroup => 'グループ名を変更';

  @override
  String get groupInfoRename => '名前を変更';

  @override
  String get groupInfoNoContactsToAdd => '追加できる連絡先がありません';

  @override
  String get groupInfoCouldNotAdd => '追加できませんでした';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloIdを外しますか？';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'このグループのメッセージが相手に届かなくなります。';

  @override
  String get groupInfoResetLink => 'リンクをリセット';

  @override
  String get groupInfoResetTheRoomLink => 'ルームのリンクをリセットしますか？';

  @override
  String get groupInfoResetLinkLine => '古いリンクは使えなくなります。ルームにいる人はそのまま残り、新しいリンクを受け取ります。';

  @override
  String get groupInfoRemoveRoomLine => 'ルームのリンクがあれば、また参加できます。入れないようにするにはリンクをリセットしてください。ルームに残っている人には新しいリンクが届きます。';

  @override
  String get groupInfoRemoveAndResetLink => '外してリンクをリセット';

  @override
  String get groupInfoCouldNotResetLink => 'リンクをリセットできませんでした';

  @override
  String get roomLinkNewLinkTheOld => '新しいリンクです。古いリンクはもう使えません。';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'グループは最大$countString人までです',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => '外す';

  @override
  String get groupInfoClearChat => 'チャットをクリアしますか？';

  @override
  String get groupInfoEveryMessageHereIs => 'ここにあるすべてのメッセージがこのスマホから消去されます。消えるのはあなたのコピーだけで、他のメンバーのコピーは残ります。';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'ここにあるすべてのメッセージがこのパソコンから消去されます。消えるのはあなたのコピーだけで、他のメンバーのコピーは残ります。';

  @override
  String get groupInfoClear => 'クリア';

  @override
  String get groupInfoChatCleared => 'チャットをクリアしました';

  @override
  String get groupInfoLeaveRoom => 'ルームから退出しますか？';

  @override
  String get groupInfoLeaveGroup => 'グループから退出しますか？';

  @override
  String get groupInfoEverythingInItIs => '中のすべてが今すぐこのスマホから消去され、ここで使った鍵は完全に失われます。';

  @override
  String get groupInfoEverythingInItIsDesk => '中のすべてが今すぐこのパソコンから消去され、ここで使った鍵は完全に失われます。';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return '$nameから外されました';
  }

  @override
  String get groupInfoLeaveGroupLine => 'メッセージが届かなくなり、中のすべてがこのスマホから消去されます。';

  @override
  String get groupInfoLeaveGroupLineDesk => 'メッセージが届かなくなり、中のすべてがこのパソコンから消去されます。';

  @override
  String get groupInfoLeaveGroupAdmin => 'メッセージが届かなくなり、中のすべてがこのスマホから消去されます。あなたは管理者なので、退出するとメンバーの変更やグループ名の変更は誰にもできなくなります。';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'メッセージが届かなくなり、中のすべてがこのパソコンから消去されます。あなたは管理者なので、退出するとメンバーの変更やグループ名の変更は誰にもできなくなります。';

  @override
  String get groupInfoLeaveRoomMaker => '中のすべてが今すぐこのスマホから消去され、ここで使った鍵は完全に失われます。このルームはあなたが作ったので、そのリンクでは誰も入れなくなります。';

  @override
  String get groupInfoLeaveRoomMakerDesk => '中のすべてが今すぐこのパソコンから消去され、ここで使った鍵は完全に失われます。このルームはあなたが作ったので、そのリンクでは誰も入れなくなります。';

  @override
  String get groupInfoLeave => '退出';

  @override
  String get groupInfoGroupInfo => 'グループ情報';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メンバー$countString人',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => '管理者';

  @override
  String get groupInfoMembers2 => 'メンバー';

  @override
  String get groupInfoInvite => '招待';

  @override
  String get commonAdd => '追加';

  @override
  String get groupInfoYou => 'あなた';

  @override
  String get groupInfoRemoveFromGroup => 'グループから外す';

  @override
  String get groupInfoWallpaper => '壁紙';

  @override
  String get groupInfoSharedMedia => '共有したメディア';

  @override
  String get groupInfoLeaveRoom2 => 'ルームから退出';

  @override
  String get groupInfoLeaveGroup2 => 'グループから退出';

  @override
  String get groupInfoAddMembers => 'メンバーを追加';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength人を追加';
  }

  @override
  String handleYouAre(Object h) {
    return 'あなたは@$hです';
  }

  @override
  String get handlePublicHandle => '公開ユーザー名';

  @override
  String get handleOptionalYourThreeWords => '任意です。どちらでも3つの単語はそのまま使えます。';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'ひとこと自己紹介 · 任意';

  @override
  String get handleClaiming => '取得中…';

  @override
  String get handleClaimThisHandle => 'このユーザー名を取得';

  @override
  String get handleAnyoneWithThisLink => 'このリンクを持っている人なら誰でも、あなたと非公開のチャットを始められます。リンクに含まれるのはあなたの招待だけです。';

  @override
  String get handleLinkCopied => 'リンクをコピーしました';

  @override
  String get handleDeleteThisHandle => '@nameを外す';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handleを外しますか？';
  }

  @override
  String get handleDeleteLine => 'Kryfoはこれを送らなくなります。連絡先には、相手の電話が確認したときから、相手が付けた名前か3つの単語が表示されます。';

  @override
  String get handleDeleteYes => '@nameを外す';

  @override
  String get handleDeleting => '外しています…';

  @override
  String get handleChecking => '確認中…';

  @override
  String get handleAvailable => '使用できます';

  @override
  String get handleAlreadyTaken => '既に使われています';

  @override
  String get handleNameRule => '5〜20文字: a-z、0-9、_';

  @override
  String get handleWhatAHandleDoes => 'ユーザー名でできること';

  @override
  String get handleAnyoneWhoKnowsIt => 'それを知っている人は誰でも、あなたにメッセージを送りたいとリクエストできます。ページにあるのはあなたの招待と書いたひとことだけで、誰が見たかの記録も残しません。いつでも削除できます。';

  @override
  String handleIsNotYoursOn(Object handle) {
    return 'このスマホでは@$handleはあなたのものではありません';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return 'このパソコンでは@$handleはあなたのものではありません';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return '登録先では別の鍵で登録されています。おそらく、このスマホで復元する前に使っていたアイデンティティです。@$handleを追加した人はあなたに届いていません。ここから解放も更新もできません。別の名前を選んでください。';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return '登録先では別の鍵で登録されています。おそらく、このパソコンで復元する前に使っていたアイデンティティです。@$handleを追加した人はあなたに届いていません。ここから解放も更新もできません。別の名前を選んでください。';
  }

  @override
  String get handleForgetItOnThis => 'このスマホで登録を忘れる';

  @override
  String get handleForgetItOnThisDesk => 'このパソコンで登録を忘れる';

  @override
  String get homeAddAContact => '連絡先を追加';

  @override
  String get commonSettings => '設定';

  @override
  String get homeYourKryfo => 'あなたのKryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday';
  }

  @override
  String get homeAnHour => '1時間';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString時間',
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
      other: '$countString分',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfoはオフラインです';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Torが$howLong接続できていません。接続できるまで、何も届かず、何も送れません。';
  }

  @override
  String get homeReconnecting => '再接続中';

  @override
  String get homeReconnect => '再接続';

  @override
  String get homeWhatIsWrong => '何が問題か';

  @override
  String get homeKryfoWillCheckIn => 'Kryfoは15分ごとに確認します';

  @override
  String get homeYourPhoneKeepsStopping => 'スマホがKryfoを何度も停止しています';

  @override
  String get homeItHasClosedKryfo => '今日スマホはKryfoを3回閉じたため、メッセージが遅れたり待たされたりしました。定期確認ならその影響を受けません。Kryfoは接続し続ける代わりに15分ごとに起動します。';

  @override
  String get homeSwitchToCheckIns => '定期確認に切り替える';

  @override
  String get homeNotNow => '後で';

  @override
  String get homeNotificationsAreOff => '通知がオフです';

  @override
  String get homeAndroidIsBlockingThem => 'Androidが通知をブロックしているため、Kryfoを閉じている間は何も知らされません。開けばメッセージは届きます。';

  @override
  String get homeCouldnTOpenIt => '開けませんでした。スマホの設定でKryfoを探してください';

  @override
  String get homeTurnThemOn => 'オンにする';

  @override
  String get homeLeaveThemOff => 'オフのままにする';

  @override
  String get homeKeepWaiting => '待ち続ける';

  @override
  String get homeFirstRunBridgeHint => 'まだ接続中ですか？一度VPN経由で接続するか、ブリッジを貼り付けてください。';

  @override
  String get homeOffline => 'オフライン';

  @override
  String get homeWaiting => '待機中';

  @override
  String get homeNothingWaitingToSend => '送信待ちはありません';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件が待機中 · 接続が戻ったら送信',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'チャットはここに表示されます';

  @override
  String get homeScanTheirCodeSend => '相手のコードを読み取るか、リンクを送るか、教えてもらった@ユーザー名を入力してください。';

  @override
  String get homeScanTheirCodeSendDesk => '相手にリンクを送るか、教えてもらった@ユーザー名を入力してください。';

  @override
  String get homeAddSomeone => '相手を追加';

  @override
  String get homeArchived => 'アーカイブ済み';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件のチャット',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'グループ';

  @override
  String get homeRoom => 'ルーム';

  @override
  String get homeNew => '新規';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · ルームの期限切れ';
  }

  @override
  String get homeMentionedYou => 'あなたをメンション';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メンバー$countString人',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'サポーター';

  @override
  String get homeUnmute => 'ミュート解除';

  @override
  String get homeMute => 'ミュート';

  @override
  String get homeArchive => 'アーカイブ';

  @override
  String get homeDeleteChat => 'チャットを削除';

  @override
  String get homeMessagesAndContactGone => 'メッセージと連絡先がこのスマホから消えます';

  @override
  String get homeMessagesAndContactGoneDesk => 'メッセージと連絡先がこのパソコンから消えます';

  @override
  String get homeDeleteThisChat => 'このチャットを削除しますか？';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return '$cとのメッセージはすべて消え、連絡先からも外れます。消えるのはこのスマホの中だけで、相手のコピーは相手の手元に残ります。相手がまたメッセージを送ると、リクエストに入ります。';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return '$cとのメッセージはすべて消え、連絡先からも外れます。消えるのはこのパソコンの中だけで、相手のコピーは相手の手元に残ります。相手がまたメッセージを送ると、リクエストに入ります。';
  }

  @override
  String get homeQueued => '送信待ち';

  @override
  String get homeBlocked => 'ブロック中';

  @override
  String get homeRoomInvite => 'ルームへの招待';

  @override
  String get homeNow => '今';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes分前';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours時間前';
  }

  @override
  String get homeYesterday => '昨日';

  @override
  String homeD(Object inDays) {
    return '$inDays日前';
  }

  @override
  String get homeNoteToSelf => '自分へのメモ';

  @override
  String get homeOnlyOnThisPhone => 'このスマホの中だけ';

  @override
  String get homeOnlyOnThisPhoneDesk => 'このパソコンの中だけ';

  @override
  String get homeSaved => '保存済み';

  @override
  String get homeKeptFromEveryChat => 'すべてのチャットから保存したもの';

  @override
  String get homeRequests => 'リクエスト';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString人があなたと連絡を取りたがっています',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$bには届きましたが、$cには届きませんでした';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$cには届きましたが、$bには届きませんでした';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$bと$cはお互いの名刺を受け取りました';
  }

  @override
  String get introduceCouldNotReachEither => '2人とも連絡が取れませんでした。後でもう一度お試しください';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerNameを紹介する相手…';
  }

  @override
  String get introduceBothOfThemGet => '2人ともお互いの名刺を受け取ります。あなたが付けた相手の名前はどちらにも見えません。';

  @override
  String get introduceNoOneElseTo => 'まだ紹介できる人がいません。先に別の連絡先を追加してください。';

  @override
  String get introduceANoteLikeMy => 'ひとこと（例:「いとこです」）（任意）';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '今週の紹介はあと$leftString回（全$maxString回）',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return '紹介の残りがありません。次は$refillPhraseに使えます';
  }

  @override
  String get introduceIntroduce => '紹介';

  @override
  String get keyVerificationSafetyNumber => '安全番号';

  @override
  String get keyVerificationNewNumber => '開いている間に相手のセキュリティコードが変わりました。これが新しい番号です。もう一度照合してください。';

  @override
  String get keyVerificationKeyMoved => '相手のセキュリティコードが変わりました。新しい番号を照合してください。';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return '$peerNameの鍵はまだありません。相手からメッセージが届くと、ここに番号が表示されます。';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return '$peerNameとの番号';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return '12組すべてを$peerNameと照合してください。直接会うか、信頼できる通話で。すべての組が一致すれば、間に誰もおらず、メッセージは2人だけのものです。';
  }

  @override
  String get keyVerificationOtherChannel => '文字で照合することもできます。メールや別のメッセンジャーなど、Kryfo以外の方法で送ってください。';

  @override
  String get keyVerificationVerified => '確認済み';

  @override
  String get keyVerificationMarkAsVerified => '確認済みにする';

  @override
  String get lockFileThatPasswordDoesNot => 'そのパスワードでは開けません。';

  @override
  String get lockFileThisFileIsDamaged => 'このファイルは壊れています。';

  @override
  String get lockFileThisFileWasLocked => 'このファイルはパスワードではなく鍵でロックされています。';

  @override
  String get lockFileThisIsNotA => 'これはロックされたファイルではありません。';

  @override
  String get lockFileNotEnoughFreeMemory => '今は空きメモリが足りません。';

  @override
  String get lockFileStopped => '停止しました。';

  @override
  String get lockFileItNeedsAPassword => 'パスワードが必要です。';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfoはこのファイルを読み書きできませんでした。';

  @override
  String get lockFileCheckCapitalsAndSpaces => '大文字・小文字とスペースを確認してください。誰にもリセットできません。';

  @override
  String get lockFileItMayHaveBeen => '途中で切れてしまった可能性があります。もう一度送ってもらってください。何も保存していません。';

  @override
  String get lockFileItOpensWithThe => 'このファイルは、受け取る本人の鍵ファイルを使って、パソコンのageツールで開きます。Kryfoが開けるのはパスワードの種類です。';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfoはageでロックされたファイルを開けます。通常、ファイル名は.ageで終わります。';

  @override
  String get lockFileCloseAFewApps => 'いくつかアプリを閉じてもう一度お試しください。パスワードの確認には一時的に数百MBが必要です。';

  @override
  String get lockFileNothingWasSaved => '何も保存していません。';

  @override
  String get lockFileTypeOneOrLet => '自分で入力するか、Kryfoに4つの単語を提案させてください。';

  @override
  String get lockFileTheAppThatHolds => 'ファイルのあるアプリが取り消した可能性があります。もう一度選んでください。';

  @override
  String get lockFileHidePassword => 'パスワードを隠す';

  @override
  String get lockFileShowPassword => 'パスワードを表示';

  @override
  String get lockFileChangeFile => 'ファイルを変更';

  @override
  String get lockFileChange => '変更';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'すべてこのスマホの中に残ります。';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'すべてこのパソコンの中に残ります。';

  @override
  String get lockFileCouldNotMakeOne => '作れませんでした。自分で入力してください。';

  @override
  String get lockFileWriteItDownBefore => 'ファイルをロックする前に書き留めてください';

  @override
  String get lockFileNoAppOnThis => 'このスマホにはファイルを受け取るアプリがありませんでした。';

  @override
  String get linkNoAppOpens => 'このスマホにはこのリンクを開けるアプリがありません。';

  @override
  String get linkNoAppOpensDesk => 'このパソコンにはこのリンクを開けるアプリがありません。';

  @override
  String get placeStubLocation => '位置情報';

  @override
  String get lockFileSaved => '保存済み';

  @override
  String get lockFileCouldNotSaveIt => 'そこには保存できませんでした。別のフォルダを試してください。';

  @override
  String get lockFileLocked => 'ロック済み';

  @override
  String get lockFileLockAFile => 'ファイルをロック';

  @override
  String get lockFileMixingThePassword => 'パスワードを処理中';

  @override
  String get lockFileLocking => 'ロック中';

  @override
  String get lockFileSaveToFiles => 'ファイルに保存';

  @override
  String get lockFileSaveToFilesDesk => 'ファイルを保存';

  @override
  String get lockFileLockFile => 'ファイルをロック';

  @override
  String get lockFileOnePassword => 'パスワードは1つ。';

  @override
  String get lockFileNothingElseOpensIt => 'ほかの方法では開けません。';

  @override
  String get lockFileFile => 'ファイル';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · ファイルから';
  }

  @override
  String get lockFileFromFiles2 => 'ファイルから選択';

  @override
  String get lockFilePassword => 'パスワード';

  @override
  String get lockFileSuggestFourWords => '4つの単語を提案';

  @override
  String get lockFileTypeItAgain => 'もう一度入力';

  @override
  String get lockFileTheTwoDoNot => '2つがまだ一致していません。';

  @override
  String get lockFileHideTheFileName => 'ファイル名を隠す';

  @override
  String lockFileItWillBeCalled(Object name) {
    return '名前は「$name」になります。どんな種類のファイルか相手に伝えてください。';
  }

  @override
  String get lockFileTheNameAloneCan => '名前だけで中身がわかってしまうことがあります。';

  @override
  String get lockFileAnyoneWithThePassword => 'パスワードを知っている人なら誰でも、Kryfoで、または無料ツールageがあるどのパソコンでも開けます。パスワードを忘れると、ファイルは二度と開けません。誰もリセットできません。';

  @override
  String get lockFileLocked2 => 'ロックしました。';

  @override
  String get lockFileOnlyThePasswordOpens => '開けるのはパスワードだけです。';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · メールやUSBメモリでも安全に送れます';
  }

  @override
  String get lockFileNoKryfoOnThe => '相手がKryfoを使っていない場合は、パソコンで：';

  @override
  String get lockFileItAsksForThe => 'パスワードを求められます。ageはage-encryption.orgで無料で入手できます';

  @override
  String lockTooManyTriesS(Object lockState) {
    return '試行回数が多すぎます · $lockState秒';
  }

  @override
  String get lockNotIt => '違います';

  @override
  String get lockYourPin => 'あなたのPIN';

  @override
  String get lockUseFingerprint => '指紋を使う';

  @override
  String get lockSetupUnlockWithFingerprint => '指紋でロック解除しますか？';

  @override
  String get lockSetupThePinStillWorks => 'PINはいつでも使えます。指紋のほうが速いだけです。';

  @override
  String get lockSetupUseFingerprint => '指紋を使う';

  @override
  String get lockSetupTurningOn => 'オンにしています…';

  @override
  String get lockSetupPinOnly => 'PINのみ';

  @override
  String get lockSetupOnceMore => 'もう一度';

  @override
  String get lockSetupSetAPin => 'PINを設定';

  @override
  String get lockSetupThoseWereDifferentFrom => '一致しませんでした。最初からやり直してください。';

  @override
  String get lockSetupTheSameFourDigits => '同じ数字をもう一度';

  @override
  String get lockSetupFourDigitsAnythingYou => '4桁以上で、覚えやすい数字に';

  @override
  String get modesFast => '高速';

  @override
  String get modesNotChanged => 'モードは変わりませんでした。もう一度お試しください。';

  @override
  String get modesSwitching => '切り替え中…';

  @override
  String get modesSpeed => '速度';

  @override
  String get modesPrivacy => 'とプライバシー';

  @override
  String get movedWipeThisPhone => 'このスマホからKryfoを消去しますか？';

  @override
  String get movedWipeThisPhoneDesk => 'このパソコンからKryfoを消去しますか？';

  @override
  String get movedEverythingKryfoHoldsHere => 'Kryfoがここに保存しているものはすべて消えます：メッセージ、連絡先、鍵。もう一方の端末にはすべて残ります。元に戻すことはできません。';

  @override
  String get movedWipeIt => '消去する';

  @override
  String get movedNotMovingAfterAll => 'やっぱり移行しませんか？';

  @override
  String get movedOnlyDoThisIf => 'バックアップをどこにも取り込んでいない場合にだけ行ってください。取り込んでいた場合、今は2台の端末が1つのIDを持っていることになり、両方でメッセージが届かなくなっていきます。';

  @override
  String get movedIMStayingHere => 'ここに残ります';

  @override
  String get movedStayingHere => 'ここに残る';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfoを閉じます。アイコンをタップすると$myIdとして再び開きます。';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfoを閉じます。もう一度起動すると$myIdとして開きます。';
  }

  @override
  String get movedReopenKryfo => 'Kryfoを再起動';

  @override
  String get movedThisKryfoHasMoved => 'このKryfoは移行済みです';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myIdは別の端末に移りました。このスマホでこれまでの内容は見られますが、新しいものは届かず、ここから送ったものは誰にも届きません。';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myIdは別の端末に移りました。このパソコンでこれまでの内容は見られますが、新しいものは届かず、ここから送ったものは誰にも届きません。';
  }

  @override
  String get movedKeepItToRead => '閲覧用に残す';

  @override
  String get movedWipeThisPhone2 => 'このスマホからKryfoを消去';

  @override
  String get movedWipeThisPhone2Desk => 'このパソコンからKryfoを消去';

  @override
  String get movedIMNotMoving => 'やっぱり移行しません';

  @override
  String get myKryfoAHandleIs3 => 'ユーザー名は3〜20文字の英字、数字、_ です';

  @override
  String get myKryfoInviteCopiedClearsIn => '招待をコピーしました · 60秒後に消えます';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Kryfoで追加してね';

  @override
  String get myKryfoAddSomeone => '相手を追加';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfoは連絡先をスキャンしません。それが大事なところです。';

  @override
  String get myKryfoIfThisLinkEnds => 'このリンクが意図しない場所に広まったら、設定でリセットしてください。その場合、リンクを持っている人は全員、新しいリンクが必要になります。';

  @override
  String get myKryfoWayQr => 'QRコードを見せる';

  @override
  String get myKryfoWayQrLine => '一緒にいるときにおすすめ';

  @override
  String get myKryfoWayCode => 'コードを読み上げる';

  @override
  String get myKryfoWayCodeLine => '8桁、10分間有効';

  @override
  String get myKryfoWayLink => 'リンクを送る';

  @override
  String get myKryfoWayLinkLine => 'どのアプリでも';

  @override
  String get myKryfoWayIntro => '紹介してもらう';

  @override
  String get myKryfoWayIntroLine => '共通の友だち';

  @override
  String get myKryfoWayName => '相手の@名前を入力';

  @override
  String get myKryfoWayNameLine => '相手が登録していれば使えます';

  @override
  String get myKryfoMakeACode => 'コードを作成';

  @override
  String get myKryfoAlreadyShareAFriend => 'Kryfoに共通の友だちがいますか？その人がチャットから2人を紹介でき、リクエストを省けます。';

  @override
  String get myKryfoHandleCopied => 'ユーザー名をコピーしました';

  @override
  String get myKryfoPointYourPhonesAt => 'スマホ同士を向け合ってください。サーバーは一切経由しません。';

  @override
  String get myKryfoPointYourPhonesAtDesk => '相手がスマホでこのコードをスキャンします。サーバーは一切経由しません。';

  @override
  String get myKryfoScanTheirsInstead => '相手のをスキャン';

  @override
  String get myKryfoTheyReadYouA => '相手がコードを読み上げる';

  @override
  String get myKryfoYourLinkAppearsOnce => '接続するとリンクが表示されます';

  @override
  String get myKryfoTheLinkCarriesYour => 'リンクには、あなたの3つの単語、アドレス、チャットを始めるための鍵が含まれます。設定でリセットするまで使えます。';

  @override
  String get myKryfoSendTheLink => 'リンクを送る';

  @override
  String get myKryfoAsACard => 'カードで';

  @override
  String get myKryfoAnImageWithThe => 'QR付きの画像';

  @override
  String get myKryfoAsAFile => 'ファイルで';

  @override
  String get myKryfoContactFile => '連絡先ファイル';

  @override
  String get myKryfoTheLookupAsksFor => '検索で送るのはその名前1つだけで、あなたのことは何も送りません。相手への最初のメッセージは、これまでどおりリクエストとして届きます。';

  @override
  String get myKryfoLooking => '検索中…';

  @override
  String get myKryfoFindThem => '探す';

  @override
  String get myKryfoYourAddressAppearsOnce => '接続するとアドレスが表示されます';

  @override
  String get myKryfoAPublicHandle => '公開ユーザー名';

  @override
  String get myKryfoPutItInA => 'プロフィールに載せてください。知っている人なら誰でもあなたを見つけられます。';

  @override
  String get myKryfoANamePeopleCan => 'ほかの人があなたを見つけるための名前。登録するまでオフです。';

  @override
  String get newGroupCouldNotCreate => '作成できません';

  @override
  String get newGroupNewGroup => '新しいグループ';

  @override
  String get newGroupCreating => '作成中…';

  @override
  String get newGroupCreate => '作成';

  @override
  String get newGroupGroupName => 'グループ名';

  @override
  String get newGroupMembers => 'メンバー';

  @override
  String get newGroupPickAtLeastOne => '1人以上選択';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString人を選択中',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'グループを作る前に、まず連絡先を1人以上追加してください。';

  @override
  String get newGroupNeedsContacts => 'グループは連絡先から作ります';

  @override
  String get newGroupAddSomeoneFirst => 'まず誰かを追加してください。ルームなら連絡先は不要で、リンクを持っている人なら誰でも参加できます。';

  @override
  String get notesDeleteThisNote => 'このメモを削除しますか？';

  @override
  String get notesHoldHint => 'メモを長押しするとコピーや削除ができます。';

  @override
  String get notesMenu => 'メモのメニュー';

  @override
  String get notesDeleteAll => 'メモをすべて削除';

  @override
  String get notesDeleteAllTitle => 'メモをすべて削除しますか？';

  @override
  String get notesDeleteAllLine => 'このスマホのメモはすべて完全に消えます。';

  @override
  String get notesDeleteAllLineDesk => 'このパソコンのメモはすべて完全に消えます。';

  @override
  String get notesDeleteAllYes => 'すべて削除';

  @override
  String get notesThisWeek => '今週';

  @override
  String get notesShowMore => 'もっと見る';

  @override
  String get notesShowLess => '閉じる';

  @override
  String get notesGoneFromThisPhone => 'このスマホから完全に消えます。';

  @override
  String get notesGoneFromThisPhoneDesk => 'このパソコンから完全に消えます。';

  @override
  String get notesNoteToSelf => '自分用メモ';

  @override
  String get notesOnlyOnThisPhone => 'このスマホだけに保存';

  @override
  String get notesOnlyOnThisPhoneDesk => 'このパソコンだけに保存';

  @override
  String get notesAQuietPlace => '静かな場所';

  @override
  String get notesJotAnythingDownIt => '何でも書き留めてください。このスマホに残り、外に出ることはありません。';

  @override
  String get notesJotAnythingDownItDesk => '何でも書き留めてください。このパソコンに残り、外に出ることはありません。';

  @override
  String get notesJotSomethingDown => '何か書き留める…';

  @override
  String get notesExportNotes => 'メモを書き出す';

  @override
  String get notesExport => '書き出す';

  @override
  String get notesExportWorking => '書き出し中…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件のメモ、古い順。',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => '写真とボイスメモは一緒にzipに入ります。';

  @override
  String get notesExportText => 'テキスト';

  @override
  String get notesExportTextLine => 'どこでも開ける.txtファイル';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => '見出し付きの.mdファイル、メモアプリ向け';

  @override
  String get notesExportLock => 'パスフレーズでロック';

  @override
  String get notesExportLockLine => 'ツールの「ロックされたファイルを開く」で開くか、パソコンのageで開けます';

  @override
  String get notesExportPlainTitle => 'パスフレーズなしで書き出しますか？';

  @override
  String get notesExportPlainLine => 'このファイルを手に入れた人は誰でも読めます。';

  @override
  String get notesExportPlainYes => 'なしで書き出す';

  @override
  String get notesExportKeepLock => 'パスフレーズを使う';

  @override
  String get notesExportNotSaved => 'メモは保存されませんでした。ファイルはまだここにあります。';

  @override
  String get notesExportGone => 'Kryfoがロックされたときにファイルは削除されました。もう一度書き出すと新しく作られます。';

  @override
  String get notesExportHoldsInstaller => 'このエクスポートにはアプリのインストーラーが含まれているため、共有できません。代わりにスマホに保存してください。';

  @override
  String get notesExportHoldsInstallerDesk => 'このエクスポートにはアプリのインストーラーが含まれているため、共有できません。代わりにこのパソコンに保存してください。';

  @override
  String get notesExportSaved => 'メモを保存しました';

  @override
  String notesExportSavedIn(String place) {
    return 'メモを$placeに保存しました';
  }

  @override
  String get notesExportSavedUnchecked => 'メモを保存しましたが、Kryfoはコピーを確認できませんでした';

  @override
  String get notesExportFailed => 'メモをエクスポートできませんでした。何も保存していません。';

  @override
  String get notesExportTooLarge => '大きすぎてエクスポートできません。写真とボイスメッセージの合計が4 GB以上あります。';

  @override
  String get notesExportSubject => 'Kryfoのメモ';

  @override
  String get onboardingPrivateByDefault => '最初からプライベート';

  @override
  String get onboardingPrivateMessaging => 'プライベートなメッセージを、\n*裏の条件なしで*。';

  @override
  String get onboardingYourNameIsThree => '*あなたの名前は3つの単語。*\n電話番号もメールもアドレス帳もいりません。';

  @override
  String get onboardingNobodyGetsInUnless => '*あなたが許可しない限り、誰も入れません。*\n公開の@ユーザー名がなければ、誰もあなたを探せません。\n知らない人はノックすることしかできません。';

  @override
  String get onboardingTheFirstConnectionTakes => '*最初の接続には1分ほどかかります。*\nKryfoはまず非公開の経路を作ります。その後はすぐです。';

  @override
  String get onboardingBegin => 'はじめる';

  @override
  String get onboardingHaveABackupRestore => 'バックアップがある場合は復元 →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfoはオープンソースです';

  @override
  String get onboardingYourKryfoId => 'あなたの名前';

  @override
  String get onboardingGeneratedFromAKey => 'このスマホだけが持つ鍵から作られます。\n*この単語を持つ人は他にいません。*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'このパソコンだけが持つ鍵から作られます。\n*この単語を持つ人は他にいません。*';

  @override
  String get onboardingTryAnother => '別の名前';

  @override
  String get onboardingUseThisName => 'この名前にする →';

  @override
  String get onboardingThreeWords => '3つの単語。*あなただけのもの。*';

  @override
  String get onboardingContinue => '続ける →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfoは何かを送る前に非公開の経路を作ります。オフラインの間、メッセージは待機し、戻ったときに届きます。';

  @override
  String get onboardingYourIdentityLivesOn => 'あなたのアイデンティティはこのスマホにあります。\n準備ができたら設定でバックアップしてください。';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'あなたのアイデンティティはこのパソコンにあります。\n準備ができたら設定でバックアップしてください。';

  @override
  String get onboardingSilentAndAtThe => '通知欄の一番下に、音なしで';

  @override
  String get onboardingItNeverBuzzesTurn => '振動することはありません。\nオフにすると、Kryfoを開くまでメッセージは待機します。';

  @override
  String get onboardingGotIt => 'OK →';

  @override
  String get onboardingEveryWayToAdd => '追加するすべての方法';

  @override
  String get onboardingShowYourCodeSend => '自分のコードを見せる、リンクを共有する、相手の@ユーザー名を入力する。';

  @override
  String get onboardingScanTheirs => '相手のを読み取る';

  @override
  String get onboardingPointTheCameraAt => '相手のコードにカメラを向けてください';

  @override
  String get onboardingNotNowAddPeople => '後で · 連絡先は後から追加';

  @override
  String get openLockedOpened => '開きました';

  @override
  String get openLockedOpenALockedFile => 'ロックされたファイルを開く';

  @override
  String get openLockedCheckingThePassword => 'パスワードを確認中';

  @override
  String get openLockedOpening => '開いています';

  @override
  String get openLockedFile => 'ファイル';

  @override
  String get openLockedOpenFile => 'ファイルを開く';

  @override
  String get openLockedTypeThePassword => 'パスワードを入力してください。';

  @override
  String get openLockedItOpensOnThis => 'このスマホで開きます。';

  @override
  String get openLockedItOpensOnThisDesk => 'このパソコンで開きます。';

  @override
  String get openLockedLockedFile => 'ロックされたファイル';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · ファイルから';
  }

  @override
  String get openLockedFromFiles2 => 'ファイルから';

  @override
  String get openLockedPassword => 'パスワード';

  @override
  String get openLockedThePasswordIsChecked => 'まずパスワードを確認します。その後でKryfoが開いたファイルの保存先を尋ね、ファイルは直接そこに保存されます。';

  @override
  String get openLockedOpened2 => '開きました。';

  @override
  String get openLockedSavedWhereYouChose => '選んだ場所に保存しました。';

  @override
  String get pairCodePairingCode => 'ペアリングコード';

  @override
  String get pairCodeShowACode => 'コードを表示';

  @override
  String get pairCodeEnterOne => 'コードを入力';

  @override
  String get pairCodeLooking => '探しています…';

  @override
  String get pairCodeNothingThereYetTrying => 'まだ何もありません · 再試行中';

  @override
  String get pairCodeNothingAtThatCode => 'そのコードには何もありません。消えたか、まだ相手が共有していない可能性があります。';

  @override
  String get pairCodeUnreached => 'リレーに接続できませんでした。少ししてからもう一度お試しください。';

  @override
  String get pairCodeFailed => 'うまくいきませんでした。もう一度お試しください。';

  @override
  String get pairCodeAddThem => '追加する';

  @override
  String get pairCodeKeyNumber => '鍵の番号';

  @override
  String get pairCodeNotAdded => '追加されていません。新しいコードを相手に頼んでください。';

  @override
  String get pairCodeEightDigits => '8桁の数字';

  @override
  String get pairCodeTypeTheEightDigits => '相手が読み上げた8桁の数字を入力してください。';

  @override
  String get pairCodeOldCode => 'そのコードは古いKryfoのものです。両方のスマホにKryfo 0.6以降が必要です。';

  @override
  String get pairCodeOldCodeDesk => 'そのコードは古いKryfoのものです。両方の端末にKryfo 0.6以降が必要です。';

  @override
  String get pairCodeBothNeed06 => '両方のスマホにKryfo 0.6以降が必要です。';

  @override
  String get pairCodeBothNeed06Desk => '両方の端末にKryfo 0.6以降が必要です。';

  @override
  String get pairCodeWaitingForThem => '相手を待っています…';

  @override
  String get pairCodeStillWaiting => 'まだ待っています。相手の画面に違うコードが入力されたと表示されたら、一緒に数字を確かめてください。';

  @override
  String get pairCodeUnanswered => '応答がありませんでした。相手とコードを確かめて、もう一度入力してください。';

  @override
  String get pairCodeTooManyTries => 'このコードは3回試されました。新しいコードを相手に頼んでください。';

  @override
  String get pairCodeRanOut => 'そのコードは期限切れです。新しいコードを相手に頼んでください。';

  @override
  String get pairCodeMatched => 'コードが一致しました。お互いを追加しますか？';

  @override
  String get pairCodeNotThem => '相手ではない';

  @override
  String get pairCodePanelReadEightDigitsOut => '8桁の数字を読み上げるだけで、お互いを追加できます。他に何も渡す必要はありません。';

  @override
  String get pairCodePanelOrMakeACode => 'または、読み上げるコードを作る';

  @override
  String get pairCodePanelTheyOpenKryfoEight => '相手はKryfoを開いて「追加」をタップし、「ペアリングコード」を選んでこの8桁を入力します。次の人には新しいコードを作ってください。';

  @override
  String get pairCodePanelWrongTyped => '違うコードが入力されました。もう一度ゆっくり読み上げてください。';

  @override
  String get pairCodePanelThreeWrong => '違うコードが3回入力されたので、このコードは止まりました。新しいコードを作ってください。';

  @override
  String get pairCodePanelNotAdded => '追加されていません。相手の準備ができたら新しいコードを作ってください。';

  @override
  String get panicSetupThoseWereDifferentFrom => '一致しませんでした。最初からやり直してください。';

  @override
  String get panicSetupOnceMore => 'もう一度';

  @override
  String get panicSetupTheSameFourDigits => '同じ数字をもう一度';

  @override
  String get photoKnowsEverythingInside => '中にあるすべて';

  @override
  String get photoKnowsVideo => '動画';

  @override
  String get photoKnowsPhoto => '写真';

  @override
  String get photoKnowsVideoCleaner => '動画クリーナー';

  @override
  String get photoKnowsPhotoCleaner => '写真クリーナー';

  @override
  String get photoKnowsRemoveAllOfIt => 'すべて削除';

  @override
  String get photoKnowsKeepItAsIt => 'そのままにする';

  @override
  String get photoKnowsReadingTheFile => 'ファイルを読み込み中';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize / $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'すべてこのスマホの中に残ります。';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'すべてこのパソコンの中に残ります。';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'ピンの付いた地図。$place';
  }

  @override
  String get photoKnowsDrawnOffline => 'オフラインで描画';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title。すべて表示';
  }

  @override
  String get pinsAppLock => 'アプリロック';

  @override
  String get pinsYourPin => 'あなたのPIN';

  @override
  String get commonOn => 'オン';

  @override
  String get commonOff => 'オフ';

  @override
  String get pinsOpensKryfoFourDigits => 'Kryfoを開くためのものです。Kryfoが前面に来るたびに求められます。';

  @override
  String get pinsChangePin => 'PINを変更';

  @override
  String get pinsSetAPin => 'PINを設定';

  @override
  String get pinsTurnOff => 'オフにする';

  @override
  String get pinsTurnOffTheApp => 'アプリロックをオフにしますか？';

  @override
  String get pinsThePinGoesAnd => 'PINが削除され、消去用PINと非表示のチャットもすべて一緒に削除されます。あなたのスマホを手にした人は誰でも、あなたとしてKryfoを開けます。';

  @override
  String get pinsThePinGoesAndDesk => 'PINが削除され、消去用PINと非表示のチャットもすべて一緒に削除されます。あなたのパソコンの前にいる人は誰でも、あなたとしてKryfoを開けます。';

  @override
  String get pinsUnlockWithFingerprint => '指紋でロック解除';

  @override
  String get pinsFingerOpensDecoy => 'ダミーPINを設定している間はオフです。指紋で開くのはダミーだけです。';

  @override
  String get pinsWipePin => '消去用PIN';

  @override
  String get pinsNeedsAPinFirst => '先にPINが必要です';

  @override
  String get pinsSet => '設定済み';

  @override
  String get pinsChangeWipePin => '消去用PINを変更';

  @override
  String get pinsRemove => '削除';

  @override
  String get pinsRemoveTheWipePin => '消去用PINを削除しますか？';

  @override
  String get pinsTheLockScreenKeeps => 'ロック画面のPINはそのままです。消去用PINは何もしなくなります。';

  @override
  String profileCopied(Object what) {
    return '$whatをコピーしました';
  }

  @override
  String get profileProfile => 'プロフィール';

  @override
  String get profileKryfoId => 'あなたの名前';

  @override
  String get profileOnionAddress => 'Onionアドレス';

  @override
  String get profileSupporterBadge => 'サポーターバッジ';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'あなたはサポーターです。ありがとうございます。',
        'patron': 'あなたはパトロンです。ありがとうございます。',
        'guardian': 'あなたはガーディアンです。ありがとうございます。',
        'other': 'あなたはサポーターです。ありがとうございます。',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'バッジを表示';

  @override
  String get profileOnMyOwnScreens => '自分の画面に';

  @override
  String get profileLetContactsSeeIt => '連絡先にも見せる';

  @override
  String get profileOffByDefault => '最初はオフ';

  @override
  String get profileShareConnect => '共有と追加';

  @override
  String get profileMyKryfoCode => '自分のKryfoコード';

  @override
  String get profileAddContact => '連絡先を追加';

  @override
  String get profileGiveAgain => 'もう一度支援';

  @override
  String get profileSupportKryfo => 'Kryfoを支援';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfoはみんなの支援で動いています';

  @override
  String get profileKeepKryfoIndependent => 'Kryfoを独立したままに';

  @override
  String get qrLink => 'リンク';

  @override
  String get qrYourLinkAsTyped => '入力したままのリンク · 追跡用の転送なし';

  @override
  String get qrText => 'テキスト';

  @override
  String get qrStaysInTheCode => 'コードの中だけ · サーバーには保存されません';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'このスマホで作成 · パスワードはどのサイトにも渡っていません';

  @override
  String get qrMadeOnThisPhoneDesk => 'このパソコンで作成 · パスワードはどのサイトにも渡っていません';

  @override
  String get qrNetworkName => 'ネットワーク名';

  @override
  String get qrPassword => 'パスワード';

  @override
  String get qrContact => '連絡先';

  @override
  String get qrOnlyWhatYouType => '入力した内容だけ · アドレス帳からは何も使いません';

  @override
  String get qrName => '名前';

  @override
  String get qrPhone => '電話';

  @override
  String get qrEmail => 'メール';

  @override
  String get qrOpensTheirMailApp => '相手のメールアプリを開きます · ここからは何も送信しません';

  @override
  String get qrTo => '宛先';

  @override
  String get qrSubject => '件名';

  @override
  String get qrANumberNothingElse => '番号だけ · 他には何もなし';

  @override
  String get qrNumber => '番号';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => '相手のメッセージアプリを開きます · ここからは何も送信しません';

  @override
  String get qrMessage => 'メッセージ';

  @override
  String get qrLocation => '位置情報';

  @override
  String get qrCoordinatesOnlyNoMap => '座標だけ · 地図サービスには問い合わせません';

  @override
  String get qrLatitude => '緯度';

  @override
  String get qrLongitude => '経度';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'アドレスと金額 · 間に決済サイトなし';

  @override
  String get qrAddress => 'アドレス';

  @override
  String get qrAmountInBtc => '金額（BTC）';

  @override
  String get qrInk => 'インク';

  @override
  String get qrAmber => 'アンバー';

  @override
  String get qrViolet => 'バイオレット';

  @override
  String get qrCouldNotDrawThe => '画像を作成できませんでした。';

  @override
  String get qrSavedToYourGallery => 'ギャラリーに保存しました';

  @override
  String get qrCouldNotSaveIt => '保存できませんでした。スマホの空き容量を確認してください。';

  @override
  String get qrCouldNotSaveItDesk => '保存できませんでした。パソコンの空き容量を確認してください。';

  @override
  String get qrNoAppOnThis => 'このスマホには画像を受け取るアプリがありませんでした。';

  @override
  String get qrTooMuchForOne => '1つのコードには多すぎます。短くしてください。';

  @override
  String get qrThisIsALot => '1つのコードには多めです。古いカメラでは読み取れないことがあります。';

  @override
  String get qrPrivateQrCode => 'プライベートQRコード';

  @override
  String get qrColour => '色';

  @override
  String get qrCopiedItLeavesThe => 'コピーしました。1分後にクリップボードから消えます';

  @override
  String get qrSecurity => 'セキュリティ';

  @override
  String get qrNone => 'なし';

  @override
  String get qrSaveImage => '画像を保存';

  @override
  String qrColour2(Object name) {
    return '$name色';
  }

  @override
  String get qrTypeBelowAndThe => '下に入力すると\nコードが自動で作られます';

  @override
  String get qrQrCode => 'QRコード';

  @override
  String get qrHidePassword => 'パスワードを隠す';

  @override
  String get qrShowPassword => 'パスワードを表示';

  @override
  String get qrCopyPassword => 'パスワードをコピー';

  @override
  String get requestsSentAnAttachment => '添付ファイルを送りました';

  @override
  String get requestsWantsToConnect => 'つながりたいそうです';

  @override
  String get requestsAccepted => '承認済み';

  @override
  String get requestsDeclinedNotKept => '拒否しました。この相手からの新しいメッセージは保存されません。';

  @override
  String requestsBlock(Object id) {
    return '$idをブロックしますか？';
  }

  @override
  String get requestsNothingMoreFromThem => 'この相手からは何も届かなくなります。リクエストとそのメッセージは削除されます。';

  @override
  String get requestsRequests => 'リクエスト';

  @override
  String get requestsNoRequests => 'リクエストはありません';

  @override
  String get requestsMessagesFromPeopleYou => '追加していない人からのメッセージは、まずここに表示されます。';

  @override
  String get commonAccept => '承認';

  @override
  String get requestsDecline => '拒否';

  @override
  String get restoreThatFileIsNot => 'そのファイルはKryfoのバックアップではありません';

  @override
  String get restoreThisFileIsDamaged => 'このファイルは壊れていて読み込めません';

  @override
  String get restoreTypeThePassphraseThe => 'ファイルを作成したときのパスフレーズを入力してください';

  @override
  String get restoreReplaceTheAccountOn => 'このスマホのアカウントを置き換えますか？';

  @override
  String get restoreReplaceTheAccountOnDesk => 'このパソコンのアカウントを置き換えますか？';

  @override
  String get restoreWhatIsHereNow => '今ここにあるもの（アイデンティティ、連絡先、メッセージ）は消え、ファイルの内容に置き換わります。元に戻せません。';

  @override
  String get restoreReplaceIt => '置き換える';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mineを解放できませんでした';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return '登録先から応答がありませんでした。このまま進むと、@$mineはこのスマホがこれから失うアイデンティティを指したままになります。それを追加した人のメッセージは誰にも届かず、その名前を取得し直すこともできません。オンラインになってからもう一度試すことをおすすめします。';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return '登録先から応答がありませんでした。このまま進むと、@$mineはこのパソコンがこれから失うアイデンティティを指したままになります。それを追加した人のメッセージは誰にも届かず、その名前を取得し直すこともできません。オンラインになってからもう一度試すことをおすすめします。';
  }

  @override
  String get restoreRestoreAnyway => 'それでも復元';

  @override
  String get restoreNotYet => 'まだ';

  @override
  String get restoreRestored => '復元しました';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfoを今から閉じます。アイコンをタップすると$haloIdとして開き直します。';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfoを今から閉じます。もう一度起動すると$haloIdとして開きます。';
  }

  @override
  String get restorePrivacyKept => 'プライバシーの設定も一緒に戻ります。PINは引き継がれないので、設定でもう一度設定してください。';

  @override
  String get restoreCheckProtections => '設定はバックアップに含まれません。Kryfoが開き直したら、設定の「あなたの保護」を確認してください。';

  @override
  String get restoreReopenKryfo => 'Kryfoを開き直す';

  @override
  String get restoreTheRestoreDidNot => '復元は完了しませんでした。何も変更していません';

  @override
  String get restoreKryfoClosesRestoreAgain => 'ここにあったものの一部は既に置き換わっています。Kryfoを今から閉じます。もう一度開いて、ファイルをもう一度復元してください。';

  @override
  String get restoreThisIdentity => 'このアイデンティティ';

  @override
  String get restoreMoveYourKryfoHere => 'Kryfoをここに移す';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'このバックアップは$nameのものです。復元すると、そのアイデンティティがこの端末に移ります。';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'このバックアップは$nameのもので、$date $timeに作成されました。復元すると、そのアイデンティティがこの端末に移ります。';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return '$mbの写真、ボイスメッセージ、ファイルが入っています。数分かかることがあります。アプリを開いたままにしてください。';
  }

  @override
  String get restoreWhatFollows => '引き継がれるもの';

  @override
  String get restoreYourNameYourCode => 'あなたの名前、コード、すべての連絡先。';

  @override
  String get restoreEveryConversationBackTo => 'すべての会話、最初から。';

  @override
  String get restoreYourPhotosVoiceNotes => '写真、ボイスメッセージ、ファイル。';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '写真、ボイスメッセージ、ファイル · $countString件。',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'あなたのonionアドレス。直接連絡してくる人は引き続きあなたに届きます。';

  @override
  String get restoreAnythingSentToYou => '古いスマホの電源が切れていた間にあなたに送られたもの。送信から14日間。';

  @override
  String get restoreAnythingSentToYouDesk => '古い端末の電源が切れていた間にあなたに送られたもの。送信から14日間。';

  @override
  String get restoreYourSupporterBadgeIf => 'サポーターバッジ（持っている場合）。';

  @override
  String get restoreWhatDoesnT => '引き継がれないもの';

  @override
  String get restoreTheOldPhoneStops => 'ここから何かを送った瞬間に、古いスマホは受信しなくなります。この端末から最初に送ったメッセージが、古いスマホで追える最後のものになり、それ以降に古いスマホに届いたものはそこでは読めず、ここで待っていることもありません。';

  @override
  String get restoreTheOldPhoneStopsDesk => 'ここから何かを送った瞬間に、古い端末は受信しなくなります。このパソコンから最初に送ったメッセージが、古い端末で追える最後のものになり、それ以降に古い端末に届いたものはそこでは読めず、ここで待っていることもありません。';

  @override
  String get restoreIfThePhoneThis => 'このファイルを作ったスマホをまだ使っている場合は、続ける前にそちらのKryfoを使うのをやめてください。1つのKryfoを2台のスマホで使うと、両方でメッセージが失われます。';

  @override
  String get restoreIfThePhoneThisDesk => 'このファイルを作った端末をまだ使っている場合は、続ける前にそちらのKryfoを使うのをやめてください。1つのKryfoを2台の端末で使うと、両方でメッセージが失われます。';

  @override
  String get restoreNotificationsNeedSettingUp => 'この端末では通知をもう一度設定する必要があります。';

  @override
  String get restoreDeletedComeBack => 'このバックアップの作成後に削除したチャットも一緒に戻り、その連絡先にはあなたがKryfoを設定し直したことが分かる場合があります。';

  @override
  String get restoreRoomsMayShow => '使い捨てルームでは、削除されたメッセージが数日間表示されることがあります。';

  @override
  String get restoreMoveItHere => 'ここに移す';

  @override
  String get restoreNotNow => '後で';

  @override
  String get restoreRestore => '復元';

  @override
  String get restoreFromABackupFile => 'バックアップファイルから';

  @override
  String get restoreABackupBringsBack => 'バックアップで戻るのは、アイデンティティと連絡先、そしてファイルを作成した時点でスマホにあったメッセージです。その後のやりとりは入っていません。';

  @override
  String get restoreABackupBringsBackDesk => 'バックアップで戻るのは、アイデンティティと連絡先、そしてファイルを作成した時点で端末にあったメッセージです。その後のやりとりは入っていません。';

  @override
  String get restoreTheFile => 'ファイル';

  @override
  String get restorePickTheBackupFile => 'バックアップファイルを選ぶ';

  @override
  String get restoreThePassphrase => 'パスフレーズ';

  @override
  String get restoreTheOneTheFile => 'ファイルを作成したときのもの';

  @override
  String get restoreWhatComesBack => '戻るもの';

  @override
  String get restoreChecking => '確認中…';

  @override
  String get restoreCheckTheFile => 'ファイルを確認';

  @override
  String get restoreReleasingYourHandle => 'ユーザー名を解放中…';

  @override
  String restoreMoving(Object progress) {
    return '移行中… $progress';
  }

  @override
  String get restoreRestoring => '復元中…';

  @override
  String get restoreNotThisOne => 'これではない';

  @override
  String get restoreStopRestore => '復元を中止';

  @override
  String get restoreDateUnknown => '日付不明';

  @override
  String get restoreAnIdentity => 'アイデンティティ';

  @override
  String get restoreMessagesSentOrReceived => 'その日付より後に送受信したメッセージは、このファイルに入っていません。';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'ルームを作成できませんでした';

  @override
  String get roomCreateBurnerRoom => '使い捨てルーム';

  @override
  String get roomCreateARoomThatEnds => '終わりのあるルームです。全員がこのルーム専用の鍵で参加し、終わるとどのスマホにも何も残りません。';

  @override
  String get roomCreateARoomThatEndsDesk => '終わりのあるルームです。全員がこのルーム専用の鍵で参加し、終わるとどの端末にも何も残りません。';

  @override
  String get roomCreateRoomName => 'ルーム名';

  @override
  String get roomCreateEndsAfter => '終了まで';

  @override
  String get roomCreateMemberCap => '人数の上限';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最初の$countString人より後は誰も入れません',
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
      other: 'オフ。リンクを持っている人なら誰でも、最大$countString人',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'このルームと中のすべては$expiryWords後に消えます';
  }

  @override
  String get roomCreateCreating => '作成中…';

  @override
  String get roomCreateCreateRoom => 'ルームを作成';

  @override
  String get roomLinkSendTheRoomTo => 'ルームを送る相手';

  @override
  String get roomLinkTheyWillKnowThis => '相手には、このルームがあなたから来たことが分かります。ルームの中では、相手も他の人と同じく1つの鍵です。';

  @override
  String get roomLinkNoContactsYet => 'まだ連絡先がありません';

  @override
  String roomLinkEndsIn(Object time) {
    return '$time後に終了';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'これを持っている人は誰でも、ルームが終わるまで参加できます。このルーム専用の鍵で入り、参加する前に送られたものは何も見えません。';

  @override
  String get roomLinkRoomLinkCopied => 'ルームのリンクをコピーしました';

  @override
  String get roomLinkSendToAContact => '連絡先に送る';

  @override
  String get roomLinkCopyRoomLink => 'ルームのリンクをコピー';

  @override
  String get savedVoiceNote => 'ボイスメッセージ';

  @override
  String get savedPhoto => '写真';

  @override
  String get savedSaved => '保存済み';

  @override
  String get savedNothingSavedYet => 'まだ保存したものはありません';

  @override
  String get savedChatGone => 'そのチャットはもうこのスマホにありません';

  @override
  String get savedChatGoneDesk => 'そのチャットはもうこのパソコンにありません';

  @override
  String get savedLongPressAnyMessage => 'メッセージを長押しして「保存」をタップすると、ここに残せます。';

  @override
  String get savedViewInChat => 'チャットで見る';

  @override
  String get savedPhoto2 => '写真';

  @override
  String get scanThatSNotA => 'KryfoのQRではありません · そのまま向けてください';

  @override
  String get scanScanAKryfoQr => 'KryfoのQRを読み取る';

  @override
  String get scanFlash => 'ライト';

  @override
  String get scanPointAtAKryfo => 'KryfoのQRに向けてください · スマホの外には何も出ません';

  @override
  String get scanFromGallery => 'ギャラリーから選ぶ';

  @override
  String get scanChoosePicture => '画像を選ぶ';

  @override
  String get scanQrFound => 'QRコードが見つかりました';

  @override
  String get scanPictureNoCode => 'この画像にはQRコードがありません。別の画像をお試しください';

  @override
  String get scanPictureNotKryfo => 'QRコードですが、Kryfoのものではありません';

  @override
  String get seenWhatWeCanSee => '私たちに見えるもの';

  @override
  String get seenEveryMessengerClaimsPrivacy => '経路ごとの一覧です。弱いところも含めています。理由は各行をタップしてください。';

  @override
  String get seenHonestAboutTheLast => '最後の数行は、アプリロック、消去用PIN、暗号化された保存がそのためにあるものです。そして、ロック解除されたスマホを誰かに握られたら、どんなツールでも守れません。脅威モデルの全文はリポジトリのTHREAT_MODEL.mdにあり、LINDDUNに沿って書かれています。コードは公開されているので、すべて自分で確かめられます。';

  @override
  String get seenHonestAboutTheLastDesk => '最後の数行は、アプリロック、消去用PIN、暗号化された保存がそのためにあるものです。そして、ロック解除されたパソコンの前に誰かが座ったら、どんなツールでも守れません。脅威モデルの全文はリポジトリのTHREAT_MODEL.mdにあり、LINDDUNに沿って書かれています。コードは公開されているので、すべて自分で確かめられます。';

  @override
  String get seenHidden => '隠れている';

  @override
  String get seenNever => '見えない';

  @override
  String get seenOnDevice => '端末内';

  @override
  String get seenYours => 'あなたのもの';

  @override
  String get seenUnaudited => '未監査';

  @override
  String get seenWhoYouTalkTo => '誰と話しているか';

  @override
  String get seenEachConversationGetsIts => '会話ごとに、双方の鍵から作られた専用のアドレスがあります。リレーに見えるのは互いに関係のないドロップで、2人の組み合わせではありません。高速では、あなたが使うドロップでのIPアドレスが私たちのサーバーに見えます。チャットの2人がどちらも高速を使うと、2つのIPアドレスが1つのドロップを共有していることも見えます。';

  @override
  String get seenWhatYouSay => '何を話しているか';

  @override
  String get seenEndToEndEncrypted => 'Signalのダブルラチェットでエンドツーエンドで暗号化し、さらにgift wrapの中に封をします。私たちには読めません。';

  @override
  String get seenYourIpAddress => 'あなたのIPアドレス';

  @override
  String get seenYourContactGraph => 'あなたのつながり';

  @override
  String get seenKryfoDoesNotScan => 'Kryfoはあなたの連絡先を読み取りません。漏れる電話番号もここにはありません。高速では、どのIPアドレスがドロップを共有しているかから、私たちのサーバーがその一部をつなぎ合わせることができます。サーバーはその記録を残しません。';

  @override
  String get seenIntroducer => '紹介者';

  @override
  String get seenWhenAContactIntroduces => '連絡先の誰かがあなたを他の人に紹介すると、その連絡先には2人がつながったことが分かります。他の誰にも分かりません。リレーに見えるのは暗号文だけで、どのサーバーにもつながりは見えません。';

  @override
  String get seenTheScamShield => '詐欺ガード';

  @override
  String get seenScamShieldRequestsOnly => 'アプリに入っているルールで、あなたのスマホの中で動きます。ネットワークもリストのダウンロードもありません。読むのは知らない人からのメッセージリクエストだけで、連絡先やグループから届くものは読みません。';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'アプリに入っているルールで、あなたのパソコンの中で動きます。ネットワークもリストのダウンロードもありません。読むのは知らない人からのメッセージリクエストだけで、連絡先やグループから届くものは読みません。';

  @override
  String get seenBurnerRooms => '使い捨てルーム';

  @override
  String get seenRoomKeys => 'ルームの鍵';

  @override
  String get seenYouJoinARoom => 'ルームにはそのルーム専用の鍵で参加するので、中の人には他の場所で使える情報が何も渡りません。後から参加した人には履歴がありません。期限が来ると、鍵、メッセージ、メディアは破棄されます。';

  @override
  String get seenLinkPreviews => 'リンクのプレビュー';

  @override
  String get seenOverTor => 'Tor経由';

  @override
  String get seenAPreviewIsFetched => 'プレビューは送信者がTor経由で取得し、暗号化されたメッセージの中に入れて届けます。受け取るスマホは何もリクエストしません。サイトに分かるのは、Torを使う誰かがページを求めたことだけです。画像は一切読み込まず、知らない人からのリンクはただの文字のままです。';

  @override
  String get seenAPreviewIsFetchedDesk => 'プレビューは送信者がTor経由で取得し、暗号化されたメッセージの中に入れて届けます。受け取る端末は何もリクエストしません。サイトに分かるのは、Torを使う誰かがページを求めたことだけです。画像は一切読み込まず、知らない人からのリンクはただの文字のままです。';

  @override
  String get seenASeizedUnlockedPhone => 'ロック解除されたまま奪われたスマホ';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'ロック解除されたまま奪われたパソコン';

  @override
  String get seenIfSomeoneHoldsYour => 'ロック解除されたスマホを誰かに握られたら、メッセージを読まれます。アプリロック、消去用PIN、暗号化された保存が役に立つのはその前で、その後ではありません。';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'ロック解除されたパソコンの前に誰かが座ったら、メッセージを読まれます。アプリロック、消去用PIN、暗号化された保存が役に立つのはその前で、その後ではありません。';

  @override
  String get seenTheCryptoItself => '暗号そのもの';

  @override
  String get seenTheRatchetAndStorage => 'ラチェットと保存の層は標準的なものです。それらをつなぐ層は私たちが作ったもので、独立した第三者による審査は受けていません。アルファ版のソフトウェアです。';

  @override
  String get seenFast => '高速';

  @override
  String get settingsWipeKryfo => 'Kryfoを消去しますか？';

  @override
  String get settingsIdentityMessagesContactsAnd => 'このスマホのアイデンティティ、メッセージ、連絡先、設定。バックアップがない限り、完全に失われます。';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'このパソコンのアイデンティティ、メッセージ、連絡先、設定。バックアップがない限り、完全に失われます。';

  @override
  String get commonContinue => '続ける';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return '確認のため「$word」と入力してください';
  }

  @override
  String get settingsTheLastStepNothing => '最後のステップです。何も残りません。';

  @override
  String get settingsWipeWord => '消去';

  @override
  String get settingsWipeKryfo2 => 'Kryfoを消去';

  @override
  String get settingsYourProtections => 'あなたの保護';

  @override
  String get settingsTorRouting => 'Torの経路';

  @override
  String get settingsOffFastMode => 'オフ · 高速モード';

  @override
  String get settingsAppLock => 'アプリロック';

  @override
  String get settingsCoverTraffic => '軽いカバートラフィック';

  @override
  String get settingsCoverTrafficLine => 'Kryfoの使用中に、自分の受信箱へ小さな空メッセージを送ります。';

  @override
  String get settingsBlockedByAndroid => 'Androidがブロック中';

  @override
  String get settingsSpeedPrivacy => '速度とプライバシー';

  @override
  String get settingsFast => '高速';

  @override
  String get settingsOnion3Hops => 'Onion · 3ホップ';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · プレビュー非表示';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · プレビュー表示';
  }

  @override
  String get settingsRunInBackground => 'バックグラウンドで実行';

  @override
  String get settingsSoMessagesArrive => 'メッセージが届くように';

  @override
  String get settingsTransport => '通信';

  @override
  String get settingsWhatTheNetworkIs => 'ネットワークの状態';

  @override
  String get settingsBlocked => 'ブロック中';

  @override
  String get settingsAcceptIntroductions => '紹介を受け入れる';

  @override
  String get settingsFriendsCanIntroduceYou => '友だちがあなたを自分の友だちに紹介できます';

  @override
  String get settingsScamShield => '詐欺ガード';

  @override
  String get settingsScamShieldHint => 'あなたのスマホの中だけで確認し、外には何も出ません';

  @override
  String get settingsScamShieldHintDesk => 'あなたのパソコンの中だけで確認し、外には何も出ません';

  @override
  String get typingNow => '入力中';

  @override
  String get recordingVoiceNow => 'ボイスメッセージを録音中';

  @override
  String get recordingVoiceShort => '録音中';

  @override
  String get settingsTypingIndicator => '入力中の表示';

  @override
  String get settingsTypingIndicatorHint => '相手が入力中やボイスメッセージを録音中のとき、お互いに分かります。リレーを通らず、Tor経由で相手に直接届きます。';

  @override
  String get settingsTypingOnionOnly => 'プライベートで使えます';

  @override
  String get settingsTypingBridgesOff => 'ブリッジの使用中はオフです。あなたの接続を見ている人が、入力の信号を照らし合わせられるためです。ブリッジをオフにすると自動で戻ります。';

  @override
  String get contactTypingPhoneOnly => '入力中の表示はスマホにだけ出ます。';

  @override
  String get settingsLightTheme => 'ライトテーマ';

  @override
  String get settingsSameProtectionBrighter => '同じ保護で、明るく';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsAccentColour => 'アクセントカラー';

  @override
  String get settingsColoursAndWallpaper => '色と壁紙';

  @override
  String get settingsAppLock2 => 'アプリロック';

  @override
  String get settingsYourPinAndA => 'PINと高度な保護';

  @override
  String get settingsPinWipePin => 'PIN · 消去用PIN';

  @override
  String get settingsBackUpIdentity => 'アイデンティティをバックアップ';

  @override
  String get settingsEncryptedFile => '暗号化ファイル';

  @override
  String get settingsRestoreFromBackup => 'バックアップから復元';

  @override
  String get settingsReplaceCurrent => '今のものを置き換え';

  @override
  String get settingsWhyKryfo => 'Kryfoを選ぶ理由';

  @override
  String get settingsHowItProtectsYou => 'あなたを守る仕組み';

  @override
  String get settingsResetMyInviteLink => '招待リンクをリセット';

  @override
  String get settingsOldLinksAndCodes => '古いリンクとコードは誰も使えなくなります';

  @override
  String get settingsResetInviteLink => '招待リンクをリセットしますか？';

  @override
  String get settingsAnyoneWithAnOld => '古いコードやリンクを持っている人は、どの経路でもあなたに連絡できなくなります。持っていてもまだ使っていない人には、新しいものを渡す必要があります。連絡先、チャット、履歴はそのままです。';

  @override
  String get settingsReset => 'リセット';

  @override
  String get settingsInviteResetShareThe => '招待をリセットしました · 新しいコードを共有してください';

  @override
  String get settingsWhatWeCanSee => '私たちに見えるもの';

  @override
  String get settingsTheHonestList => '正直な一覧';

  @override
  String get settingsVersion => 'バージョン';

  @override
  String get settingsReportAnIssue => '問題を報告';

  @override
  String get settingsReportInKryfo => 'Kryfoで書く';

  @override
  String get settingsReportInKryfoSub => 'Mariosとのチャットです。匿名でも書けます。';

  @override
  String get settingsReportByEmail => 'メールを送る';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me、メールアプリから';

  @override
  String get settingsBugOrSecurityFlaw => 'バグやセキュリティの欠陥';

  @override
  String get settingsOpenSource => 'オープンソース';

  @override
  String get settingsLinkCopied => 'リンクをコピーしました';

  @override
  String get settingsTheOfflineMapIn => 'ツールのオフライン地図はNatural Earth（パブリックドメイン）をもとに描いています。地名はGeoNames（geonames.org）のもので、CC BY 4.0で提供されています。';

  @override
  String get settingsNotIndependentlyAuditedPre => '独立した監査は受けていません。アルファ版: テスト向きで、危険の大きい用途にはまだ向きません。';

  @override
  String get settingsFollowTitle => 'GnosiWorks（開発者）をフォロー';

  @override
  String get settingsFollowBrowserNote => 'Kryfoの外、ブラウザで開きます。';

  @override
  String get settingsFollowOpen => '開く';

  @override
  String settingsFollowOn(Object name) {
    return '$nameでフォロー（Kryfoの外）';
  }

  @override
  String get settingsDangerZone => '危険な操作';

  @override
  String get settingsWipeKryfoFromThis => 'このスマホからKryfoを消去';

  @override
  String get settingsWipeKryfoFromThisDesk => 'このパソコンからKryfoを消去';

  @override
  String get toolsMoreTools => 'その他のツール';

  @override
  String get toolsMakeAPrivateQr => 'プライベートなQRコードを作る';

  @override
  String get toolsLinksWiFiContacts => 'リンク、Wi-Fi、連絡先など。オフラインで作成';

  @override
  String get toolsLockAFile => 'ファイルをロック';

  @override
  String get toolsWithAPasswordOpens => 'パスワードでロック。ageがあればどこでも開けます';

  @override
  String get toolsOpenALockedFile => 'ロックされたファイルを開く';

  @override
  String get toolsAnyAgeFileSomeone => '送られてきた.ageファイルならどれでも';

  @override
  String get toolsWorksOfflineNoContacts => 'オフラインで使えます · 連絡先は不要';

  @override
  String get toolsUsefulFrom => '最初の1分から';

  @override
  String get toolsTheFirstMinute => '役に立ちます。';

  @override
  String get toolsEverythingHereHappensOn => 'ここでのことはすべてこのスマホの中で行われます。何もアップロードされず、相手がKryfoを使っている必要もありません。';

  @override
  String get toolsEverythingHereHappensOnDesk => 'ここでのことはすべてこのパソコンの中で行われます。何もアップロードされず、相手がKryfoを使っている必要もありません。';

  @override
  String get toolsPhotoCleaner => '写真クリーナー';

  @override
  String get toolsRemovesHiddenInfo => '場所、時刻、機種などの隠れた情報（メタデータ）を削除';

  @override
  String get toolsPickAPhotoAnd => '写真や動画を選ぶと、何が漏れるかが分かり、タップ1回ですべて削除できます。ギャラリーからKryfoに共有することもできます。';

  @override
  String get toolsPickAPhotoAndDesk => '写真や動画を選ぶと、何が漏れるかが分かり、クリック1回ですべて削除できます。ここにドロップしたり、貼り付けたりもできます。';

  @override
  String get toolsPickAPhoto => '写真を選ぶ';

  @override
  String get toolsVideo => '動画';

  @override
  String get transportTransport => '通信';

  @override
  String get transportNothingHereLeavesThe => 'ここにあるものはスマホの外に出ません。エンジンが次に何をするか決めるのと同じ状態です。';

  @override
  String get transportNothingHereLeavesTheDesk => 'ここにあるものはパソコンの外に出ません。エンジンが次に何をするか決めるのと同じ状態です。';

  @override
  String get transportStayingAlive => '動作を維持';

  @override
  String get transportCanSend => '送信可能';

  @override
  String get commonYes => 'はい';

  @override
  String get transportNotYet => 'まだ';

  @override
  String get transportOnline => 'オンライン';

  @override
  String get transportOffline => 'オフライン';

  @override
  String get transportQueuedToSend => '送信待ち';

  @override
  String get transportOnionPublished => 'Onion公開済み';

  @override
  String transportYes(Object uploads) {
    return 'はい（$uploads）';
  }

  @override
  String transportTryingS(Object pubFor) {
    return '$pubFor秒間試行中';
  }

  @override
  String transportBenchedS(Object r) {
    return '$r秒休止中';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString回失敗',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'リレーの購読';

  @override
  String get transportLastSent => '最後の送信';

  @override
  String get transportNever => 'なし';

  @override
  String transportSAgo(Object sx) {
    return '$sx秒前';
  }

  @override
  String get transportLastReceived => '最後の受信';

  @override
  String transportSAgo2(Object rx) {
    return '$rx秒前';
  }

  @override
  String get transportWithNoContactsThe => '連絡先がないと、アプリはどのリレーアドレスも購読しないので、メッセージは届きません。誰かのコードを読み取れば解決します。';

  @override
  String get transportWithNoContactsTheDesk => '連絡先がないと、アプリはどのリレーアドレスも購読しないので、メッセージは届きません。誰かを追加すれば解決します。';

  @override
  String get transportSendAnythingWaitingNow => '待機中のものを今すぐ送信';

  @override
  String get transportSending => '送信中…';

  @override
  String get transportNothingLeftWaiting => '待機中のものはありません';

  @override
  String transportStillWaiting(Object count) {
    return 'まだ待機中: $count';
  }

  @override
  String get transportOff => 'オフ';

  @override
  String get transportStarting => '起動中';

  @override
  String get transportBootstrapped => '起動完了';

  @override
  String get transportPublishingAddress => 'アドレスを公開中';

  @override
  String get transportReachable => '到達可能';

  @override
  String get transportOurRelayOnion => '私たちのリレー（onion）';

  @override
  String get transportNever2 => 'なし';

  @override
  String get transportJustNow => 'たった今';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes分前';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours時間前';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays日前';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes分';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours時間$d分';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays日';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'はい · たった今確認';

  @override
  String transportNoLast(Object ago) {
    return 'いいえ · 最後は$ago';
  }

  @override
  String get transportLastMessageIn => '最後の受信メッセージ';

  @override
  String get transportBatteryExemption => '電池の最適化の除外';

  @override
  String get transportUnknown => '不明';

  @override
  String get transportExempt => '除外済み';

  @override
  String get transportNotExemptTapTo => '除外されていません · タップして修正';

  @override
  String get transportProcessUp => 'プロセスの稼働時間';

  @override
  String get transportLastStop => '最後の停止';

  @override
  String get transportStopKilled => 'システムが強制終了';

  @override
  String get transportStopLowMemory => 'メモリ不足';

  @override
  String get transportStopCrashed => 'クラッシュ';

  @override
  String get transportStopNotResponding => '応答なし';

  @override
  String get transportStopByYou => 'あなたが停止';

  @override
  String get transportStopByPhone => 'スマホが停止';

  @override
  String get transportStopBySecurityApp => 'セキュリティアプリが停止';

  @override
  String get transportStopUpdated => '更新';

  @override
  String get transportStopBySystem => 'システムが停止';

  @override
  String get transportStopTooMuch => '使用量が多すぎた';

  @override
  String get transportStopPermission => '許可が変更された';

  @override
  String get transportStopClosedItself => '自ら終了';

  @override
  String get transportStopOther => '停止';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · エンジン $mb2';
  }

  @override
  String get transportLastRelayArrival => '最後のリレー受信';

  @override
  String get transportLastCheckIn => '最後の定期確認';

  @override
  String get transportNoneYet => 'まだなし';

  @override
  String get transportLastTorReconnect => '最後のTor再接続';

  @override
  String get transportCatchUpByRelay => 'リレーからの取得';

  @override
  String get transportControlPort => '制御ポート';

  @override
  String get transportReconnects => '再接続';

  @override
  String get transportWhyNetwork => 'ネットワークの変化';

  @override
  String get transportWhyHand => '手動';

  @override
  String get transportWhyRelays => 'リレーの応答なし';

  @override
  String get transportWhyStall => '起動が停滞';

  @override
  String get transportWhyTorOff => 'Torがオフだった';

  @override
  String get transportWhyDialer => '3分間リレーなし';

  @override
  String get transportWhyOnion => 'Onionに戻った';

  @override
  String get transportWhyBridges => 'ブリッジの変更';

  @override
  String get transportWhyAuto => '自動';

  @override
  String get transportWhyOffline => 'ネットワークなし';

  @override
  String get transportWhyCircuits => '新しい回線';

  @override
  String get transportWhyOther => 'その他';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '接続$dialsString回',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: 'タイムアウト$timeoutsString回',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'ジョブの実行';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · 最後は$ago';
  }

  @override
  String get transportQuietStretches => '静かだった時間';

  @override
  String get transportNone => 'なし';

  @override
  String get transportClearThisRecord => 'この記録をクリア';

  @override
  String get transportNothingYetThisProcess => 'このプロセスではまだなし';

  @override
  String transportM2(Object mins) {
    return '$mins分';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins時間$mins2分';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t〜$t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '推薦者$countString人',
      one: '推薦者',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => '雰囲気';

  @override
  String get wallpaperJustForYouThey => 'あなただけに表示されます。相手には相手の壁紙が見えます。';

  @override
  String get wallpaperYourPhoto => '自分の写真';

  @override
  String get wallpaperDefault => 'デフォルト';

  @override
  String get wallpaperDim => '壁紙を暗くする';

  @override
  String get wallpaperNotSet => '壁紙を設定できませんでした。もう一度お試しください。';

  @override
  String get wallpaperFromYourPhotos => '写真から選ぶ';

  @override
  String get wallpaperKeepIt => 'これにする';

  @override
  String get whyKryfoWhyKryfo => 'Kryfoを選ぶ理由';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · クリーフォ · ギリシャ語で「隠れた」。\n誰にも見られないように作った、静かに話せる場所です。';

  @override
  String get whyKryfoRoutedThroughTor => 'Torを経由';

  @override
  String get whyKryfoByDefaultEveryMessage => '最初の設定では、すべてのメッセージがリレーの連なりであるTorを通ります。私たちにも、あなたのネットワークにも、誰にも、あなたが誰と話しているか、どこにいるかは見えません。';

  @override
  String get whyKryfoEndToEndEncrypted => 'エンドツーエンドで暗号化';

  @override
  String get whyKryfoMessagesAreSealedWith => 'メッセージは、あなたと話し相手だけが持つ鍵で封をされます。私たちには読めません。';

  @override
  String get whyKryfoNoServersHoldingYour => 'あなたの生活を預かるサーバーはありません';

  @override
  String get whyKryfoNoAccountNoPhone => 'アカウントも電話番号も、チャットを保存する中央のサーバーもありません。チャットはこのスマホの中に、暗号化して保存されます。';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'アカウントも電話番号も、チャットを保存する中央のサーバーもありません。チャットはこのパソコンの中に、暗号化して保存されます。';

  @override
  String get whyKryfoNothingLeaks => '何も漏れません';

  @override
  String get whyKryfoNoReceiptsTyping => '既読表示はなく、連絡先の一覧もアップロードしません。入力中の表示は話し相手にだけ、サーバーを通らずTorで直接届きます。多くのアプリはメタデータを漏らします。Kryfoは漏らさないように作られています。';

  @override
  String get whyKryfoVerifyItIsReally => '本当に本人か確かめる';

  @override
  String get whyKryfoCompareASafetyNumber => '直接会うか信頼できる方法で安全番号を照合すれば、誰も連絡先になりすましていないと分かります。';

  @override
  String get whyKryfoTheHonestPart => '正直に言うと';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfoはアルファ版で、監査を受けていません。暗号は本物ですが、外部の専門家による確認はまだなので、身の安全がかかる場面ではまだ頼らないでください。';

  @override
  String get cleanerLocation => '位置情報';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'Androidが既に消去済み';

  @override
  String get cleanerPhoneModel => '機種';

  @override
  String get cleanerTimeTaken => '撮影日時';

  @override
  String get cleanerSerialNumber => 'シリアル番号';

  @override
  String get cleanerOwnerName => '所有者名';

  @override
  String get cleanerHiddenThumbnail => '隠れたサムネイル';

  @override
  String get cleanerContentCredentials => 'コンテンツ認証情報';

  @override
  String get cleanerHdrLayer => 'HDRレイヤー';

  @override
  String get cleanerDataAfterThePicture => '画像の後ろのデータ';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'その他$countString項目',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'ランダムな4つの単語は、1つの凝った単語より強力です。';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '短すぎます。$countString文字以上にしてください。',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => '弱い。ファイルを手に入れた人は、いくらでも速く推測できます。';

  @override
  String get lockWordsFairLongerIsStronger => '普通。長いほど強くなります。';

  @override
  String get lockWordsStrongFourRandomWords => '強い。ランダムな4つの単語は、1つの凝った単語より強力です。';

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
      other: '$countString m',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'どの町からも遠い場所';

  @override
  String photoStoryNear(Object where) {
    return '$whereの近く';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return '$whereから約$near km';
  }

  @override
  String photoStoryS(Object s) {
    return '$s秒';
  }

  @override
  String photoStory1S(Object s) {
    return '1/$s秒';
  }

  @override
  String get photoStoryNotAKindKryfo => 'Kryfoが読める種類ではありません。';

  @override
  String get photoStorySoItWillNot => 'なので推測はしません。';

  @override
  String get photoStoryThisFileIsDamaged => 'このファイルは壊れているか途中で切れています。';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfoは最後まで読み込めませんでした。';

  @override
  String get photoStoryWhereItWasRecorded => '録画した場所';

  @override
  String get photoStoryWhereItWasTaken => '撮影した場所';

  @override
  String photoStoryLocation(Object coordsLine) {
    return '位置情報: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return '海抜: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => '位置情報はAndroidが隠しています';

  @override
  String get photoStoryAndroidBlanksItWhen => 'この方法で写真を選ぶと、Androidが位置情報を消します。ギャラリーからKryfoに共有すると残っていることがよくあります。ギャラリーにある写真にはまだ残っている可能性があります。';

  @override
  String get photoStoryLocationBlankedByAndroid => '位置情報: Kryfoが見る前にAndroidが消去';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => '撮影した機器';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'スマホまたはカメラ: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => '録画した日時';

  @override
  String get photoStoryToTheSecondWith => '秒単位まで、タイムゾーン付き';

  @override
  String get photoStoryToTheSecond => '秒単位まで';

  @override
  String photoStoryTime(Object dateFormat) {
    return '日時: $dateFormat';
  }

  @override
  String get photoStoryLens => 'レンズ';

  @override
  String photoStoryLens2(Object lens) {
    return 'レンズ: $lens';
  }

  @override
  String get photoStorySoftware => 'ソフトウェア';

  @override
  String photoStorySoftware2(Object software) {
    return 'ソフトウェア: $software';
  }

  @override
  String get photoStorySerialNumber => 'シリアル番号';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'シリアル番号: $serial';
  }

  @override
  String get photoStoryOwnerName => '所有者名';

  @override
  String photoStoryOwner(Object r) {
    return '所有者: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => '隠れたサムネイル';

  @override
  String get photoStoryASmallCopyOf => 'ファイルの中にある画像の小さなコピーです。切り抜いた部分が見えてしまうことがあります';

  @override
  String get photoStoryMakerNotes => 'メーカーノート';

  @override
  String get photoStoryMakerNotesABlock => 'メーカーノート: メーカーだけが読めるデータ';

  @override
  String get photoStoryEditingHistory => '編集履歴';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: 編集履歴とタグ';

  @override
  String get photoStoryCaptions => 'キャプション';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: キャプションとクレジット';

  @override
  String get photoStoryComment => 'コメント';

  @override
  String get photoStoryAWrittenComment => '書き込まれたコメント';

  @override
  String get photoStoryContentCredentials => 'コンテンツ認証情報';

  @override
  String get photoStorySecondPicture => '2枚目の画像';

  @override
  String get photoStoryASecondPictureInside => 'ファイルの中にある2枚目の画像';

  @override
  String get photoStoryMotionVideo => 'モーション動画';

  @override
  String get photoStoryAShortVideoInside => 'ファイルの中にある短い動画';

  @override
  String get photoStorySaveTime => '保存日時';

  @override
  String get photoStoryTheTimeItWas => '最後に保存された日時';

  @override
  String get photoStoryTimeStamps => 'タイムスタンプ';

  @override
  String get photoStoryCreationTimeStamps => '作成日時のタイムスタンプ';

  @override
  String get photoStoryDataAfterThePicture => '画像の後ろのデータ';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '画像の終わりの後ろのデータ: $countStringバイト',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'テキスト項目: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return '動画のタグ: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'その他: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'カメラの設定$countString件（フラッシュ、ピント、露出）',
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
      other: '他に$countString項目',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'カメラの設定';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return '精度は約$metres。';
  }

  @override
  String get photoStoryEnoughToFindThe => '玄関まで分かります。';

  @override
  String get photoStoryEnoughToFindTheStreet => '通りまで分かります。';

  @override
  String get photoStoryEnoughToFindTheArea => '地域まで分かります。';

  @override
  String get photoStoryItKnowsWhereYou => 'あなたがいた場所を知っています。';

  @override
  String get photoStoryDownToTheBuilding => '建物まで分かります。';

  @override
  String get photoStoryAndroidHidTheLocation => 'Androidが位置情報を隠しました。';

  @override
  String get photoStoryTheOriginalMayStill => '元の写真にはまだ残っている可能性があります。';

  @override
  String get photoStoryNoLocationInThis => 'この写真には位置情報がありません。';

  @override
  String get photoStoryItStillSaysPlenty => 'それでも多くのことが分かります。';

  @override
  String get photoStoryThisOneKnowsNothing => 'この写真からは何も分かりません。';

  @override
  String get photoStoryNothingToRemove => '削除するものはありません。';

  @override
  String get qrPayloadOpensALink => 'リンクを開く';

  @override
  String qrPayloadOpens(Object host) {
    return '$hostを開く';
  }

  @override
  String get qrPayloadShowsANote => 'メモを表示';

  @override
  String get qrPayloadScanToJoin => '読み取って接続';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return '読み取って接続 · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'ネットワーク名は32文字までです。';

  @override
  String get qrPayloadAWiFiPassword => 'Wi-Fiのパスワードは8文字以上です。';

  @override
  String get qrPayloadSavesAContact => '連絡先を保存';

  @override
  String get qrPayloadWritesAnEmail => 'メールを作成';

  @override
  String get qrPayloadThatDoesNotLook => 'メールアドレスではないようです。';

  @override
  String get qrPayloadCallsANumber => '電話をかける';

  @override
  String get qrPayloadWritesAText => 'SMSを作成';

  @override
  String get qrPayloadOpensAMap => '地図を開く';

  @override
  String get qrPayloadLatitudeRunsFrom90 => '緯度は-90から90、経度は-180から180までです。';

  @override
  String get qrPayloadPayThisAddress => 'このアドレスに支払う';

  @override
  String get qrPayloadABitcoinAddressIs => 'Bitcoinのアドレスは英字と数字だけです。';

  @override
  String get qrPayloadTheAmountIsIn => '金額はBTCで、小数点以下8桁までです。';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$namesと$names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '他$restString人',
    );
    return '$names、$names2、あなたの知り合い$_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return '$vouchNamesが推薦';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return '$vouchNamesの紹介';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return '$aのアドレスを$bに共有します';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfoを起動できませんでした';

  @override
  String get bootFailedThisIsAFault => 'これはこの端末の不具合で、ネットワークの問題ではありません。Torは関係ありません。';

  @override
  String get bootFailedKeysDidNotAnswer => 'スマホの鍵の保存領域が応答しなくなりました。Kryfoを閉じて開き直すと、たいていは直ります。';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'このパソコンの鍵の保存領域が応答しなくなりました。Kryfoを閉じて開き直すと、たいていは直ります。';

  @override
  String get bootFailedCloseAndReopen => 'Kryfoを閉じて開き直す';

  @override
  String get bootFailedStillStuck => 'もう一度試してもだめなら';

  @override
  String get bootFailedRestoreBackup => 'バックアップを復元';

  @override
  String get bootFailedStartFresh => '最初からやり直す';

  @override
  String get bootFailedStartFreshTitle => '最初からやり直しますか？';

  @override
  String get bootFailedStartFreshLine => 'Kryfoがこのスマホに保存しているものがすべて削除されます。チャット、連絡先、メディア、非表示のチャット、あなたの3つの単語も含みます。別の場所に保存したバックアップファイルには影響しません。';

  @override
  String get bootFailedStartFreshLineDesk => 'Kryfoがこのパソコンに保存しているものがすべて削除されます。チャット、連絡先、メディア、非表示のチャット、あなたの3つの単語も含みます。別の場所に保存したバックアップファイルには影響しません。';

  @override
  String get bootFailedStartFreshNext => '続ける';

  @override
  String get bootFailedStartFreshSure => 'このスマホのものをすべて削除しますか？';

  @override
  String get bootFailedStartFreshSureDesk => 'このパソコンのものをすべて削除しますか？';

  @override
  String get bootFailedStartFreshSureLine => '元に戻せません。Kryfoは閉じて、新しくインストールした状態で開きます。';

  @override
  String get bootFailedStartFreshYes => '削除してやり直す';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'そのリンクはKryfoでは読めません';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$whoを追加しますか？';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return '$whoと話すための招待です。リンクの出どころが分かる場合にだけ追加してください。';
  }

  @override
  String get kryfoLinkTextAddThem => '追加する';

  @override
  String get kryfoLinkTextNotNow => '後で';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return '$whoは既に追加済みです';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'チャットに$whoという名前の人がいますが、このリンクは別の人からのものです。出どころが分かる場合にだけ追加してください。';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomNameに参加';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfoのリンク';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$whoを追加';
  }

  @override
  String get kryfoLinkTextBurnerRoom => '使い捨てルーム';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'このルームは終了しました';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return '$time後に終了';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: '$time後に終了 · 最大$capString人',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => '参加';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'このルーム専用の鍵で参加します。中の人にあなたの3つの単語は見えません。';

  @override
  String get linkStubFetchedOverTorBy => 'Tor経由で取得 · あなたの端末から';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Tor経由で取得 · 相手の端末から';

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
  String get mediaBubblesFile => 'ファイル';

  @override
  String get mediaBubblesAudioUnavailable => '音声を再生できません';

  @override
  String get mediaBubblesHidden => '非表示';

  @override
  String get mediaBubblesPlaying => '再生中';

  @override
  String get mediaBubblesSendPhoto => '写真を送信';

  @override
  String get mediaBubblesAddACaption => 'キャプションを追加…';

  @override
  String get motionStandby => '待機中';

  @override
  String get motionConnecting => '接続中';

  @override
  String get motionBuilding => '構築中';

  @override
  String get motionPublishing => '公開中';

  @override
  String get motionReady => '準備完了';

  @override
  String get motionPreparingToConnect => '接続を準備中';

  @override
  String get motionFindingAPrivatePath => '非公開の経路を探しています';

  @override
  String get motionCarvingThePath => '経路を作っています';

  @override
  String get motionAnnouncingYourArrival => '到着を知らせています';

  @override
  String get motionYouReAnonymous => 'あなたは匿名です';

  @override
  String get motionReadyToChat => 'チャットできます';

  @override
  String get motionTorIsStartingIn => 'Torがバックグラウンドで起動しています。接続ができていくにつれて、この図が光ります。';

  @override
  String get motionMakingAFreshRoute => '匿名のリレーを通る新しい経路を作っています。';

  @override
  String get motionBouncingThroughRelaysSo => 'リレーを渡り歩くので、誰もあなたまでたどれません。';

  @override
  String get motionTellingTheNetworkYou => '場所は明かさずに、オンラインになったことをネットワークに知らせています。';

  @override
  String get motionYourIpIsHidden => 'あなたのIPは隠れています。あなたのKryfoを知っている人だけが連絡できます。';

  @override
  String get motionAddressFinishing => 'メッセージはもうTor経由で送れます。非公開のアドレスはバックグラウンドで準備が終わります。';

  @override
  String get motionBuilding2 => '構築中';

  @override
  String get motionOpen => '開通';

  @override
  String get motionLive => '稼働中';

  @override
  String motionCircuit(Object circuit) {
    return '回線 · *$circuit*';
  }

  @override
  String get motionDelivered => '配信済み';

  @override
  String get motionSent => '送信済み';

  @override
  String get motion1Hop => '1ホップ';

  @override
  String get motion3Hops => '3ホップ';

  @override
  String get movedStripThisKryfoHasMoved => 'このKryfoは別の端末に移行しました。ここから送ったものは誰にも届きません。';

  @override
  String get navBarChats => 'チャット';

  @override
  String get navBarTools => 'ツール';

  @override
  String get navBarSupport => '支援';

  @override
  String get navBarMe => '自分';

  @override
  String get pairCodePanelPuttingYourInviteIn => '招待を準備しています';

  @override
  String get pairCodePanelYourInviteIsNot => '招待の準備がまだできていません';

  @override
  String get pairCodePanelWorking => '処理中';

  @override
  String get pairCodePanelBurned => 'そのコードは消えました。相手の準備ができたら新しいコードを作ってください。';

  @override
  String get pairCodePanelCodeCopied => 'コードをコピーしました';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return '$mm:$ss後に消えます';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => '相手は「追加」をタップし、「コード」を選んでこれを入力します。';

  @override
  String pinsPinnedMessages(Object count) {
    return 'ピン留めしたメッセージ · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'ピン留めしたメッセージ';

  @override
  String get pinsPhoto => '写真';

  @override
  String get pinsVoiceMessage => 'ボイスメッセージ';

  @override
  String get pinsMessage => 'メッセージ';

  @override
  String pinsToday(Object hm) {
    return '今日 · $hm';
  }

  @override
  String get pinsPinned => 'ピン留め済み';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength/$kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'まだピン留めはありません。メッセージを長押しして「ピン留め」を選ぶと、チャットの全員に見えるようにここに置かれます。';

  @override
  String get pinsJump => '移動';

  @override
  String get pinsUnpin => 'ピン留めを解除';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · Tor経由で取得';
  }

  @override
  String get previewStripDropThePreview => 'プレビューを外す';

  @override
  String get previewStripAddPreview => 'プレビューを追加';

  @override
  String get previewStripFetchingOverTor => 'Tor経由で取得中…';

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
  String get torBootSplashNoShortcutsNoTraces => '近道なし、痕跡なし';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'プライバシーを守るネットワークを準備しています';

  @override
  String get torBootSplashMadeOnThisPhone => 'このスマホで作成。どこにも送信されません。';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'このパソコンで作成。どこにも送信されません。';

  @override
  String get torBootSplashFirstLaunchTakesA => '初回は少し時間がかかります · 起動時のみ';

  @override
  String get torBootSplashTakingLonger => 'いつもより時間がかかっています';

  @override
  String get torBootSplashHopEntry => '入口';

  @override
  String get torBootSplashHopMiddle => '中継';

  @override
  String get torBootSplashHopExit => '出口';

  @override
  String get videoBubbleNothingHereOpensThat => 'ここでは開けません · 代わりに共有します';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => '動画';

  @override
  String get notificationsChannelName => 'メッセージ';

  @override
  String get cameraClose => '閉じる';

  @override
  String get cameraFlash => 'フラッシュ';

  @override
  String get cameraPhoto => '写真';

  @override
  String get cameraVideo => '動画';

  @override
  String get cameraRetake => '撮り直す';

  @override
  String get seenIntroductions => '紹介';

  @override
  String get donateAddress => 'アドレス';

  @override
  String get donateCopy => 'コピー';

  @override
  String get donateDone => '完了';

  @override
  String get donateTierSupporter => 'サポーター';

  @override
  String get donateTierPatron => 'パトロン';

  @override
  String get donateTierGuardian => 'ガーディアン';

  @override
  String get chatBlock => 'ブロック';

  @override
  String get chatDecline => '拒否';

  @override
  String get chatAccept => '承認';

  @override
  String get bridgesConnecting => '接続中';

  @override
  String get restoreMade => '作成日';

  @override
  String get restoreContacts => '連絡先';

  @override
  String get restoreMessages => 'メッセージ';

  @override
  String get restoreAttachments => '添付ファイル';

  @override
  String get restoreHiddenChats => '非表示のチャット';

  @override
  String get restoreHiddenFollow => '非表示のチャットも戻ります。最後に新しい非表示チャット用PINを決めます。';

  @override
  String get restoreChooseHiddenPin => 'このバックアップには非表示のチャットがあります。非表示チャット用のPINを決めてください。';

  @override
  String get restoreHiddenLockFirst => '非表示のチャットにはアプリのロックが必要です。まずKryfo用のPINを設定します。';

  @override
  String get profileIdentity => 'アイデンティティ';

  @override
  String get avatarPickerShape => '形';

  @override
  String get avatarPickerColour => '色';

  @override
  String get avatarPickerTurn => '回転';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what、$countString件中$nString件目';
  }

  @override
  String get avatarPickerYourInitial => '自分の頭文字';

  @override
  String get transportStatus => '状態';

  @override
  String get transportBootstrap => '起動処理';

  @override
  String get transportNetwork => 'ネットワーク';

  @override
  String get transportConnectivity => '接続性';

  @override
  String get transportRelays => 'リレー';

  @override
  String get transportTraffic => '通信量';

  @override
  String get transportContacts => '連絡先';

  @override
  String get transportKnown => '既知';

  @override
  String get transportListening => '待受中';

  @override
  String get transportMemory => 'メモリ';

  @override
  String get settingsConnected => '接続済み';

  @override
  String get settingsOn => 'オン';

  @override
  String get settingsOff => 'オフ';

  @override
  String get settingsPaused => '一時停止';

  @override
  String get settingsCoverFast => '高速モードでは一時停止';

  @override
  String get settingsCoverAlwaysOn => '常時接続が必要';

  @override
  String get settingsCoverSaver => 'データセーバー中は一時停止';

  @override
  String get settingsCoverPush => 'プッシュ後しばらく一時停止';

  @override
  String get settingsCoverOffline => 'オフライン中は一時停止';

  @override
  String get settingsCoverStarting => '起動中…';

  @override
  String get settingsCoverStartingLine => 'サーバーの準備を待っています';

  @override
  String get coverInfoLabel => '軽いカバートラフィックについて';

  @override
  String get coverInfoBody => 'Kryfoの使用中に、自分の受信箱へ小さな空メッセージを送ります。本物のメッセージを見分けにくくします。';

  @override
  String get coverInfoRunsWhen => '動作する条件：';

  @override
  String get coverInfoPrivate => 'プライベートモードがオン';

  @override
  String get coverInfoSaverOff => 'データセーバーがオフ';

  @override
  String get coverInfoOpen => 'Kryfoが開いている（PCではトレイ内も可）';

  @override
  String get coverInfoGotIt => 'OK';

  @override
  String get coverInfoMet => 'はい';

  @override
  String get coverInfoNotMet => '今は満たしていません';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsPrivacy => 'プライバシー';

  @override
  String get settingsSecurity => 'セキュリティ';

  @override
  String get settingsBackup => 'バックアップ';

  @override
  String get settingsProtectBackup => 'バックアップ';

  @override
  String get settingsBackupNotYet => 'まだなし';

  @override
  String get settingsBackupToday => '今日';

  @override
  String get settingsBackupYesterday => '昨日';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => '音声';

  @override
  String get settingsAbout => 'Kryfoについて';

  @override
  String get wallpaperGradients => 'グラデーション';

  @override
  String get wallpaperPatterns => 'パターン';

  @override
  String get wallpaperMoods => 'ムード';

  @override
  String get confirmSheetKeep => '残す';

  @override
  String get confirmSheetSave => '保存';

  @override
  String get confirmSheetCancel => 'キャンセル';

  @override
  String get bridgesFoundAVolunteer => 'ボランティアが見つかりました。接続中';

  @override
  String get bridgesScanABridgeCode => 'ブリッジのコードを読み取る';

  @override
  String get settingsBridgesForNetworksThat => 'ブリッジ：Torをブロックするネットワーク向け';

  @override
  String get bridgesCouldNotReachTheTor => 'Tor Projectに接続できませんでした';

  @override
  String get torBootSplashConnect => '接続';

  @override
  String get bridgesOffline => 'オフライン';

  @override
  String get bridgesNothingGotThrough => 'どれも通りませんでした';

  @override
  String get bridgesPasteABridge => 'ブリッジを貼り付け';

  @override
  String get bridgesKryfoCanAskThe => 'KryfoはTor Projectにブリッジを頼んで、ブロックを回避できます。';

  @override
  String get bridgesNotNeededRightNow => '今は不要です';

  @override
  String get bridgesBuiltInBridges => '内蔵ブリッジ';

  @override
  String get bridgesKryfoCanGetAround => 'KryfoはTorのブロックを回避できるようになりました';

  @override
  String get bridgesThatSNotABridge => 'ブリッジ行ではありません';

  @override
  String get transportBridgeError => '前回のエラー';

  @override
  String get bridgesDirect => '直接';

  @override
  String get bridgesAskingTheTorProject => 'ここで使える方法をTor Projectに問い合わせています…';

  @override
  String get bridgesNoneOfTheseAre => 'Kryfoが読めるブリッジ行がありません。';

  @override
  String get bridgesAutomatic => '自動';

  @override
  String get bridgesStraightToTor => 'Torに直接接続、ブリッジ不要';

  @override
  String get bridgesKryfoConnectsAsSoon => 'オンラインに戻るとすぐKryfoが接続します。';

  @override
  String get bridgesMore => 'その他';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return '別の方法を試しています…（$attempt/$attempts）';
  }

  @override
  String get bridgesLookingForAVolunteer => 'ボランティアを探しています';

  @override
  String get bridgesFastestWhereTorIsnt => 'Torがブロックされていない場所では最速です。KryfoはTorの外で接続することはありません。';

  @override
  String get transportBridgePhase => '段階';

  @override
  String get bridgesAsleepBetweenCheckIns => '定期確認の合間は休止中';

  @override
  String get bridgesThroughABridge => 'ブリッジ経由';

  @override
  String get bridgesAskingForAFreshBridge => 'Tor Projectに新しいブリッジを求めています';

  @override
  String get bridgesBuiltIn => '内蔵';

  @override
  String get bridgesPasteOrScanALineDesk => 'Tor Projectか信頼できる人から受け取った行を貼り付けてください。';

  @override
  String get bridgesDetails => '詳細';

  @override
  String get transportBridgeMode => 'ブリッジ';

  @override
  String get bridgesYourBridgeCouldNot => 'ブリッジを開始できませんでした';

  @override
  String get bridgesKryfoStaysOfflineRather => 'ブリッジなしで接続するより、Kryfoはオフラインのままでいます。';

  @override
  String get bridgesSignInToThisWifi => 'このWi-Fiにログイン';

  @override
  String get bridgesThisNetworkWantsA => 'このネットワークは先にログインが必要です。ログインするとKryfoが接続します。';

  @override
  String get bridgesThisNetworkWantsADesk => 'このネットワークは先にログインが必要です。ブラウザでログインするか、パソコンのネットワーク接続を確認してください。ログインするとKryfoが接続します。';

  @override
  String get bridgesWaitingForWifiSignIn => 'Wi-Fiのログインを待っています';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi設定を開く';

  @override
  String get bridgesUsingBuiltIn => '内蔵ブリッジを使用中';

  @override
  String get bridgesUsingSnowflake => 'Snowflakeを使用中';

  @override
  String get bridgesUsingTorProject => 'Tor Projectのブリッジを使用中';

  @override
  String get bridgesBridgeRemoved => 'ブリッジを削除しました';

  @override
  String get bridgesUndo => '元に戻す';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'ブリッジ$nを削除';
  }

  @override
  String get bridgesTurnOnAutomatic => '自動をオンにする';

  @override
  String get bridgesPasteABridgeLine => 'ブリッジ行を貼り付け';

  @override
  String get bridgesInUse => '使用中';

  @override
  String get bridgesPasteTheLineThey => 'ブリッジ行を貼り付けるか、そのコードを読み取ってください。行はTor Projectか知り合いから受け取ってください。';

  @override
  String get bridgesYouReOnAMode => '今のモードはTorを使いません。Torに戻したときにこの設定が使われます。';

  @override
  String get bridgesPasteOrScanALine => 'Tor Projectか信頼できる人から受け取った行を、貼り付けるか読み取ってください。';

  @override
  String get bridgesNothingYet => 'まだありません';

  @override
  String get torBootSplashIfTorIsBlocked => '今いる場所でTorがブロックや監視をされている場合、Kryfoはブリッジ経由で起動できます。';

  @override
  String get bridgesScanACode => 'コードを読み取る';

  @override
  String get bridgesSwitchToAutomatic => '自動に切り替える';

  @override
  String get bridgesClockWrong => 'スマホの日付か時刻が正しくないようです';

  @override
  String get bridgesClockWrongDesk => 'パソコンの日付か時刻が正しくないようです';

  @override
  String get bridgesClockWrongFix => 'スマホの設定で直してください。';

  @override
  String get bridgesClockWrongFixDesk => 'パソコンの設定で直してください。';

  @override
  String get torBootSplashTorIsBlockedHere => 'ここではTorがブロックまたは監視されています';

  @override
  String get torBootSplashStartThroughABridge => 'ブリッジ経由で起動';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'ここではKryfoがTorにそのまま接続することはありません。使えるブリッジを探すか、次の画面で自分で選べます。';

  @override
  String get bridgesTryingAnotherWay => '別の方法を試しています…';

  @override
  String get bridgesFindingAWayIn => '接続方法を探しています…';

  @override
  String get bridgesGoesThroughAVolunteer => 'ボランティアのパソコンを経由します。ブロックされにくいですが、開始は遅めです。';

  @override
  String get bridgesTorSeemsBlocked => 'このネットワークではTorがブロックされているようです';

  @override
  String get bridgesTorIsBlockedOnThis => 'このネットワークではTorがブロックされています';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このうち$countString行をKryfoは読めませんでした',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor、ブリッジなし';

  @override
  String get bridgesKryfoFindsAWay => '今いる場所で使える方法をKryfoが見つけます。';

  @override
  String get bridgesTorVpnLine => 'OrbotなどのTor VPN内では、Kryfoはブリッジで起動します。';

  @override
  String get bridgesThisBridgeIsnTGetting => 'このブリッジは通りません';

  @override
  String get bridgesBridgesTheTorProject => '以前Tor Projectから受け取ったブリッジです。';

  @override
  String get bridgesConnectingDots => '接続中…';

  @override
  String get bridgesNotNow => '後で';

  @override
  String get bridgesObfs4BridgesThatCome => 'Kryfoに内蔵のブリッジ（obfs4）。すぐ試せますが、よくブロックされます。';

  @override
  String get bridgesYourNetworkMayBe => 'ネットワークが制限されている可能性があります';

  @override
  String get bridgesCheckingForMessages => 'メッセージを確認しています…';

  @override
  String get bridgesSavedLines => '保存した行';

  @override
  String get bridgesPasteTheLineTheyDesk => 'ブリッジ行を貼り付けてください。行はTor Projectか知り合いから受け取ってください。';

  @override
  String get bridgesPastedLower => '貼り付け';

  @override
  String get bridgesAlmostThere => 'もう少しです';

  @override
  String get bridgesUseThisBridge => 'このブリッジを使う';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'この$countString個のブリッジを使う',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => '方式';

  @override
  String get bridgesPointAtTheBridge => 'ブリッジのQRコードにカメラを向けてください';

  @override
  String get bridgesConnectingThroughYourBridge => 'ブリッジ経由で接続しています…';

  @override
  String get bridgesThisLineIsTooLong => 'この行は長すぎてTorで使えません。';

  @override
  String get bridgesAutomaticFindsAWay => 'Torがブロックされると、「自動」が自分で方法を見つけます。ブリッジを探すため、同意があればKryfoがTor Projectに問い合わせることがあります。';

  @override
  String get bridgesFromTheTorProjectLower => 'Tor Projectから';

  @override
  String get bridgesBridgesGoDeadWithout => 'ブリッジは予告なく使えなくなることがあります。「自動」なら別の方法を見つけられます。';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Torがブロックされると、「自動」はあなたの国で使える方法をTor Projectに問い合わせます。';

  @override
  String get bridgesPlainAdvice => 'Kryfoはブリッジを自動で選びます。SnowflakeとWebTunnelはほとんどの場所で使えます。つながらないときは別のものを試すか、Tor Projectからプライベートブリッジを入手するか、友達にブリッジ行をもらってください。';

  @override
  String get bridgesPrivateHint => '自動で接続できませんか？Tor Projectからプライベートブリッジを入手して、下に貼り付けてください。';

  @override
  String get bridgesPrivateWebsite => 'ウェブサイト';

  @override
  String get bridgesPrivateEmail => 'メール';

  @override
  String get bridgesPrivateEmailFrom => 'GmailかRiseupから送ってください';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$whatをコピー';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$whatをコピーしました';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$whatを開く';
  }

  @override
  String get bridgesWatchedTitle => 'ネットワークが監視されている';

  @override
  String get bridgesWatchedLine => 'Kryfoはブリッジなしで決してTorを試しません。';

  @override
  String get bridgesWatchedFastCost => 'Kryfoを使っていることがネットワークから見えます。';

  @override
  String get bridgesWatchedDirectCost => 'Torを使っていることがネットワークから見えます。';

  @override
  String get bridgesWatchedNowAuto => '「自動」に切り替えました。Torは常にブリッジ経由で起動します';

  @override
  String get bridgesAskTorProject => 'Tor Projectに聞く';

  @override
  String get bridgesTooLongForTor => '長すぎてTorで使えません';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method、$from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfoはこの行を使えません';

  @override
  String get bridgesTryAutomatic => '自動を試す';

  @override
  String get bridgesNoInternet => 'インターネットなし';

  @override
  String get bridgesConnection => '接続';

  @override
  String get bridgesGetABridge => 'ブリッジを入手';

  @override
  String get languageTitle => '言語';

  @override
  String get languageMatchPhone => 'スマホに合わせる';

  @override
  String get languageMatchPhoneDesk => 'システムに合わせる';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'スマホに合わせる（$language）';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'システムに合わせる（$language）';
  }

  @override
  String get languageRedrawLine => 'Kryfoが新しい言語で表示し直し、チャットを開きます。';

  @override
  String languageButton(Object language) {
    return '言語：$language';
  }

  @override
  String get androidServiceTitle => 'Kryfoは動作中';

  @override
  String get androidServiceText => 'メッセージが届くよう、暗号化された回線を開いたままにしています';

  @override
  String get androidChannelName => '接続を維持';

  @override
  String get androidChannelDescription => 'Kryfoを閉じていても暗号化されたメッセージが届くよう、接続を維持します。オフにすると受信が止まります。';

  @override
  String get videoViewerPlay => '再生';

  @override
  String get videoViewerPause => '一時停止';

  @override
  String get videoViewerPlayAgain => 'もう一度再生';

  @override
  String get videoViewerCannotPlay => 'このスマホでは、ここでこの動画を再生できません。';

  @override
  String get videoViewerCannotPlayDesk => 'このパソコンでは、ここでこの動画を再生できません。';

  @override
  String get videoViewerOpenElsewhere => '他のアプリで開く';

  @override
  String get photoKnowsLookedFor => '確認した項目';

  @override
  String get photoKnowsNotInIt => 'なし';

  @override
  String get languageNameEn => '英語';

  @override
  String get languageNameDe => 'ドイツ語';

  @override
  String get languageNameFr => 'フランス語';

  @override
  String get languageNameEs => 'スペイン語';

  @override
  String get languageNamePt => 'ポルトガル語（ブラジル）';

  @override
  String get languageNameIt => 'イタリア語';

  @override
  String get languageNameRu => 'ロシア語';

  @override
  String get languageNameUk => 'ウクライナ語';

  @override
  String get languageNameTr => 'トルコ語';

  @override
  String get languageNameZh => '中国語（簡体字）';

  @override
  String get languageNameZhHant => '中国語（繁体字）';

  @override
  String get languageNameVi => 'ベトナム語';

  @override
  String get languageNameId => 'インドネシア語';

  @override
  String get languageNameFa => 'ペルシャ語';

  @override
  String get languageNameAr => 'アラビア語';

  @override
  String get languageNameHi => 'ヒンディー語';

  @override
  String get languageNamePl => 'ポーランド語';

  @override
  String get languageNameJa => '日本語';

  @override
  String get languageNameKo => '韓国語';

  @override
  String get languageNameBn => 'ベンガル語';

  @override
  String get languageNameMy => 'ビルマ語';

  @override
  String get languageNameUr => 'ウルドゥー語';

  @override
  String get languageNameAm => 'アムハラ語';

  @override
  String get languageLaterLine => '設定からいつでも変更できます。';

  @override
  String get plusAdd => 'チャットに追加';

  @override
  String get plusPhotos => '写真と動画';

  @override
  String get plusFile => 'ファイル';

  @override
  String get plusIntroduce => '誰かを紹介する';

  @override
  String get plusSendFile => 'ファイルを送信';

  @override
  String get pollAttach => '投票';

  @override
  String get pollNewTitle => '新しい投票';

  @override
  String get pollQuestionHint => 'グループに質問する';

  @override
  String get pollOptionsLabel => '選択肢';

  @override
  String pollOptionHint(Object n) {
    return '選択肢$n';
  }

  @override
  String get pollAddOption => '選択肢を追加';

  @override
  String get pollMaxLine => '選択肢は12個までです。';

  @override
  String get pollMultiple => '複数回答';

  @override
  String get pollMultipleLine => '複数の選択肢を選べます。';

  @override
  String get pollSend => '投票を送信';

  @override
  String get pollKind => '投票';

  @override
  String get pollKindMulti => '投票 · 複数回答';

  @override
  String get pollKindClosed => '最終結果';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count票',
      zero: 'まだ投票はありません',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => '投票する';

  @override
  String get pollTakeBack => '投票を取り消す';

  @override
  String get pollClose => '投票を締め切る';

  @override
  String get pollCloseTitle => 'この投票を締め切りますか？';

  @override
  String get pollCloseLine => '全員に最終結果が表示され、この後は誰も投票できなくなります。';

  @override
  String get pollCloseYes => '締め切る';

  @override
  String pollPreview(Object question) {
    return '投票：$question';
  }

  @override
  String get pollWhoVoted => '投票した人';

  @override
  String get pollNobody => 'まだいません';

  @override
  String get pollYou => '自分';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option、$share';
  }

  @override
  String get pollPickOne => '1つ選んでください';

  @override
  String get pollPickSeveral => '1つ以上選んでください';

  @override
  String get searchHint => 'チャットとメッセージを検索';

  @override
  String get searchFilterAll => 'すべて';

  @override
  String get searchFilterPhotos => '写真';

  @override
  String get searchFilterVideos => '動画';

  @override
  String get searchFilterFiles => 'ファイル';

  @override
  String get searchFilterLinks => 'リンク';

  @override
  String get searchChats => 'チャット';

  @override
  String get searchMessages => 'メッセージ';

  @override
  String get searchIntroTitle => 'チャットを検索';

  @override
  String get searchIntroLine => '名前、言葉、写真、ファイル、リンクを検索できます。検索はこのスマホの中で行われ、どこにも何も送信しません。';

  @override
  String get searchIntroLineDesk => '名前、言葉、写真、ファイル、リンクを検索できます。検索はこのパソコンの中で行われ、どこにも何も送信しません。';

  @override
  String get searchNothing => '見つかりませんでした';

  @override
  String get searchNothingLine => '別の言葉か、別の絞り込みを試してください。';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件一致',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$count件',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return '以前のメッセージを追加中 · $share';
  }

  @override
  String get searchClear => 'クリア';

  @override
  String get handleShowInSearch => '検索に表示する';

  @override
  String handleShownAs(Object name) {
    return '$nameとして表示';
  }

  @override
  String get handleNameInSearch => '検索での名前';

  @override
  String get handleNameInSearchLine => '任意です。誰かが検索したときにユーザー名の横に表示されます。誰でもこのユーザー名を見つけて、メッセージを送れます。';

  @override
  String get handleNameHint => 'あなたの名前（空欄でも可）';

  @override
  String get handleShowMe => '表示する';

  @override
  String get handleSearchOff => '検索に表示されなくなりました';

  @override
  String handleSearchOn(Object handle) {
    return '@$handleとして検索に表示されます';
  }

  @override
  String get handleRegistryFailed => '登録サーバーに接続できませんでした。\n少ししてからもう一度お試しください。';

  @override
  String get handleStillReaching => '登録サーバーに接続しています。\nTor経由なので時間がかかることがあります。';

  @override
  String get handleSearchNeedsTor => 'ユーザー名検索にはTorが必要です。それまではQRかリンクで追加してください。';

  @override
  String get handleNeedsTor => 'ユーザー名はTorを経由します。\nTorに接続すると使えます。';

  @override
  String get handleRegistryBusy => '登録サーバーが混み合っています。\n少ししてからもう一度お試しください。';

  @override
  String get handleRefusedFull => '登録サーバーに断られました：現在いっぱいです。';

  @override
  String get handleRefusedOlder => '登録サーバーに断られました：より新しい変更がすでにあります。\n時計を確認して、もう一度お試しください。';

  @override
  String get handleRefusedBadInvite => '登録サーバーに断られました：招待を読み取れませんでした。';

  @override
  String get handleRefusedNotYourInvite => '登録サーバーに断られました：招待があなたの鍵からのものではありません。';

  @override
  String get handleRefusedUpdate => '登録サーバーに断られました：このバージョンのKryfoは古すぎます。\nユーザー名を使うにはKryfoを更新してください。';

  @override
  String get handleRefused => '登録サーバーに断られました。';

  @override
  String get handleGetABridge => 'ブリッジを入手';

  @override
  String get handleCheckClock => 'スマホの日付と時刻を確認して、もう一度お試しください。';

  @override
  String get handleCheckClockDesk => 'パソコンの日付と時刻を確認して、もう一度お試しください。';

  @override
  String get searchPeople => '人';

  @override
  String searchPeopleAsk(Object query) {
    return '公開ユーザー名から「$query」を探す';
  }

  @override
  String get searchPeopleLine => 'Tor経由で問い合わせます。登録先はその記録を残しません。';

  @override
  String get searchPeopleNone => '一致する公開ユーザー名はありません';

  @override
  String get searchPeopleOffline => 'Torの準備がまだできていません';

  @override
  String get searchPeopleBusy => '今は検索が多すぎます。少ししてからもう一度お試しください。';

  @override
  String get searchPeopleUnreachable => '登録先に接続できませんでした';

  @override
  String get peopleVerified => '確認済みのユーザー名';

  @override
  String get peopleAdd => '追加';

  @override
  String peopleFingerprint(Object fp) {
    return '鍵のフィンガープリント · $fp';
  }

  @override
  String get peopleFingerprintLine => '相手のアプリに表示されているものと一致するか確かめてください。';

  @override
  String get peopleAdding => '追加中…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return '$handleを取得した人はいません';
  }

  @override
  String get handleThatHandleIsTaken => 'そのユーザー名は使われています';

  @override
  String get pinPickDifferent => '別のPINを選んでください';

  @override
  String get lockFingerAfterPin => 'もう一度指紋を使うには、PINを1回入力してください。';

  @override
  String get lockFingerLockedOut => '指紋の試行回数が多すぎます。PINを使うか、スマホ自体の画面ロックで一度ロックを解除すると、また指紋を使えます。';

  @override
  String get lockFingerRefused => 'スマホがKryfoの指紋ロック解除を保持できなかったため、オフにしました。PINは引き続き使えます。';

  @override
  String get lockFingerTryAgain => 'スマホがちょうど処理中でした。もう一度指紋を試すか、PINを使ってください。';

  @override
  String get pinsFingerRefused => 'スマホがKryfoの指紋ロック解除をオンにできませんでした。PINは引き続き使えます。';

  @override
  String get pinsAdvanced => '高度な保護';

  @override
  String get pinsAdvancedLine => '誰かにスマホのロック解除を強いられたときのために。';

  @override
  String get pinsAdvancedLineDesk => '誰かにパソコンのロック解除を強いられたときのために。';

  @override
  String get pinsWipeLine => 'ロック画面で入力すると、このスマホからKryfoを消去します。';

  @override
  String get pinsWipeLineDesk => 'ロック画面で入力すると、このパソコンからKryfoを消去します。';

  @override
  String get pinsDecoyPin => 'ダミーPIN';

  @override
  String get pinsDecoyLine => 'インストールした直後のような、空のKryfoが開きます。';

  @override
  String get pinsChangeDecoyPin => 'ダミーPINを変更';

  @override
  String get pinsRemoveTheDecoyPin => 'ダミーPINを削除しますか？';

  @override
  String get pinsTheDecoyGoes => 'ダミーPINで開く空のKryfoも一緒に削除されます。';

  @override
  String get pinsTurnOffWithDecoy => 'すべてのPINが削除され、ダミーとそのKryfo、非表示のチャットもすべて一緒に削除されます。あなたのスマホを手にした人は誰でも、あなたとしてKryfoを開けます。';

  @override
  String get pinsTurnOffWithDecoyDesk => 'すべてのPINが削除され、ダミーとそのKryfo、非表示のチャットもすべて一緒に削除されます。あなたのパソコンの前にいる人は誰でも、あなたとしてKryfoを開けます。';

  @override
  String get pinsHowThisWorks => '仕組み';

  @override
  String get flowEnterYourPin => 'PINを入力';

  @override
  String get flowEnterYourPinLine => 'Kryfoを開くときのPINです。';

  @override
  String get flowWipeTitle => '消去用PIN';

  @override
  String get flowWipe1 => 'ロック画面でPINの代わりに入力すると、このスマホからKryfoを消去して閉じます。見ている人には、アプリが止まっただけに見えます。';

  @override
  String get flowWipe1Desk => 'ロック画面でPINの代わりに入力すると、このパソコンからKryfoを消去して閉じます。見ている人には、アプリが止まっただけに見えます。';

  @override
  String get flowWipe2 => 'すべてのチャットとあなたのアイデンティティ、ダミーがあればそれも一緒に消えます。';

  @override
  String get flowWipeChoose => '消去用PINを選ぶ';

  @override
  String get flowWipeDone => '消去用PINを設定しました';

  @override
  String get flowWipeDoneLine => 'ロック画面には、それがあることを示すものは何もありません。';

  @override
  String get flowDecoyTitle => 'ダミーPIN';

  @override
  String get flowDecoy1 => 'インストールした直後のような、空のKryfoが開きます。';

  @override
  String get flowDecoyFinger => 'ダミーPINを設定している間、このアプリはPINでしか開きません。ダミーで指紋をオンにしている場合、指紋で開くのはダミーだけで、このアプリは決して開きません。';

  @override
  String get flowDecoyDigits => 'PINと同じ桁数にしてください。見ている人は点の数を数えられるためです。';

  @override
  String get flowDecoyShade => '既に通知欄にある通知は、既に見られています。ダミーを開いている間、新しい通知は表示されません。';

  @override
  String get flowDecoyShadeDesk => '既に画面にある通知は、既に見られています。ダミーを開いている間、新しい通知は表示されません。';

  @override
  String get flowDecoyChoose => 'ダミーPINを選ぶ';

  @override
  String get flowDecoyDone => 'ダミーPINを設定しました';

  @override
  String get flowDecoyDoneLine => 'ロック画面で入力すると空のKryfoが開きます。抜けるには、別のアプリに切り替えてからPINを入力してください。';

  @override
  String get flowLaw => '国によっては、スマホのロック解除を拒むことや、当局からデータを隠すこと自体が違法です。行き先の法律を知っておいてください。';

  @override
  String get flowLawDesk => '国によっては、端末のロック解除を拒むことや、当局からデータを隠すこと自体が違法です。行き先の法律を知っておいてください。';

  @override
  String get howWipe => 'ロック画面で消去用PINを入力すると、すべてのチャット、あなたのアイデンティティ、ダミーを消去してからKryfoを閉じます。入力を間違えてキーパッドが待機中でも機能します。';

  @override
  String get howDecoy => 'ダミーPINは、独自の3つの単語を持つ、もう1つの空のKryfoを開きます。本物のKryfoへのメッセージは裏で静かに届き続けます。ダミーから抜けるには、別のアプリに切り替えてからPINを入力してください。';

  @override
  String get flowNotSet => '設定できませんでした。もう一度お試しください。';

  @override
  String get pinsHiddenChats => '非表示のチャット';

  @override
  String get pinsHiddenLine => '選んだチャットは、非表示のチャットのPINを入力するまで見えません。一覧にも検索にも出ず、通知もありません。';

  @override
  String get pinsSetUp => '設定';

  @override
  String get pinsChangeHiddenPin => '非表示のチャットのPINを変更';

  @override
  String get pinsHideMoreChats => '他のチャットも非表示にする';

  @override
  String get pinsRemoveHiddenChats => '非表示のチャットをやめる';

  @override
  String get pinsRemoveHiddenTitle => '非表示のチャットをやめますか？';

  @override
  String get pinsRemoveHiddenLine => 'チャットは一覧に戻り、非表示のチャットのPINでは何も開かなくなります。';

  @override
  String get pinsTurnOffHiddenFirst => '非表示のチャットにはアプリロックが必要です。先に非表示のチャットをやめると、チャットは一覧に戻ります。';

  @override
  String get flowVaultTitle => '非表示のチャット';

  @override
  String get flowVault1 => '非表示にするチャットやグループを選んでください。普段のPINでは、それらのないKryfoが開きます。非表示のチャットのPINでは、非表示のチャットも含めてすべてが開きます。';

  @override
  String get flowVault2 => '見えない間は、通知もバッジも出ません。メッセージは届き続け、非表示のチャットのPINを入力するまで封をされたまま待ちます。';

  @override
  String get flowVaultFinger => '指紋では、非表示のチャットのないKryfoが開きます。';

  @override
  String get flowVaultDigits => '普段のPINも6桁以上にしてください。見ている人は点の数を数えられるためです。';

  @override
  String get flowVaultReplace => '設定済みですか？非表示のチャットのPINでKryfoを開き、チャットのメニューで「チャットを非表示」を選んでください。このスマホに既にある非表示のチャットは置き換えられます。';

  @override
  String get flowVaultReplaceDesk => '設定済みですか？非表示のチャットのPINでKryfoを開き、チャットのメニューで「チャットを非表示」を選んでください。このパソコンに既にある非表示のチャットは置き換えられます。';

  @override
  String get flowVaultChoose => '非表示のチャットのPINを選ぶ';

  @override
  String get flowVaultChooseLine => '6桁以上。';

  @override
  String get flowEnterHiddenPinLine => '非表示のチャットを開くときのPINです。';

  @override
  String get flowVaultForgetTitle => 'このPINを覚えておいてください';

  @override
  String get flowVaultForget => 'このPINを忘れると、非表示のチャットは完全に失われます。誰にも取り戻せません。';

  @override
  String get flowVaultForgetOk => '理解しました';

  @override
  String get flowVaultPickTitle => '非表示にするチャットを選ぶ';

  @override
  String get flowVaultPickLine => '選んだチャットは今すぐ一覧から消えます。非表示のチャットのPINで、また見えるようになります。';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件のチャットを非表示',
      zero: 'まだ非表示にしない',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => '非表示にできるチャットはまだありません。';

  @override
  String get flowVaultBackupTitle => '今すぐバックアップしますか？';

  @override
  String get flowBackupFirst => '先にバックアップしますか？';

  @override
  String get flowVaultBackupLine => '今作るバックアップには、非表示のチャットも専用のパスフレーズで入ります。非表示のチャットのPINを忘れたとき、取り戻す方法はそれだけです。';

  @override
  String get flowVaultBackupNow => 'バックアップする';

  @override
  String get flowVaultNotNow => '後で';

  @override
  String get flowVaultDone => '非表示のチャットを設定しました';

  @override
  String get flowVaultDoneLine => '見るには、ロック画面で非表示のチャットのPINを入力してください。別のアプリに切り替えると、また見えなくなります。あとでチャットを追加で非表示にするには、そのPINでKryfoを開き、そのチャットのメニューで「チャットを非表示」を選んでください。';

  @override
  String get flowVaultChanged => '非表示のチャットのPINを変更しました';

  @override
  String get flowVaultChangedLine => '非表示のチャットは新しいPINで開きます。古いPINではもう何も開きません。';

  @override
  String get howVault => '非表示のチャットのPINでは、非表示のチャットのあるKryfoが開き、普段のPINと指紋では、それらのないKryfoが開きます。非表示にするチャットを増やすには、そのPINでKryfoを開き、「チャットを非表示」を選びます。非表示のチャットを設定し直すと、このスマホにあるものは置き換えられます。非表示のチャットのPINを忘れると、完全に失われます。';

  @override
  String get howVaultDesk => '非表示のチャットのPINでは、非表示のチャットのあるKryfoが開き、普段のPINでは、それらのないKryfoが開きます。非表示にするチャットを増やすには、そのPINでKryfoを開き、「チャットを非表示」を選びます。非表示のチャットを設定し直すと、このパソコンにあるものは置き換えられます。非表示のチャットのPINを忘れると、完全に失われます。';

  @override
  String get chatHide => 'チャットを非表示';

  @override
  String get groupHide => 'グループを非表示';

  @override
  String get chatHidden => '非表示';

  @override
  String get chatHiddenToast => 'チャットの一覧から非表示にしました';

  @override
  String get chatShowInList => 'チャットの一覧に表示';

  @override
  String get stickerOpen => 'スタンプ';

  @override
  String get stickerRecent => '最近使ったもの';

  @override
  String stickerA11y(String emoji) {
    return 'スタンプ $emoji';
  }

  @override
  String get stickerRemoveRecent => '最近使ったものから削除';

  @override
  String get stickerCouldNotLoad => 'スタンプを読み込めませんでした';

  @override
  String get stickerLabel => 'スタンプ';

  @override
  String get timedMessageLabel => '時限メッセージ';

  @override
  String get stickerNewer => '新しいKryfoから';

  @override
  String get devLinkMismatch => 'このリンクはMariosだと名乗っていますが、鍵が一致しません。追加していません。';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · Kryfoの開発者';

  @override
  String get devWelcome => 'こんにちは、Kryfoを作っているMariosです。バグ、アイデア、質問、何でも話してください。全部読んでいます。';

  @override
  String get devPinned => 'Kryfoに組み込み済み';

  @override
  String get devAnonymous => '匿名';

  @override
  String get devAboutLine => 'Mariosの鍵はKryfoに組み込まれています。彼からのメッセージはすべてその鍵で確認されるので、他の誰も彼になりすまして書けません。';

  @override
  String get devKeyLabel => '彼の鍵';

  @override
  String get devDeleteLine => 'すべてのメッセージが消え、このチャットは戻ってきません。';

  @override
  String get devDeleteLineAnon => 'すべてのメッセージと、このチャット用に作った名前が消え、このチャットは戻ってきません。';

  @override
  String get devDeleteLineBack => 'すべてのメッセージが消え、このチャットは戻ってきません。あなたが送ったものはMariosのスマホからも取り消されます。';

  @override
  String get devDeleteLineAnonBack => 'すべてのメッセージと、このチャット用に作った名前が消え、このチャットは戻ってきません。あなたが送ったものはMariosのスマホからも取り消されます。';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメッセージをMariosのスマホから取り消せませんでした',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'チャットを削除できませんでした。もう一度お試しください。';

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
  String get settingsWriteToMarios => 'Mariosに書く';

  @override
  String get settingsWriteToMariosHint => 'バグ、アイデア、質問';

  @override
  String get seenDevChat => 'Mariosとのチャット';

  @override
  String get seenDevChatCell => '書いた場合';

  @override
  String get seenDevChatLine => '書くまでは何も見えません。書いた後は、送った内容と、匿名で書かない限りあなたの3つの単語が見えます。';

  @override
  String get devWriteAnonymously => '匿名で書く';

  @override
  String get devUseMyWords => '自分の3つの単語を使う';

  @override
  String get devWhoSeesWhat => '仕組み';

  @override
  String get devWhoWords => '3つの単語を使うと、他と同じ普通のチャットです。Mariosは返信でき、あなたのアイコンとサポーターバッジもそのままです。';

  @override
  String get devWhoAnon => '匿名の場合、Kryfoはこのチャット専用の新しい名前と鍵を作ります。それらはこのスマホに残り、他の場所で使われることはありません。';

  @override
  String get devWhoAnonDesk => '匿名の場合、Kryfoはこのチャット専用の新しい名前と鍵を作ります。それらはこのパソコンに残り、他の場所で使われることはありません。';

  @override
  String get devWhoNothingYet => '最初のメッセージを送るまで、スマホの外には何も出ません。';

  @override
  String get devWhoNothingYetDesk => '最初のメッセージを送るまで、パソコンの外には何も出ません。';

  @override
  String get devWhoChoiceStays => '選んだ方法は、このチャットでずっと使われます。';

  @override
  String get devUpdateToWrite => 'Mariosにメッセージを送るには、Kryfoを更新してください。';

  @override
  String get devKeyCheckFailed => 'Mariosの鍵を確認できませんでした。何も送信していません。';

  @override
  String get devLockLine => 'Mariosがこれを読みます。彼が返信したら、続けて書けます。';

  @override
  String get devNewKey => 'Mariosの鍵が新しくなりました';

  @override
  String get devStartNewChat => '新しいチャットを始める';

  @override
  String get devKeyRetired => 'この鍵は使われなくなりました。ここではもう何も送受信できません。';

  @override
  String get devNamelessLine => 'このチャット用に作った名前は、作ったスマホにだけあるので、ここでは読むことしかできません。';

  @override
  String get devNamelessLineDesk => 'このチャット用に作った名前は、作った端末にだけあるので、ここでは読むことしかできません。';

  @override
  String get devStartNewLine => 'ここのメッセージはすべて消え、新しいチャットが開きます。';

  @override
  String get devVoiceDisguised => 'このチャットではボイスチェンジがオンです';

  @override
  String get devChatOptions => 'チャットのオプション';

  @override
  String get requestsSomeoneNew => '新しい人';

  @override
  String get nameTakenTitle => 'この単語は別の人が使っています';

  @override
  String get nameTakenLine => 'ここにいる誰かが、リクエスト、紹介、グループからこの単語を、別の鍵で受け取っていて、誰も確認していません。単語は真似できます。このリンクが知っている本人からのものなら使って、その後で安全番号を照合してください。';

  @override
  String get nameTakenChatLine => 'この単語でのチャットは、リクエスト、紹介、グループから別の鍵で来たもので、誰も確認していません。単語は真似できます。このリンクが知っている本人からのものなら使ってください。そのチャットは削除され、新しいチャットで安全番号を照合します。リンクの出どころが分からない場合は、今あるほうを残してください。';

  @override
  String get nameTakenDeletedLine => 'この単語で、別の鍵を使っていたチャットを削除したことがあります。このリンクが知っている本人からのものなら使って、その後で安全番号を照合してください。';

  @override
  String get nameTakenTombLine => '名乗っていた本人ではなかったため、この単語の人をこのスマホから外したことがあります。このリンクが知っている本人からのものなら使って、その後で安全番号を照合してください。';

  @override
  String get nameTakenTombLineDesk => '名乗っていた本人ではなかったため、この単語の人をこのパソコンから外したことがあります。このリンクが知っている本人からのものなら使って、その後で安全番号を照合してください。';

  @override
  String get nameTakenUse => 'このリンクを使う';

  @override
  String get nameTakenKeep => '今あるほうを残す';

  @override
  String get appYourOwnInvite => 'これはあなた自身の招待です。つながるには、他の人に共有してください。';

  @override
  String appLinkNeedsUpdate(Object id) {
    return 'お互いを追加するには、$idがKryfoを更新する必要があります。';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'ここには既に$idという名前の人が、別の鍵でいます。どちらが誰か分かるように、安全番号を照合してください。何も追加していません。';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return '$idは別の鍵で確認済みです。何も追加していません。';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return '$idをブロックしています。もう一度追加するには、設定の「ブロック中」でブロックを解除してください。';
  }

  @override
  String get notThemNumbersDiffer => '番号が違います';

  @override
  String get notThemLine => '本当に番号が違うなら、誰かが相手の名前を使っているか、2人の間に入っている可能性があります。';

  @override
  String get notThemButton => '本人ではない';

  @override
  String get notThemSheetTitle => 'この連絡先を削除して、鍵をブロックしますか？';

  @override
  String get notThemSheetLine => 'チャットとそのメッセージ、ファイルがこのスマホから消えます。この3つの単語をもう一度使えるのは、あなたが追加するリンクかコードだけです。追加した相手とは安全番号を照合してください。';

  @override
  String get notThemSheetLineDesk => 'チャットとそのメッセージ、ファイルがこのパソコンから消えます。この3つの単語をもう一度使えるのは、あなたが追加するリンクかコードだけです。追加した相手とは安全番号を照合してください。';

  @override
  String get notThemRemove => '削除してブロック';

  @override
  String get notThemDone => '削除して、鍵をブロックしました';

  @override
  String get groupAdminGoneLine => 'このグループの管理者はこのスマホから外されました。グループの変更はもう届きません。';

  @override
  String get groupAdminGoneLineDesk => 'このグループの管理者はこのパソコンから外されました。グループの変更はもう届きません。';

  @override
  String get blockedKey => 'ブロックした鍵';

  @override
  String get appKeyBlocked => 'この鍵をブロックしています。追加するには、設定の「ブロック中」でブロックを解除してください。';

  @override
  String get devLinkGone => 'Mariosとのチャットを削除しました。新しく始めるには、設定の「Mariosに書く」をタップしてください。';

  @override
  String lockTooManyTriesFor(Object left) {
    return '試行回数が多すぎます · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIFを再生';

  @override
  String get gifSentInside => 'メッセージの中に入れて送信';

  @override
  String get gifOptInTitle => 'GIFをプライベートに検索';

  @override
  String get gifOptInLead => 'GIFの検索にはインターネットが必要なので、使いたくなるまでオフのままです。';

  @override
  String get gifOptInOverTor => 'Tor経由で検索';

  @override
  String get gifOptInThroughKryfo => 'Kryfo経由で検索';

  @override
  String get gifOptInAsksForYou => 'KryfoのサーバーがあなたのかわりにGIFサービスに問い合わせます。GIFサービスにあなたが見えることはなく、サーバーは検索内容の記録を残しません。';

  @override
  String get gifOptInAsksForYouFast => 'KryfoのサーバーがあなたのかわりにGIFサービスに問い合わせるので、GIFサービスにあなたが見えることは決してありません。高速では、検索中のあなたのIPアドレスが私たちのサーバーに見えますが、それも検索内容も記録しません。';

  @override
  String get gifOptInLikeAPhoto => 'GIFは写真と同じく暗号化されて届きます。相手のスマホは何も取得しません。';

  @override
  String get gifOptInOffWhenever => 'いつでもオフにできます';

  @override
  String get gifOptInWhereToTurnOff => '設定、プライバシー、GIF検索。スマホにあるGIFは、これがなくてもいつでも使えます。';

  @override
  String get gifOptInWhereToTurnOffDesk => '設定、プライバシー、GIF検索。パソコンにあるGIFは、これがなくてもいつでも使えます。';

  @override
  String get gifTurnOn => 'GIF検索をオンにする';

  @override
  String get gifNotNow => '後で';

  @override
  String gifAskOverTor(String brand) {
    return 'GIF検索はTor経由でKryfoのサーバーを通ります。$brandにあなたが見えることは決してありません。オンにしますか？';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'GIF検索はKryfoのサーバーに直接届き、高速ではサーバーにあなたのIPアドレスが見えます。$brandにあなたが見えることは決してありません。オンにしますか？';
  }

  @override
  String get gifAskTurnOn => 'オンにする';

  @override
  String get gifSearchOff => 'GIF検索はオフです';

  @override
  String get gifSavedOnPhone => 'スマホに保存したGIFは*このスマホ*にあります。';

  @override
  String get gifSavedOnPhoneDesk => 'パソコンに保存したGIFは*このパソコン*にあります。';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'このスマホ';

  @override
  String get gifPhoneTabDesk => 'このパソコン';

  @override
  String get gifSearchHint => 'GIFを検索';

  @override
  String get gifClear => '検索をクリア';

  @override
  String get gifServiceNeverSeesYou => 'GIFサービスにあなたが見えることは決してありません';

  @override
  String get gifTrending => 'トレンド';

  @override
  String get gifOffline => 'Torはまだ接続中です。接続するとGIFが表示されます。';

  @override
  String get gifBusy => '今は検索が多すぎます。少ししてからもう一度お試しください。';

  @override
  String get gifUnreachable => 'KryfoのGIFサービスに接続できませんでした。';

  @override
  String get gifNothingFound => 'GIFが見つかりません。別の言葉でお試しください。';

  @override
  String get gifCouldNotLoadMore => 'これ以上読み込めませんでした';

  @override
  String get gifLoading => 'GIFを読み込み中';

  @override
  String get gifCouldNotGet => 'そのGIFを取得できませんでした。もう一度お試しください。';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Kryfo経由で検索するので、$brandにあなたが見えることは決してありません。';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'このスマホに保存したGIFです。オンラインには何も出ません。';

  @override
  String get gifPhoneLineDesk => 'このパソコンに保存したGIFです。オンラインには何も出ません。';

  @override
  String get gifPhoneChoose => 'GIFを選ぶ';

  @override
  String get settingsGifSearch => 'GIF検索';

  @override
  String get settingsGifSearchHint => 'オンにするまではオフです。Kryfoのサーバーがかわりに検索するので、GIFサービスにあなたが見えることは決してありません。';

  @override
  String get shareChooseChat => 'チャットを選ぶ';

  @override
  String get shareNoChats => 'まだチャットはありません';

  @override
  String get shareNoOne => '共有できる相手がいません';

  @override
  String get shareCheckPhoto => 'この写真を確認';

  @override
  String get shareCheckVideo => 'この動画を確認';

  @override
  String get shareSendCleanLine => '先に隠れた情報を取り除きます';

  @override
  String get shareCheckLine => '何が入っているか、このスマホの中で確認';

  @override
  String shareFileOverLimit(String max) {
    return 'ファイルは$maxまでです。このファイルはそれより大きいです。';
  }

  @override
  String get shareSendFile => 'このファイルを送信しますか？';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'この$count件のファイルを送信しますか？',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'この写真は$sizeあります。Kryfoが準備できる写真は$maxまでです。';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'この写真は小さくしても$sizeあります。このチャットのファイルは$maxまでです。';
  }

  @override
  String get valveStillConnecting => 'まだ接続中です… 接続が戻るとすぐにメッセージが送信されます。';

  @override
  String get valveCouldNotReconnect => 'Kryfoは再接続できませんでした。再起動すれば直り、メッセージも残ります。';

  @override
  String get valveRestartKryfo => 'Kryfoを再起動';

  @override
  String get updateAvailable => 'アップデートがあります';

  @override
  String updateReady(String version) {
    return 'Kryfo $versionをダウンロードできます';
  }

  @override
  String get settingsCheckForUpdates => 'アップデートを確認';

  @override
  String get settingsCheckForUpdatesHint => '1日1回、Tor経由で。kryfo.appに最新のバージョンを尋ねるだけで、あなたについては何も送りません。';

  @override
  String get settingsCheckNow => '今すぐ確認';

  @override
  String get settingsCheckNowBusy => '確認中…';

  @override
  String get updateOpenPage => 'ダウンロードページを開く';

  @override
  String get updateNewest => '最新のKryfoを使っています';

  @override
  String get updateCouldNotCheck => '確認できませんでした。後でもう一度お試しください。';

  @override
  String get voiceDisguiseHere => 'ここでボイスチェンジを使う';

  @override
  String get chatBlockScreenshots => 'スクリーンショットをブロック';

  @override
  String get chatShotsWhenTheyUpdate => '相手がスマホで最新のKryfoを使うと利用できます';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Android版のKryfoで利用できます';

  @override
  String get chatShotsBothPhones => 'Kryfoは両方のスマホで、このチャットのスクリーンショットと画面録画、お互いのメッセージのコピー・転送・保存をブロックします。';

  @override
  String get chatShotsBlocksBoth => '両方のスマホで、スクリーンショットと画面録画、お互いのメッセージのコピー・転送・保存をブロックします。';

  @override
  String get chatShotsBlockedHere => 'このチャットではKryfoがスクリーンショットをブロックしています';

  @override
  String get chatShotsMenuNote => 'このチャットでは、相手のメッセージのコピー・転送・保存はオフです';

  @override
  String get chatShotsKeptOpen => 'このチャットでは、相手のファイルを他のアプリで開くことはオフです';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件一致 · チャットを開いて確認',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'スクリーンショットをブロックしているチャットから保存 · チャットを開いて確認';

  @override
  String get roomShotsMenuNote => 'このルームでは、他の人のメッセージのコピー・転送・保存はオフです';

  @override
  String get roomShotsKeptOpen => 'このルームでは、他の人のファイルを他のアプリで開くことはオフです';

  @override
  String get chatShotsYouTurnedOn => 'スクリーンショットのブロックをオンにしました。お互いのメッセージのコピー・転送・保存もオフになります。';

  @override
  String get chatShotsYouTurnedOff => 'スクリーンショットのブロックをオフにしました';

  @override
  String get chatNowPostQuantum => 'このチャットのメッセージは耐量子暗号を使うようになりました';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$nameがスクリーンショットのブロックをオンにしました。お互いのメッセージのコピー・転送・保存もオフになります。';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$nameがスクリーンショットのブロックをオフにしました';
  }

  @override
  String get roomShotsBlocked => 'Kryfoはこのルームにいる全員のスマホで、このルームのスクリーンショットと画面録画、お互いのメッセージのコピー・転送・保存をブロックします。';

  @override
  String get roomShotsBlockedDesk => 'このルームでは、お互いのメッセージのコピー・転送・保存はオフです。Android版のKryfoでは、スクリーンショットと画面録画もブロックします。';

  @override
  String get roomShotsAlwaysOn => 'ルームでは常にオン、全員のスマホで';

  @override
  String get roomShotsAlwaysOnDesk => 'ルームでは常にオン、Android版のKryfoで';

  @override
  String get homeShotsPerChat => 'スクリーンショットのブロックはチャットごとになりました。';

  @override
  String get homeShotsTurnOnForAll => 'すべてのチャットでオンにしますか？';

  @override
  String get homeShotsTurnOn => 'すべてオンにする';

  @override
  String get homeShotsLeaveOff => 'オフのままにする';

  @override
  String get homeShotsTheySeeIt => 'Kryfoは相手のスマホでもブロックし、お互いのメッセージのコピー・転送・保存もオフになります。あなたがオンにしたことは相手に表示されます。';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfoは$countString件のチャットでスクリーンショットをブロックしています',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'このチャットではボイスチェンジがオンです';

  @override
  String get voiceSlideUpToLock => '上にスライドしてロック';

  @override
  String get voiceStopRecording => '録音を停止';

  @override
  String get voiceDeleteNote => 'ボイスメッセージを削除';

  @override
  String get voiceDisguised => 'ボイスチェンジ済み';

  @override
  String get voiceYourVoice => '元の声';

  @override
  String get voiceDisguiseThisNote => 'このメッセージをボイスチェンジ';

  @override
  String get voiceNotDisguised => 'このボイスメッセージはボイスチェンジできなかったため、送信していません';

  @override
  String get voiceNoRoom => 'このスマホの空き容量が足りません。空き容量を増やしてもう一度お試しください。';

  @override
  String get voiceNoRoomDesk => 'このパソコンの空き容量が足りません。空き容量を増やしてもう一度お試しください。';

  @override
  String get voiceNoRoomNotSent => 'ボイスチェンジに必要な空き容量が足りなかったため、送信していません';

  @override
  String get voiceDisguising => 'ボイスチェンジ中';

  @override
  String get voiceLockedNotSent => 'ボイスメッセージが送信される前にKryfoがロックされたため、送信していません';

  @override
  String get voiceNotSent => 'ボイスメッセージは送信されませんでした';

  @override
  String get settingsDisguiseByDefault => '最初からボイスチェンジを使う';

  @override
  String get settingsDisguiseByDefaultHint => 'チャットごとにメニューから変更できます';

  @override
  String get fileInstallerLine => 'これはアプリのインストーラーです。信頼できる人からのアプリだけをインストールしてください。';

  @override
  String get fileAppInstaller => 'アプリのインストーラー';

  @override
  String get fileSaveToDevice => '端末に保存';

  @override
  String get fileOpenHint => '別のアプリで開きます';

  @override
  String get fileSaved => '保存しました';

  @override
  String fileSavedIn(String place) {
    return '$placeに保存しました';
  }

  @override
  String get fileSavedUnchecked => '保存しましたが、Kryfoはコピーを確認できませんでした';

  @override
  String get fileNotSaved => 'ファイルを保存できませんでした';

  @override
  String get fileNotSavedNoSpace => '保存できません: 保存先の空き容量が足りません';

  @override
  String fileTooBig(String size, String max) {
    return 'このファイルは$sizeあります。ファイルは$maxまでです。';
  }

  @override
  String get fileGoesAsItIs => 'このファイルはそのままの状態で送られます。Kryfoがクリーンにできるのは、写真、動画、PDF、Office、OpenDocumentのファイル、音声です。';

  @override
  String get fileSomeGoAsTheyAre => '写真、動画、文書、音声はクリーンにします。その他のファイルはそのまま送られます。';

  @override
  String get voiceStoppedAtLimit => 'ボイスメッセージは30分で止まります。聞いてから送信してください。';

  @override
  String get gettingMessagesHelperBody => 'ヘルパーのサーバーには、あなたのIPアドレスとメッセージが届く時刻が見えます。\n内容は決して見えません。すぐに届き、軽い方法です。';

  @override
  String get gettingMessagesHelperUseOnion => 'プライベートに切り替える';

  @override
  String get gettingMessagesHelperSetUp => '設定';

  @override
  String get gettingMessagesHelperNote => '偽の起動を混ぜているので、本物のメッセージがいつ届いたか、ヘルパーのサーバーには分かりにくくなります。自分で用意したヘルパーサーバーは、そのアドレスが私たちのリレーに伝わります。非表示のチャット、最初のいくつかより後のルーム、そして時々、およそ5か月に1か月は普通の連絡先も、Kryfoが15分ごとに続けている定期確認を待ちます。';

  @override
  String get gettingMessagesHelperOnionOnly => 'プライベートが必要です';

  @override
  String get gettingMessagesHelperChecking => '確認中…';

  @override
  String get gettingMessagesHelperRelayNotYet => '私たちのリレーはまだ対応していません';

  @override
  String get helperSheetNeedTitle => 'ヘルパーアプリが必要です';

  @override
  String get helperSheetNeedLine => 'ヘルパーアプリは、すべてのアプリのために軽い接続を1つ保ち、何か届いたらKryfoを起こします。UnifiedPushのヘルパーならどれでも使えます。まずはntfyがおすすめです。';

  @override
  String get helperSheetGetNtfy => 'ntfyを入手';

  @override
  String get helperSheetOtherApps => '他のヘルパーアプリ';

  @override
  String get helperSheetPickTitle => 'ヘルパーアプリを選ぶ';

  @override
  String get helperSheetPickLine => 'Kryfoが頼むのはアプリを起こすことだけです。メッセージがヘルパーを通ることはありません。';

  @override
  String helperSheetSetUp(Object name) {
    return '$nameを設定しました';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$nameから応答がありませんでした。もう一度お試しください。';
  }

  @override
  String get homeHelperGoneTitle => 'ヘルパーアプリがなくなりました';

  @override
  String get homeHelperGoneLine => '別の方法を選ぶまで、Kryfoは15分ごとに確認します。';

  @override
  String get homeHelperGoneChoose => '別の方法を選ぶ';

  @override
  String get homeHelperRelayTitle => 'リレーがKryfoを起こさなくなりました';

  @override
  String get gettingMessagesHelperRefused => '私たちのリレーは今、このスマホの登録の一部を受け付けていません。それらのチャットは15分ごとの定期確認で届き、Kryfoは試し続けます。別のヘルパーアプリやサーバーを選ぶと解決することもあります。';

  @override
  String albumLabel(Object count) {
    return 'アルバム、$count件';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at/$total';
  }

  @override
  String albumMore(Object count) {
    return '他$count件';
  }

  @override
  String get albumOnItsWay => '送信中';

  @override
  String get albumQuoted => 'アルバム';

  @override
  String get albumUnsendTitle => 'このアルバムの送信を取り消しますか？';

  @override
  String get mediaSendAddMore => '追加';

  @override
  String get mediaSendRemove => '外す';

  @override
  String get mediaSendProtect => 'スクリーンショットから保護';

  @override
  String get mediaSendProtectedOn => '保護中 · スクリーンショットはブロックされます';

  @override
  String mediaSendUpTo(Object count) {
    return '一度に$count件まで';
  }

  @override
  String get mediaSendVideo => '動画を送信';

  @override
  String get requestSenderMediaLater => '2人の安全のため、写真とファイルは相手に承認されてから使えるようになります。';

  @override
  String get requestReceiverMediaLater => 'あなたの安全のため、写真とファイルは相手を承認してから使えるようになります。';

  @override
  String get groupEndedYou => 'このグループを終了しました';

  @override
  String groupEndedBy(Object name) {
    return '$nameがこのグループを終了しました';
  }

  @override
  String get groupEndedBar => 'このグループは終了しました';

  @override
  String get groupInfoEndGroup => 'グループを終了';

  @override
  String get groupInfoEndThisGroup => '全員に対してこのグループを終了しますか？';

  @override
  String get groupInfoEndGroupLine => '全員に対して削除されます。メッセージとメディアは、更新済みのメンバー全員のスマホから削除されます。';

  @override
  String get groupInfoEndGroupLineDesk => '全員に対して削除されます。メッセージとメディアは、更新済みのメンバー全員の端末から削除されます。';

  @override
  String get groupInfoDeleteGroup => 'グループを削除';

  @override
  String get groupInfoDeleteThisGroup => 'このグループを削除しますか？';

  @override
  String get groupInfoDeleteGroupLine => '終了したグループがチャットの一覧から消えます。';

  @override
  String get groupEndedOldNotice => 'このグループを終了したので、もう誰もここに送信できません。終了したことを見るにはKryfoを更新してください。';

  @override
  String get groupInfoEndGroupDetail => 'Kryfoは、更新済みのメンバー全員のスマホからグループを削除します。';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfoは、更新済みのメンバー全員の端末からグループを削除します。';

  @override
  String get translateAction => '翻訳';

  @override
  String get translateShowOriginal => '原文を表示';

  @override
  String translateBarTo(Object language) {
    return '$languageに翻訳';
  }

  @override
  String get translateBarMore => '翻訳のオプション';

  @override
  String translateBarNever(Object language) {
    return '$languageは今後翻訳を提案しない';
  }

  @override
  String get translateBarHide => 'このチャットでは隠す';

  @override
  String get translateWorking => '翻訳中…';

  @override
  String get translateFailed => '翻訳できませんでした';

  @override
  String translateNotAvailable(String language) {
    return '$languageの翻訳はまだ利用できません';
  }

  @override
  String translateFrom(Object language) {
    return '$languageから翻訳';
  }

  @override
  String get translateViaEnglish => '英語経由で翻訳';

  @override
  String get translateLangZh => '中国語';

  @override
  String translatePackTitle(Object language) {
    return 'このスマホで$languageを翻訳';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'このパソコンで$languageを翻訳';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'メッセージはこのスマホの中で翻訳され、外には出ません。そのためには約$sizeの$languageの言語パックを、Tor経由で1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'メッセージはこのパソコンの中で翻訳され、外には出ません。そのためには約$sizeの$languageの言語パックを、Tor経由で1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'メッセージはこのスマホの中で翻訳され、外には出ません。そのためには約$sizeの$languageの言語パックを、私たちのサーバーから1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'メッセージはこのパソコンの中で翻訳され、外には出ません。そのためには約$sizeの$languageの言語パックを、私たちのサーバーから1回ダウンロードする必要があります。';
  }

  @override
  String get translatePackNoLib => 'このスマホでは翻訳を使えません。';

  @override
  String get translatePackNoLibDesk => 'このパソコンでは翻訳を使えません。';

  @override
  String translateDownload(Object size) {
    return 'ダウンロード · 約$size';
  }

  @override
  String get translateDownloadAnyway => 'それでも今すぐダウンロード';

  @override
  String get translateResume => 'ダウンロードを再開';

  @override
  String translateProgress(Object done, Object total) {
    return '$done / $total';
  }

  @override
  String get translateFinishing => 'ファイルを確認中…';

  @override
  String translateInstalled(Object size) {
    return 'このスマホにあります · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'このパソコンにあります · $size';
  }

  @override
  String get translateNeedsWifi => '「Wi-Fiのみ」がオンですが、このスマホはWi-Fiにつながっていません。';

  @override
  String get translateNeedsWifiDesk => '「Wi-Fiのみ」がオンですが、このパソコンはWi-Fiにつながっていません。';

  @override
  String get translateFailNoTor => 'Torがまだ接続されていません。接続してからもう一度お試しください。';

  @override
  String get translateFailNetwork => 'ダウンロードが止まりました。もう一度試すと、止まったところから続きます。';

  @override
  String get translateFailBadFile => 'Kryfoの想定と合わないファイルがあったため、破棄しました。もう一度お試しください。';

  @override
  String get translateFailNoEngine => 'このスマホでは言語パックをダウンロードできません。';

  @override
  String get translateFailNoEngineDesk => 'このパソコンでは言語パックをダウンロードできません。';

  @override
  String translatePaused(Object size) {
    return '一時停止 · ここまで$size';
  }

  @override
  String get translateSettingsTitle => '翻訳';

  @override
  String get translateSettingsRow => 'メッセージを翻訳';

  @override
  String get translateSettingsHint => 'このスマホの中で、サーバーは使いません';

  @override
  String get translateSettingsHintDesk => 'このパソコンの中で、サーバーは使いません';

  @override
  String get translatePacksSection => '言語パック';

  @override
  String translateNotDownloaded(Object size) {
    return '未ダウンロード · 約$size';
  }

  @override
  String get translateDownloading => 'Tor経由でダウンロード中';

  @override
  String get translateDownloadingFast => 'ダウンロード中...';

  @override
  String get translateLanguagesSection => '言語';

  @override
  String get translateMyLanguages => '読める言語';

  @override
  String get translateMyLanguagesHint => 'これらの言語のメッセージには翻訳を提案しません。';

  @override
  String get translateInto => '翻訳先';

  @override
  String get translateAppLanguage => 'アプリの言語';

  @override
  String get translateBehaviourSection => 'ダウンロードとチャット';

  @override
  String get translateAutoDefault => 'チャットを自動で翻訳';

  @override
  String get translateAutoDefaultHint => '個別に設定していないチャットが対象です。チャットごとにオン・オフできます。';

  @override
  String get translateWifiOnly => 'パックはWi-Fiのときだけダウンロード';

  @override
  String get translatePrivacyTitle => 'プライバシーが守られるもの';

  @override
  String get translatePrivacyNote => '翻訳はこのスマホの中で行われます。翻訳のためにメッセージがどこかへ送られることはありません。パックをダウンロードすると、配信元にはどのパックかが分かります。Tor経由で届くので、配信元には誰が求めたかは分かりません。';

  @override
  String get translatePrivacyNoteDesk => '翻訳はこのパソコンの中で行われます。翻訳のためにメッセージがどこかへ送られることはありません。パックをダウンロードすると、配信元にはどのパックかが分かります。Tor経由で届くので、配信元には誰が求めたかは分かりません。';

  @override
  String get translatePrivacyNoteFast => '翻訳はこのスマホの中で行われます。翻訳のためにメッセージがどこかへ送られることはありません。パックをダウンロードすると、配信元にはどのパックかが分かります。高速では、私たちのサーバーから直接届きます。どのパックかは分かりますが、記録は残しません。';

  @override
  String get translatePrivacyNoteFastDesk => '翻訳はこのパソコンの中で行われます。翻訳のためにメッセージがどこかへ送られることはありません。パックをダウンロードすると、配信元にはどのパックかが分かります。高速では、私たちのサーバーから直接届きます。どのパックかは分かりますが、記録は残しません。';

  @override
  String get translateAutoInChat => '自動で翻訳';

  @override
  String get translateAutoInChatHint => '他の言語のメッセージは翻訳して表示します。原文はタップ1回で見られます。';

  @override
  String get translateAlwaysChat => 'このチャットは常に翻訳';

  @override
  String translateNeverDone(Object language) {
    return '$languageのメッセージはそのまま表示します';
  }

  @override
  String get translateUndo => '元に戻す';

  @override
  String get translateNeverSection => '提案しない言語';

  @override
  String get translateOfferAllAgain => 'すべてまた提案する';

  @override
  String get translateOfferAgain => 'また提案する';

  @override
  String get translateOnHint => '他の言語のメッセージの下に提案します';

  @override
  String get translatePrivacyKept => '翻訳はチャットと一緒に、このスマホに暗号化して保存され、チャットと一緒に削除されます。';

  @override
  String get translatePrivacyKeptDesk => '翻訳はチャットと一緒に、このパソコンに暗号化して保存され、チャットと一緒に削除されます。';

  @override
  String get translateOffDeletes => 'オフにすると、保存した翻訳は削除されます。';

  @override
  String get bridgesNoneUntilOnion => 'Onionをオンにするまでなし';

  @override
  String get bridgesRelayThisNetworkSees => '高速はTorがブロックされている場所でもつながりますが、このネットワークにはあなたがKryfoに接続していることが見えます。';

  @override
  String get settingsLicences => 'ライセンス';

  @override
  String get settingsLicencesValue => 'Kryfoを支えるもの';

  @override
  String get licencesKryfoLine => 'Kryfoは、GNU一般公衆利用許諾書バージョン3以降で提供される自由ソフトウェアです。誰でもコードを読み、変更し、共有できます。';

  @override
  String get licencesSourceCode => 'ソースコード';

  @override
  String get licencesSignalTitle => 'Signalプロトコル';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfoには、Signalが作ったlibsignal $versionが、GNU Affero一般公衆利用許諾書バージョン3のもとで含まれています。ソースコードはgithub.com/signalapp/libsignalと、Kryfoの各リリースの横にあります。';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0の全文';

  @override
  String get licencesSignalSource => 'libsignalのソースコード';

  @override
  String get licencesParts => 'オープンソースの部品';

  @override
  String get licencesInSignal => 'Signalライブラリ内';

  @override
  String get licencesInApp => 'アプリ内';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString個の部品',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0の全文';

  @override
  String get licencesInEngine => 'ネットワークエンジン内';

  @override
  String get licencesLoadFailed => '読み込めませんでした';

  @override
  String get licencesInVoice => '音声の文字起こし内';

  @override
  String get licencesInTranslation => 'メッセージの翻訳内';

  @override
  String get settingsCopyLinkHint => 'リンクをコピー';

  @override
  String get motionNoRelayYet => 'リレーなし';

  @override
  String get motionTheRouteIsUp => '経路ができました';

  @override
  String get motionMessagesGoOnceARelay => 'この経路でリレーが応答すれば、すぐにメッセージが送信されます。';

  @override
  String get motionOffline => 'オフライン';

  @override
  String get motionNoNetwork => 'ネットワークなし';

  @override
  String get motionTorPicksUpAgain => 'ネットワークがないと何も送れません。ネットワークが戻ればTorは再開します。';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件が待機中 · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'アイコンと通知';

  @override
  String iconSettingsValue(String icon) {
    return '$icon、シンプルな通知';
  }

  @override
  String get iconSectionTitle => 'アプリのアイコン';

  @override
  String get iconHint => 'ホーム画面とアプリ一覧に、Kryfoの代わりにこのアイコンと名前が表示されます。';

  @override
  String get iconHintKryfo => 'ホーム画面とアプリ一覧用に、ありふれたアイコンと名前を選んでください。';

  @override
  String get iconWhatChanges => '変わること';

  @override
  String iconConfirmTitle(String name) {
    return 'アイコンを$nameに変えますか？';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfoは閉じてからまた開きます。ホーム画面からアイコンが消えたら、アプリ一覧で$nameを探してもう一度置いてください。';
  }

  @override
  String get iconConfirmButton => 'アイコンを変更';

  @override
  String get iconNoPinLine => 'タップした人には誰でもKryfoが見えます。アプリのPINを設定すれば、代わりにPINの入力画面が表示されます。';

  @override
  String get iconSetPin => 'PINを設定';

  @override
  String iconChanged(String name) {
    return 'アイコンを$nameに変えました';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'ホーム画面には$nameと表示されます';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name、アプリのアイコン';
  }

  @override
  String get notifShowAll => '名前とメッセージ';

  @override
  String get notifShowNew => '「新着メッセージ」のみ';

  @override
  String get notifShowPlain => 'シンプル';

  @override
  String get notifPlainHint => '名前もメッセージもKryfoの色もなし。目立たないアイコンと1行だけ。';

  @override
  String get notifPlainLine => '新しいお知らせがあります';

  @override
  String get notifPlainChannel => 'お知らせ';

  @override
  String get notifHeaderLimit => '各通知の一番上には、それでもKryfoと表示されます。Androidではアプリがそれを変えられません。';

  @override
  String get gettingMessagesWhatShows => '通知に表示する内容';

  @override
  String get iconSheetChangesTitle => '変わること';

  @override
  String get iconSheetChanges => 'ホーム画面とアプリ一覧、共有メニュー、アプリの切り替え画面でのアイコンと名前。シンプルを選ぶと、通知に表示する内容も。';

  @override
  String get iconSheetStaysTitle => 'Kryfoのままのもの';

  @override
  String get iconSheetStays => '各通知の一番上の行、スマホの設定と電池のページ、アプリストア、そして誰かが開いたときのKryfo自体。';

  @override
  String get iconSheetGlance => 'ホーム画面をちらっと見られる程度なら大丈夫です。スマホの設定まで調べる人からは、Kryfoを隠せません。';

  @override
  String get iconSheetPrivateSpace => 'スマホ自体にアプリを隠す方法があるかもしれません。設定の「プライベートスペース」です。';

  @override
  String get iconSheetSecureFolder => 'スマホ自体にアプリを隠す方法があるかもしれません。設定の「セキュリティフォルダ」です。';

  @override
  String get iconSheetXiaomi => 'スマホ自体にアプリを隠す方法があるかもしれません。設定の「アプリを非表示」です。';

  @override
  String get androidIconNotes => 'メモ';

  @override
  String get androidIconWeather => '天気';

  @override
  String get androidIconTasks => 'タスク';

  @override
  String get androidIconNews => 'ニュース';

  @override
  String get androidServiceTitlePlain => '実行中';

  @override
  String get lockStateUnlockPlain => 'ロック解除';

  @override
  String get iconSheetSaves => 'ありふれたアイコンを使っている間、新しい写真、動画、ファイルはありふれた名前でスマホのいつものフォルダに保存されます。前に保存したものはそのままです。';

  @override
  String get deliveryModeGooglePush => 'Googleプッシュ';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => '新しいメッセージがこのスマホにどう届くか、どんな音で、何を表示するか。いつでも変更できます。';

  @override
  String get notificationsLeadDesk => '新しいメッセージがこのパソコンにどう届くか、どんな音で、何を表示するか。いつでも変更できます。';

  @override
  String get notificationsHowTheyReachYou => 'メッセージの届き方';

  @override
  String get notificationsRecommended => 'おすすめ';

  @override
  String get notificationsGoogleBody => 'Googleには、スマホがいつ起こされたかが見えます。\n誰が書いたか、何を話したかは決して見えません。\nすぐに届き、電池にもやさしい方法です。';

  @override
  String get notificationsGoogleOnFast => '高速では、スマホを起こす間、私たちのサーバーにあなたのIPが見えますが、決して保存しません。';

  @override
  String get notificationsGoogleStarting => 'オンにしています…';

  @override
  String get notificationsGoogleNoStart => 'Googleプッシュを開始できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get notificationsGoogleNote => '偽の起動を混ぜているので、本物のメッセージがいつ届いたか、Googleには分かりにくくなります。私たちのリレーが保存するのは、互いに結び付けられないアドレスだけです。プッシュサービスは私たちの2台目のサーバーで動いています。2台のサーバーを合わせればそれらを結び付けられ、Googleの協力があればあなたのGoogleアカウントとも結び付けられます。1台を押収するだけでは足りませんが、両方とも私たちが運営しているので、私たちにはできます。それが気になる場合は、別の方法を選んでください。非表示のチャット、最初のいくつかより後のルーム、そして時々、およそ5か月に1か月は普通の連絡先も、Kryfoが15分ごとに続けている定期確認を待ちます。';

  @override
  String get notificationsGoogleRefused => '私たちのリレーは今、このスマホの登録の一部を受け付けていません。それらのチャットは15分ごとの定期確認で届き、Kryfoは試し続けます。';

  @override
  String get notificationsSoundAndVibration => '音とバイブレーション';

  @override
  String get notificationsSoundHint => 'Android自体の設定で変更します';

  @override
  String get notificationsEachShows => '各通知に表示する内容';

  @override
  String get notificationsBatteryTips => '電池のヒント';

  @override
  String get notificationsBatteryAllowed => '許可済み';

  @override
  String get notificationsBatteryNotYet => '未許可';

  @override
  String get notificationsMakerSwitch => 'スマホのメーカーのスイッチ';

  @override
  String get onboardingHowYourMessages => 'メッセージの*届け方*。';

  @override
  String get onboardingRouteLead => '設定でいつでも変更できます。';

  @override
  String get onboardingRoutePrivateCost => 'Tor経由。メッセージ1件に数秒かかります。';

  @override
  String get onboardingRoutePrivateGain => '誰にもあなたのIPアドレスは分かりません。私たちのサーバーにも。';

  @override
  String get onboardingRouteFastCost => '接続中は、私たちのサーバーにあなたのIPアドレスが見えます。\nあなたのネットワークには、Kryfoを使っていることが見えます。';

  @override
  String get onboardingRouteFastGain => 'Torを通らないので、速く、電池にもやさしい。';

  @override
  String get onboardingRouteBlockedLead => 'KryfoはTorのまま、必要ならブリッジを通ります。\n必要なら高速は設定にあります。';

  @override
  String get onboardingRouteBlockedGain => 'ブロックを避ける道を自分で見つけます。';

  @override
  String get onboardingDeliveryHeadline => 'メッセージが*届く*タイミング。';

  @override
  String get onboardingDeliveryLead => '「通知」でいつでも変更できます。';

  @override
  String get homeGoogleTitle => 'Googleプッシュが使えます';

  @override
  String get homeGoogleLine => 'すぐに届き、電池にもやさしい方法です。Googleには、スマホがいつ起こされたかは見えますが、誰が書いたか、何を話したかは決して見えません。';

  @override
  String get homeGoogleUse => '使う';

  @override
  String get homeGoogleOn => 'Googleプッシュがオンです';

  @override
  String get homeGoogleGoneTitle => 'Googleプッシュは使えません';

  @override
  String get appNotificationsLink => '通知 →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Googleプッシュ $got · 優先度低下 $low';
  }

  @override
  String get passFieldLabel => 'パスフレーズ';

  @override
  String get padUseLetters => '文字を使う';

  @override
  String get padUseDigits => '数字を使う';

  @override
  String get passWeak => '弱い';

  @override
  String get passFair => '普通';

  @override
  String get passStrong => '強い';

  @override
  String passStrengthIs(Object level) {
    return '強度: $level';
  }

  @override
  String get lockKeyBusy => 'スマホのセキュリティチップが処理中です。少ししてからもう一度お試しください。';

  @override
  String get lockKeyLocked => 'スマホ自体のPINで一度ロックを解除してから、もう一度お試しください。';

  @override
  String get lockKeyWaiting => 'スマホのセキュリティチップで確認中です';

  @override
  String get lockKeyLost => 'このスマホはPINを確認する鍵を失ったため、開けないPINがあるかもしれません。Kryfoをリセットしてバックアップを復元できます。';

  @override
  String get lockKeyReset => 'Kryfoをリセット';

  @override
  String get lockKeyResetTitle => 'Kryfoをリセットしますか？';

  @override
  String get lockKeyResetLine => 'このスマホのKryfoの中身はすべて削除され、Kryfoは閉じます。その後バックアップを復元できます。非表示のチャットが戻るのは、それを開いていたときに作ったバックアップからだけです。';

  @override
  String get lockKeyResetSureTitle => '元に戻せません';

  @override
  String get lockKeyResetSureLine => 'このスマホのKryfoのチャット、鍵、設定はすべて今すぐ消えます。';

  @override
  String get lockKeyResetSure => 'すべて削除';

  @override
  String get flowVaultPassLine => '12文字以上。スマホのキーボードには入力した内容が見えるので、単語を学習したり同期したりしないキーボードを使ってください。';

  @override
  String get flowVaultPassLineDesk => '12文字以上。他では使っていないものを選んでください。';

  @override
  String get flowVaultPassAgain => '同じパスフレーズをもう一度';

  @override
  String get cardTitle => 'セキュリティ更新を完了';

  @override
  String get cardLine => '他のPINも使っている場合は、ここでそれぞれ1回入力してください。';

  @override
  String get cardType => 'PINを入力';

  @override
  String get cardAnswer => '完了しました。別のPINを入力するか、終わったら「完了」をタップしてください。';

  @override
  String get keyLine => 'あなたのPINはこのスマホでしか使えません。スマホがPINを確認する鍵を失った場合は、Kryfoをリセットしてバックアップを復元する必要があります。非表示のチャットが戻るのは、それを開いていたときに作ったバックアップからだけです。';

  @override
  String get keyLineUnlocked => 'あなたのPINはこのスマホでしか使えず、スマホのロックが解除されている間しか使えません。スマホがPINを確認する鍵を失った場合は、Kryfoをリセットしてバックアップを復元する必要があります。非表示のチャットが戻るのは、それを開いていたときに作ったバックアップからだけです。';

  @override
  String get keyLineScreenLock => 'スマホがロックされているときもこの保護が働くように、スマホに画面ロックを設定してください。';

  @override
  String get fileServerTryLater => 'ファイルサーバーが今いっぱいです。少し後でもう一度お試しください。';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'このファイルは$sizeあります。全員がKryfoを更新するまで、このチャットのファイルは$maxまでです。';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return '全員がKryfoを更新するまで、このチャットのファイルは$maxまでです。このファイルはそれより大きいです。';
  }

  @override
  String get fileDayLimit => '今日は大きなファイルをたくさん送りました。明日もう一度お試しください。';

  @override
  String get groupShotsBlocksAll => 'このグループの全員のスマホで、スクリーンショットと画面録画、お互いのメッセージのコピー・転送・保存をブロックします。';

  @override
  String get groupShotsBlocksAllDesk => 'ここでは、お互いのメッセージのコピー・転送・保存をオフにします。Android版のKryfoでは、スクリーンショットと画面録画もブロックします。';

  @override
  String get groupShotsStartsWhenAll => 'ここにいる全員の端末でスクリーンショットをブロックできるようになるのを待っています';

  @override
  String get groupShotsOnForAll => 'ここにいる全員に対してオン';

  @override
  String get groupShotsOnForAllDesk => 'Android版のKryfoでオン';

  @override
  String get groupShotsOffAdminOnly => 'オフ。変更できるのは管理者だけです';

  @override
  String get groupShotsWaitAdminOnly => 'ここにいる全員の端末でスクリーンショットをブロックできるようになるのを待っています。変更できるのは管理者だけです';

  @override
  String get groupShotsOnAdminOnly => 'ここにいる全員に対してオン。変更できるのは管理者だけです';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Android版のKryfoでオン。変更できるのは管理者だけです';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString人を待っています',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'まだ対象外';

  @override
  String get groupShotsWaitingHint => 'この人たちの端末でスクリーンショットをブロックできるようになれば、全員が対象になります。グループから外すには、その人をタップしてください。';

  @override
  String get groupShotsNeedsUpdate => '端末でまだスクリーンショットをブロックできないか、それ以降オンラインになっていません';

  @override
  String get groupShotsBlockedByYou => 'あなたがブロック中';

  @override
  String get groupShotsYouTurnedOnWait => 'スクリーンショットのブロックをオンにしました。ここにいる全員の端末でブロックできるようになれば、全員が対象になります。';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$nameがスクリーンショットのブロックをオンにしました。ここにいる全員の端末でブロックできるようになれば、全員が対象になります。';
  }

  @override
  String get groupShotsStarted => 'スクリーンショットのブロックが、ここにいる全員に対してオンになりました。お互いのメッセージのコピー・転送・保存もオフです。';

  @override
  String get groupShotsStartedDesk => 'Android版のKryfoでスクリーンショットのブロックがオンになりました。お互いのメッセージのコピー・転送・保存もオフです。';

  @override
  String get groupShotsPaused => 'ここにいる誰かの端末で、まだスクリーンショットをブロックできません。できるようになれば、また全員が対象になります。';

  @override
  String get groupShotsCantYet => 'まだスクリーンショットをブロックできません';

  @override
  String get groupShotsAddTitle => 'それでも追加しますか？';

  @override
  String get groupShotsAddPauses => 'この人たちの端末でスクリーンショットをブロックできるようになるまで、スクリーンショットのブロックはここにいる全員には適用されません。';

  @override
  String get groupShotsLeaveStays => 'スクリーンショットのブロックはそのままです。';

  @override
  String get groupShotsBlockedHere => 'このグループではKryfoがスクリーンショットをブロックしています';

  @override
  String get groupShotsBlockedHereDesk => 'このグループでは、コピー・転送・保存はオフです';

  @override
  String get groupShotsMenuNote => 'このグループでは、他の人のメッセージのコピー・転送・保存はオフです';

  @override
  String get groupShotsKeptOpen => 'このグループでは、他の人のファイルを他のアプリで開くことはオフです';

  @override
  String get groupShotsOldNotice => 'このグループでスクリーンショットのブロックをオンにしました。あなたのKryfoはまだ対応していないので、更新してください。';

  @override
  String get captureShotTaken => 'スクリーンショットを撮りました。他の誰にも知らされていません。';

  @override
  String get captureRecording => 'この画面は録画されています。他の誰にも知らされていません。';

  @override
  String get settingsDevices => '端末';

  @override
  String get devicesLinkedDevices => 'リンクした端末';

  @override
  String get devicesThisPhoneOnly => 'このスマホのみ';

  @override
  String get devicesThisPhoneOnlyDesk => 'このパソコンのみ';

  @override
  String get devicesNameSeparator => '、';

  @override
  String get devicesThisPhone => 'このスマホ';

  @override
  String get devicesThisPhoneDesk => 'このパソコン';

  @override
  String get devicesOnlyThisPhone => 'デバイスのリンクと削除ができるのはこのスマホだけです';

  @override
  String get devicesOnlyThisPhoneDesk => 'デバイスのリンクと削除ができるのはこのパソコンだけです';

  @override
  String devicesLinkedOn(Object date) {
    return '$dateにリンク';
  }

  @override
  String get devicesUsedToday => '今日使用';

  @override
  String get devicesUsedThisWeek => '今週使用';

  @override
  String get devicesUsedThisMonth => '今月使用';

  @override
  String get devicesNotUsedYet => '未使用';

  @override
  String get devicesUnlinksToday => '今日開かないとリンクが解除されます';

  @override
  String get devicesUnlinksTomorrow => '開かないと明日リンクが解除されます';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString日以内に開かないとリンクが解除されます',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'パソコンでKryfoを使う';

  @override
  String get devicesEmptyLine => 'パソコンをリンクすると、そこでメッセージを読んだり送ったりできます。';

  @override
  String get devicesContactsSeeNothing => '連絡先のアプリには、あなたのデバイスは表示されません。';

  @override
  String get devicesUnusedRule => '30日間開かなかったデバイスは自動でリンクが解除され、そのデバイスからチャットが消去されます。';

  @override
  String get devicesFull => 'リンクできるデバイスの枠がいっぱいです。別のデバイスをリンクするには1台削除してください。';

  @override
  String get devicesLinkADevice => 'デバイスをリンク';

  @override
  String get devicesRemoveAll => '他のデバイスをすべて削除';

  @override
  String get devicesRemoveAllTitle => '他のデバイスをすべて削除しますか？';

  @override
  String get devicesRemoveAllLine => '連絡先のアプリに変更が届くと、それらのデバイスには新しいメッセージが届かなくなり、あなたとして送信することもできなくなります。このスマホにはすべて残ります。';

  @override
  String get devicesRemoveAllYes => 'すべて削除';

  @override
  String get devicesRemovedAll => 'このスマホだけになりました';

  @override
  String devicesRemoveTitle(Object name) {
    return '$nameを削除しますか？';
  }

  @override
  String get devicesRemoveLine => '連絡先のアプリに変更が届くと、このデバイスには新しいメッセージが届かなくなり、あなたとして送信することもできなくなります。次にオンラインになったとき、デバイス自身からチャットを消去します。';

  @override
  String get devicesRemove => '削除';

  @override
  String devicesRemoved(Object name) {
    return '$nameを削除しました';
  }

  @override
  String get devicesRename => '名前を変更';

  @override
  String devicesRenameTitle(Object name) {
    return '$nameの名前を変更';
  }

  @override
  String get devicesRenameLine => 'この名前はあなたにしか見えません。連絡先に見えることはありません。';

  @override
  String get devicesNameComputer => 'パソコン';

  @override
  String get devicesDeviceCode => 'デバイスコード';

  @override
  String get devicesDeviceCodeLine => '同じコードがそのデバイスの設定にも表示されます。';

  @override
  String get devicesLinkStep1 => 'パソコンでKryfoを開きます。コードが表示されます。';

  @override
  String get devicesLinkStep2 => 'このスマホでコードをスキャンします。';

  @override
  String get devicesLinkStep3 => '両方の画面に同じ6つの数字が表示されていることを確認します。';

  @override
  String get devicesHistory => '履歴';

  @override
  String get devicesHistoryCopy => 'チャットをコピー';

  @override
  String get devicesHistoryCopyHint => 'メッセージと、過去30日間の写真、動画、ボイスメッセージ。';

  @override
  String get devicesHistoryNone => '連絡先とグループのみ';

  @override
  String get devicesHistoryNoneHint => 'メッセージは含まれずにコピーされます。';

  @override
  String get devicesSkipMedia => '写真と動画を除く';

  @override
  String get devicesSkipMediaHint => 'テキストだけをコピーします。速く、デバイスに残るデータも少なくなります。';

  @override
  String get devicesHiddenStay => '非表示のチャットとダミーはこのスマホに残ります。';

  @override
  String get devicesHiddenStayDesk => '非表示のチャットとダミーはこのパソコンに残ります。';

  @override
  String get devicesScanCode => 'コードをスキャン';

  @override
  String get devicesLinkReaching => 'デバイスに接続中';

  @override
  String get devicesLinkReachingLine => '両方でKryfoを開いたままにしてください。Tor経由だと1分ほどかかることがあります。';

  @override
  String get devicesLinkCompare => '数字は一致していますか？';

  @override
  String get devicesLinkCompareLine => '新しいデバイスにも6つの数字が表示されます。同じ場合にだけリンクしてください。';

  @override
  String get devicesLinkMatch => '一致している';

  @override
  String get devicesLinkNoMatch => '一致しない';

  @override
  String get devicesLinkLinking => 'リンク中';

  @override
  String get devicesLinkLinkingLine => '新しいデバイスを設定しています。両方とも開いたままにしてください。';

  @override
  String get devicesLinkDone => 'デバイスをリンクしました';

  @override
  String get devicesLinkDoneLine => '「リンク済みデバイス」に表示されます。そこで名前の変更や削除ができます。';

  @override
  String get devicesLinkUnreached => 'デバイスに接続できませんでした';

  @override
  String get devicesLinkUnreachedLine => '新しいデバイスでKryfoが開いていてコードが表示されていることを確認して、もう一度お試しください。';

  @override
  String get devicesLinkStopped => '何もリンクされませんでした';

  @override
  String get devicesLinkStoppedLine => '数字が一致する必要があります。新しいコードでやり直してください。';

  @override
  String get devicesLinkInterruptedLine => 'リンクが中断されました。新しいコードでやり直してください。';

  @override
  String get devicesLinkAlreadyLine => 'このパソコンはすでにリンクされています。「リンク済みデバイス」で削除してから、もう一度リンクしてください。';

  @override
  String get scanLinkTitle => 'デバイスのコードをスキャン';

  @override
  String get scanLinkPoint => '新しいデバイスのコードに向けてください';

  @override
  String get scanLinkNotOne => 'リンク用のコードではありません';

  @override
  String get onboardingLinkToMyPhone => 'スマホにリンク';

  @override
  String get joinTitle => 'スマホにリンク';

  @override
  String get joinStep1 => 'スマホでKryfoを開きます。';

  @override
  String get joinStep2 => '「設定」から「リンク済みデバイス」、「デバイスをリンク」の順に進みます。';

  @override
  String get joinStep3 => 'スマホでこのコードをスキャンします。';

  @override
  String get joinWaiting => 'スマホを待っています';

  @override
  String get joinPreparing => 'コードを準備中';

  @override
  String get joinPreparingLine => 'Kryfoが接続しています。このパソコンがオンラインになるとすぐにコードが表示されます。';

  @override
  String get joinPreparingSlow => '初回の起動では、Torの接続に1〜2分かかることがあります。';

  @override
  String get homeLinkedChatsComing => 'チャットはまだスマホから届いている途中です。';

  @override
  String get joinCodeLife => 'コードの有効期限は10分です。';

  @override
  String get joinCompareLine => 'スマホにも6つの数字が表示されます。同じ場合にだけ続けてください。';

  @override
  String get joinLinking => 'スマホにリンク中';

  @override
  String get joinLinkingLine => '完了するまで、スマホでKryfoを開いたままにしてください。';

  @override
  String get joinDone => 'スマホにリンクしました';

  @override
  String get joinDoneLine => '新しいメッセージはこのデバイスにも届きます。アカウントの鍵番号：';

  @override
  String get joinOpen => 'Kryfoを開く';

  @override
  String get joinUnreached => 'スマホに接続できませんでした';

  @override
  String get joinUnreachedLine => 'スマホがオンラインでKryfoが開いていることを確認して、新しいコードでもう一度お試しください。';

  @override
  String get devicesNewNotice => '新しいデバイスがリンクされました';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$nameが$dateにアカウントにリンクされました。「リンク済みデバイス」を開いて確認してください。';
  }

  @override
  String get devicesNewNoticeMany => '新しいデバイスがリンクされました';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$namesがアカウントにリンクされました。「リンク済みデバイス」を開いて確認してください。';
  }

  @override
  String get devicesNewNoticeOpen => '開く';

  @override
  String get settingsLinkedToLine => 'スマホにリンクされています。バックアップと招待はスマホに残ります。';

  @override
  String get devicesYourPhone => 'あなたのスマホ';

  @override
  String get desktopLockTitle => 'Kryfoはロック中です';

  @override
  String get desktopLockBody => 'このパソコンのパスフレーズを入力してください。';

  @override
  String get desktopLockNewTitle => 'このパソコンでKryfoをロック';

  @override
  String get desktopLockNewBody => 'Kryfoは起動するたびにこのパスフレーズを求めます。このパソコン上のメッセージ、写真、ボイスメッセージ、ファイル、連絡先、鍵をロックします。';

  @override
  String get desktopLockHonest => 'Kryfoのフォルダをコピーした人は、自分のパソコンで、その性能が許す限りの速さでパスフレーズを試せます。ランダムな単語4つ以上なら耐えられます。短いパスフレーズは耐えられません。';

  @override
  String get desktopLockForgot => 'パスフレーズがなければ、ここにあるメッセージ、ファイル、鍵はどれも開けません。私たちにも開けません。';

  @override
  String get desktopLockField => 'パスフレーズ';

  @override
  String get desktopLockRepeat => '同じパスフレーズをもう一度';

  @override
  String get desktopLockSet => 'このパスフレーズでロック';

  @override
  String get desktopLockOpen => 'Kryfoを開く';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString文字以上';
  }

  @override
  String get desktopLockMismatch => '2つのパスフレーズが一致しません';

  @override
  String get desktopLockWrong => 'パスフレーズが違います';

  @override
  String get desktopLockFailed => 'Kryfoはここでロックを開けませんでした。もう一度起動してみてください。';

  @override
  String get desktopTrayQuit => 'Kryfoを終了';

  @override
  String get desktopTrayTip => 'Kryfoは実行中で、メッセージを受信しています';

  @override
  String get desktopTrayLockedTip => 'Kryfoを開くとメッセージの受信が始まります';

  @override
  String get desktopTrayStillRunning => 'Kryfoはトレイで実行中です。終了はトレイアイコンから行えます。';

  @override
  String get desktopRunSection => 'このパソコン';

  @override
  String get desktopTrayHint => 'ウィンドウを閉じてもメッセージは届き続けます。';

  @override
  String get desktopTrayOffLine => 'ウィンドウを閉じるとKryfoは終了します。\nメッセージはもう一度開いたときに届きます。';

  @override
  String get desktopTrayNoneLine => 'このデスクトップにはトレイアイコンがありません。\nウィンドウを閉じるとKryfoは終了します。';

  @override
  String get desktopStartRow => 'パソコンと一緒に起動';

  @override
  String get desktopStartHint => 'このパソコンにサインインすると、Kryfoがトレイで起動します。';

  @override
  String get desktopStartRefused => 'このパソコンではKryfoの自動起動が許可されませんでした。\n自分で起動すればKryfoは開きます。';

  @override
  String get desktopStartHeldOff => 'Windowsのスタートアップアプリで、Kryfoがオフになっています。\nWindowsの設定の「アプリ」、「スタートアップ」でオンにしてください。';

  @override
  String get desktopMicBlocked => 'Windowsの「設定」、「プライバシーとセキュリティ」、「マイク」でデスクトップアプリにマイクの使用を許可すると、Kryfoで録音できます。';

  @override
  String get desktopMicNone => 'ボイスメッセージを録音するには、マイクを接続してください。';

  @override
  String get desktopNoCamera => 'Kryfoはこのパソコンではまだカメラを使えません。代わりにリンクかコードを使ってください。';

  @override
  String get desktopAlreadyOpen => 'Kryfoはこのパソコンですでに開いています。';

  @override
  String get desktopFolderNotYours => 'Kryfoのフォルダはこのパソコンの別のアカウントのものなので、Kryfoは開きません。';

  @override
  String get desktopFolderNotPrivate => 'Kryfoはフォルダをあなた専用にできなかったので、開きません。';

  @override
  String get desktopLockOtherVersion => 'このロックは別のバージョンのKryfoで作られたもので、このバージョンでは読み込めません。';

  @override
  String get desktopNoMemoryFolder => 'Kryfoの実行中にはメモリ上の専用フォルダが必要ですが、このパソコンにはないので、開きません。';

  @override
  String get inviteNotYet => 'この招待はまだ有効になっていません。スマホの時刻を確認してください。';

  @override
  String get inviteNotYetDesk => 'この招待はまだ有効になっていません。パソコンの時刻を確認してください。';

  @override
  String get inviteExpired => 'この招待は期限切れです。新しい招待をもらってください。';

  @override
  String get inviteDamaged => 'この招待は壊れています。新しい招待をもらってください。';

  @override
  String get helloSent => 'リクエストを送信しました。相手がオンラインになると表示されます。';

  @override
  String get inviteNeeds06 => 'Kryfo 0.6以降が必要です。';

  @override
  String get helloSentOld => 'リクエストを送信しました。相手が古いKryfoを使っている場合は、先にアップデートが必要です。';

  @override
  String get modesPickHow => 'メッセージの届け方を選んでください。いつでも変更できます。';

  @override
  String get modesPrivate => 'プライベート';

  @override
  String get modesPrivateTag => 'Tor · 必要なときはブリッジ';

  @override
  String get modesPrivateLine => 'あなたのIPアドレスやあなたが誰なのかは、私たちのサーバーも含め、誰にもわかりません。ブロックも自動で回避します。';

  @override
  String get modesDefault => '標準';

  @override
  String get modesFastTag => 'サーバーに直接';

  @override
  String get modesFastLine => 'Torを使わないので、メッセージが速く届き、電池の消費も少なくなります。私たちのサーバーにはあなたが接続している間だけIPアドレスが見えますが、記録や保存はしません。連絡先には見えません。あなたのネットワークには、Kryfoに接続していることが見えます。';

  @override
  String get modesFastConnected => '高速 · 接続済み';

  @override
  String get modesFastConnecting => '高速 · 接続中';

  @override
  String get modesFastDown => '高速 · サーバーが応答しません';

  @override
  String get modesBackupReady => '予備が常に待機しているので、1台が止まっても接続は切れません。';

  @override
  String get modesDetails => '詳細';

  @override
  String get modesBothLine => 'どちらでも、すべてのメッセージはエンドツーエンドで暗号化されます。違うのは、IPアドレスが誰に見えるかだけです。';

  @override
  String get modesConnectionBridges => '接続とブリッジ';

  @override
  String get modesWhatServersSee => 'サーバーから見えるもの';

  @override
  String get serversTitle => '高速モードのサーバー';

  @override
  String get serversLine => 'すべてのメッセージは2台のサーバーに同時に送られます。先に応答した方が届け、片方が止まればもう片方が引き継ぎます。';

  @override
  String get serversOne => 'サーバー1';

  @override
  String get serversTwo => 'サーバー2 · 別の事業者';

  @override
  String get serversConnected => '接続済み';

  @override
  String get serversConnecting => '接続中';

  @override
  String get serversNotAnswering => '応答なし';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => '速い';

  @override
  String get serversBackups => '公開リレー';

  @override
  String get serversBackupsLine => 'サーバー1が止まっている間だけ、Tor経由でのみ使うので、あなたのIPアドレスが見えることはありません。';

  @override
  String get serversStandingBy => '待機中';

  @override
  String get serversInUse => '使用中';

  @override
  String get homeMergedTitle => 'リレーと高速は1つになりました';

  @override
  String get homeMergedLine => '高速を使っています。予備のサーバーが常に待機しているので、1台が止まってもつながったままです。私たちのサーバーにはあなたのIPアドレスが見えますが、話した内容は決して見えません。';

  @override
  String get homeMergedGotIt => 'OK';

  @override
  String get homeMergedUsePrivate => 'プライベートにする';

  @override
  String get homeOursDownTitle => '私たちのサーバーが応答していません';

  @override
  String get homeOursDownLine => '数分後、Torがつながれば、メッセージは公開リレーも通ります。私たちのサーバーのどれかが応答すれば、すぐにそちらに戻ります。';

  @override
  String get homeUsePrivate => 'プライベートを使う';

  @override
  String get homeSwitchedToPrivate => 'プライベートに切り替えました';

  @override
  String get homeUseFast => '高速を使う';

  @override
  String get homeSwitchedToFastRoute => '高速に切り替えました';

  @override
  String get bridgesBridgeFirstFastSeen => 'つながるブリッジをKryfoに探させてください。高速でもつながりますが、このネットワークにはあなたがKryfoに接続していることが見えます。';

  @override
  String get appServersNotAnswering => 'サーバー応答なし';

  @override
  String get settingsPrivateTor => 'プライベート · Tor';

  @override
  String get seenOurServers => '私たちのサーバー';

  @override
  String get seenOurServersCould => '私たちのサーバーに見え得るもの';

  @override
  String get seenIpWhy => 'プライベートでは、すべてがTorを通って出ていくので、私たちのサーバーに見えるのは出口ノードで、あなたではありません。高速では、接続は私たちの2台のサーバーに直接届きます。接続中はあなたのIPアドレスが見えますが、記録は残しません。1台目が止まっている間、高速は公開リレーも使いますが、それはTor経由だけです。';

  @override
  String get chatAlbumItDisappearsWithNo => '全員に対して削除されます。';

  @override
  String get groupChatAlbumItDisappearsWithNo => '全員に対して削除されます。';

  @override
  String get homeInviteSomeone => '友だちをKryfoに招待';

  @override
  String get onboardingInviteHeadline => 'さあ、*誰かを招待*しましょう。';

  @override
  String get onboardingInviteLead => 'どのメッセンジャーでもリンクを送れます。\nKryfoが開くか、入手先が表示されます。';

  @override
  String get onboardingInviteSomeone => '誰かを招待 →';

  @override
  String get onboardingInviteGettingReady => 'リンクを準備しています…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Kryfoで私を追加してね。そこでの私の名前は$myIdです\n\nタップして追加:\n$link\n\nまだKryfoがない場合はここから:\n$download\n\nKryfoはプライベートなメッセンジャーです。電話番号もメールアドレスもいりません。';
  }

  @override
  String get inviteNotReady => 'リンクはもうすぐ準備できます。少ししてからもう一度お試しください。';

  @override
  String get photoCropTitle => '移動と拡大縮小';

  @override
  String get photoCropUse => '写真を使う';

  @override
  String get photoCropLabel => '円の中の写真。ピンチで拡大縮小、ドラッグで移動';

  @override
  String get photoCouldNotUse => '別の写真をお試しください。この写真は読み込めませんでした。';

  @override
  String get photoTake => '写真を撮る';

  @override
  String get photoChoose => 'ギャラリーから選ぶ';

  @override
  String get photoPickFace => 'アイコンを選ぶ';

  @override
  String get photoView => '写真を見る';

  @override
  String get photoRemove => '写真を削除';

  @override
  String get photoYourPhoto => 'あなたの写真';

  @override
  String get photoYourPhotoLine => '見えるのは連絡先だけで、エンドツーエンドで暗号化されます。';

  @override
  String get photoSetTheirs => '写真を設定';

  @override
  String get photoChangeTheirs => '写真を変更';

  @override
  String get photoOnlyHere => 'このスマホの中だけ';

  @override
  String get photoOnlyHereDesk => 'このパソコンの中だけ';

  @override
  String photoForThem(Object name) {
    return '$nameの写真';
  }

  @override
  String get photoOnlyHereLine => '見えるのはあなただけです。このスマホの中にだけ残ります。';

  @override
  String get photoOnlyHereLineDesk => '見えるのはあなただけです。このパソコンの中にだけ残ります。';

  @override
  String photoOf(Object name) {
    return '$nameの写真';
  }

  @override
  String get groupPhotoTitle => 'グループの写真';

  @override
  String get groupPhotoLine => 'グループの全員に見え、エンドツーエンドで暗号化されます。';

  @override
  String get historyChatStaysShots => 'このチャットはスクリーンショットをブロックしているので、あなたのスマホに残ります。';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$nameは古いKryfoを使っています。相手が更新するまでは、スマホから返信してください。';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$nameはまだこのパソコンからのメッセージを受け取れません。スマホから返信してください。';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return '$nameのアプリがこのパソコンを認識するのを待っています。今はスマホから返信してください。';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$nameはしばらく書いていません。今はスマホから返信してください。';
  }

  @override
  String get linkedClearHereOnly => 'ここのメッセージはすべてこのパソコンからだけ消去されます。スマホには残ります。';

  @override
  String get linkedDeleteHereOnly => 'すべてのメッセージと連絡先はこのパソコンからだけ消えます。スマホにはチャットが残ります。';

  @override
  String get linkedBlockHereOnly => '相手のメッセージはこのパソコンには届かなくなります。相手に通知されることはありません。スマホでも止めるには、スマホでもブロックしてください。';

  @override
  String get historyCopyTitle => 'チャットの履歴';

  @override
  String get historyCopyMaking => 'チャットを準備しています';

  @override
  String get historyCopyMakingLine => 'スマホがコピーするものを集めています。すぐに始まります。';

  @override
  String get historyCopyGoing => 'チャットをコピーしています';

  @override
  String get historyCopyGoingLine => '終わるまで、両方の端末をオンラインにしておいてください。';

  @override
  String historyCopySize(Object size) {
    return '合計$size';
  }

  @override
  String get historyCopyWaiting => 'もう1台の端末を待っています';

  @override
  String get historyCopyWaitingLine => '両方の端末がオンラインになれば、コピーは自動で続きます。';

  @override
  String get historyCopyPaused => 'コピーは少し休憩中です';

  @override
  String get historyCopyPausedLine => '1分ほどで続きます。';

  @override
  String get historyCopyWhole => 'すべてのメッセージとファイルが届きました';

  @override
  String get historyCopyWholeLine => '抜けはありません。';

  @override
  String get historyCopyRows => '連絡先とグループが届きました';

  @override
  String get historyCopyRowsLine => 'メッセージは含まれていません。これからの新しいメッセージはこの端末に表示されます。';

  @override
  String get historyCopyGaps => 'ほとんどのチャットが届きました';

  @override
  String get historyCopyGapsLine => 'これらのチャットは、新しい端末のほうがスマホより少なくなっています。';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'メッセージ: $got / $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'ファイル: $got / $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件がスマホに残りました',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => '大きすぎるか読み込めないため、コピーできません。';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件のチャットがスマホに残りました',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'コピーは止まりました';

  @override
  String get historyCopyEndedLine => 'これ以上は届きません。新しくコピーするには、端末をもう一度リンクしてください。';

  @override
  String get historyCopyFailed => 'コピーを完了できませんでした';

  @override
  String get historyCopyFailedLine => '新しくコピーするには、端末をもう一度リンクしてください。';

  @override
  String get historyCopyStays => 'スマホに残ったもの';

  @override
  String get historyCopySee => 'コピーの状況を見る';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString桁',
      zero: '数字なし',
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
      other: '$countString文字',
      zero: '文字なし',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'バックアップの進み具合';

  @override
  String get a11yRestoreProgress => '復元の進み具合';

  @override
  String get a11yExportProgress => 'エクスポートの進み具合';

  @override
  String get a11yLockFileProgress => 'ロックの進み具合';

  @override
  String get a11yCleanProgress => 'クリーンの進み具合';

  @override
  String get a11yMessageActions => 'メッセージの操作';

  @override
  String get a11yRecordVoiceNote => 'ボイスメッセージを録音';

  @override
  String get a11yRecording => '録音中';

  @override
  String a11yPhotoOn(String date) {
    return '写真、$date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return '$nameからの写真、$date';
  }

  @override
  String a11yVideoOn(String date) {
    return '動画、$date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return '$nameからの動画、$date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着メッセージ$countString件',
      one: '新着メッセージ',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'チャットを選択';

  @override
  String get wideSelectChatLine => '一覧からチャットを選んで書き始めましょう。';

  @override
  String get wideListWidth => 'チャット一覧の幅';

  @override
  String transferDoneOf(String done, String total) {
    return '$done/$total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => '残り1分未満';

  @override
  String transferLeftMinutes(String n) {
    return '残り約$n分';
  }

  @override
  String transferLeftHours(String n) {
    return '残り約$n時間';
  }

  @override
  String transferSending(String detail) {
    return '送信中 · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return '受信中 · $detail';
  }

  @override
  String transferBoth(String detail) {
    return '送受信中 · $detail';
  }

  @override
  String get transferPause => '一時停止';

  @override
  String get transferPauseDownload => 'ダウンロードを一時停止';

  @override
  String get transferDownload => 'ダウンロード';

  @override
  String get transferResume => '再開';

  @override
  String get transferOnWifi => 'Wi-Fiでダウンロード';

  @override
  String transferPausedAt(String detail) {
    return '一時停止 · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wi-Fiを待っています · $detail';
  }

  @override
  String get transferTapToDownload => 'タップして受け取る';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'ファイルの転送';

  @override
  String get transferChannel => 'ファイルの転送';

  @override
  String get transferChannelLine => 'ファイルの送信中やダウンロード中に表示されます。チャットやファイルの名前は決して表示しません。';

  @override
  String get autoGetTitle => '自動ダウンロード';

  @override
  String get autoGetLine => 'ここでの設定に従って、ファイルはタップしなくても届きます。待機中のファイルは、最大1週間ファイルサーバーに残ります。';

  @override
  String get autoGetPhotos => '写真';

  @override
  String get autoGetVideos => '動画';

  @override
  String get autoGetFiles => 'ファイル';

  @override
  String get autoGetAlways => 'Wi-Fiとモバイルデータ';

  @override
  String get autoGetWifi => 'Wi-Fiのみ';

  @override
  String get autoGetNever => 'しない、タップしてダウンロード';

  @override
  String get autoGetVoice => 'ボイスメッセージは常にダウンロードされます。';

  @override
  String get settingsFiles => 'ファイル';

  @override
  String get desktopLockAccountBody => 'Kryfoがこのパソコンに保存しているものはすべて暗号化されています。パソコンのアカウントで開きます。';

  @override
  String get desktopLockAddPassphrase => 'パスフレーズを追加';

  @override
  String get desktopLockWithoutPassphrase => 'パスフレーズがないと、パソコンのあなたのアカウントを使う人は誰でもKryfoを開けます。';

  @override
  String get desktopLockKeyringRefused => 'Kryfoはこのパソコンのキーリングに鍵を保存できませんでした。代わりにパスフレーズを追加してください。';

  @override
  String get desktopKeyMissing => 'このパソコンのアカウントには、Kryfoのデータの鍵がありません。Kryfoのバックアップがあればすべて戻せます。Kryfoのフォルダを移動した場合は、元のパソコンのアカウントでパスフレーズを追加してから、もう一度コピーしてください。';

  @override
  String get desktopKeyUnreachable => 'Kryfoは今、このパソコンの鍵にアクセスできません。パソコンに求められたらキーリングのロックを解除して、もう一度お試しください。';

  @override
  String get desktopPassRow => 'このパソコンのパスフレーズ';

  @override
  String get desktopPassWindowsAccount => 'Windowsアカウントでロック';

  @override
  String get desktopPassKeyring => 'キーリングでロック';

  @override
  String get desktopPassOffBody => 'Kryfoはパソコンのアカウントで開きます。';

  @override
  String get desktopPassOnBody => 'Kryfoは起動するたびにこのパスフレーズを求めます。';

  @override
  String get desktopPassChange => 'パスフレーズを変更';

  @override
  String get desktopPassRemove => 'パスフレーズを削除';

  @override
  String get desktopPassCurrent => '今のパスフレーズ';

  @override
  String get desktopPassNew => '新しいパスフレーズ';

  @override
  String get desktopPassStays => 'このパソコンにはKryfoが使えるキーリングがないため、パスフレーズはそのままです。';

  @override
  String get desktopPassAdded => 'パスフレーズを追加しました';

  @override
  String get desktopPassRemoved => 'パスフレーズを削除しました';

  @override
  String get desktopPassChanged => 'パスフレーズを変更しました';

  @override
  String get desktopPassRemoveBody => '削除するにはパスフレーズを入力してください。その後、Kryfoはパソコンのアカウントで開きます。';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfoは今、このパソコンのセキュリティチップにある鍵にアクセスできません。少ししてからもう一度お試しください。';

  @override
  String get desktopLockAccountRefused => 'KryfoはWindowsアカウントに鍵を保存できませんでした。代わりにパスフレーズを追加してください。';

  @override
  String get desktopPassStaysWindows => 'KryfoはWindowsアカウントに鍵を保存できなかったため、パスフレーズはそのままです。';

  @override
  String get desktopBackupCardTitle => '時々バックアップを作りましょう';

  @override
  String get desktopBackupCardLine => '何かあったときも、バックアップがあればすべて戻せます。';

  @override
  String get desktopBackupHint => 'このパソコンがリセットされても、すべて戻せます。';

  @override
  String chatHealRestored(Object name) {
    return '$nameがKryfoを設定し直しました';
  }

  @override
  String chatHealNewSession(Object name) {
    return '$nameの端末が新しい安全なセッションを始めました';
  }

  @override
  String chatHealHeldLine(Object name) {
    return '$nameは以前に確認済みです。番号を確かめるかチャットを続けるまで、何も送信されません。相手のメッセージは引き続き届きます。';
  }

  @override
  String get chatKeepChatting => 'チャットを続ける';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return 'チャットを続けるには、$nameがKryfoを更新する必要があります';
  }

  @override
  String get restoreOlderTitle => '一部のチャットが一時停止します';

  @override
  String restoreOlderOne(Object name) {
    return '$nameは古いKryfoを使っています。相手が更新するまで、このチャットは一時停止します。';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$firstと$secondは古いKryfoを使っています。相手が更新するまで、これらのチャットは一時停止します。';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
    );
    return '$first、$second、他$_temp0は古いKryfoを使っています。相手が更新するまで、これらのチャットは一時停止します。';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · アルファ版';
  }

  @override
  String get settingsDeskInTray => 'トレイで実行中';

  @override
  String get settingsDeskWhileOpen => 'Kryfoを開いている間';

  @override
  String get onboardingDeskRunTitle => 'Kryfoは*動き続けます*。';

  @override
  String get onboardingDeskRunLead => 'ウィンドウを閉じても、Kryfoはトレイで待機します。\nメッセージは届き続けます。\nどちらも「設定」の「通知」で変更できます。';

  @override
  String get savedLongPressAnyMessageDesk => 'メッセージを右クリックして「保存」を選ぶと、ここに残せます。';

  @override
  String get chatFailedTapToRetryDesk => '失敗 · クリックして再試行';

  @override
  String get groupChatTapToRetryDesk => '! クリックして再試行';

  @override
  String get chatDropHereToSend => 'ここにドロップして送信';

  @override
  String get chatDropHereToAdd => 'ここにドロップして追加';

  @override
  String trayRemove(String name) {
    return '$nameを外す';
  }

  @override
  String trayReadyToSend(Object count) {
    return '送信の準備完了: $count';
  }

  @override
  String get trayPastedPicture => '貼り付けた画像';

  @override
  String get voiceSeeTranscription => '文字起こしを見る';

  @override
  String get voiceTranscribing => '文字起こし中…';

  @override
  String get voiceHideTranscription => '隠す';

  @override
  String get voiceShowOriginalOnly => '元の音声だけ表示';

  @override
  String get voiceCouldNotTranscribe => '言葉を聞き取れませんでした';

  @override
  String get voiceNoSpeech => 'このメッセージには話し声がありません';

  @override
  String get voiceTxNoMemory => '今は空きメモリが足りません';

  @override
  String get voiceTranscriptLabel => '文字起こし';

  @override
  String get voiceSettingsTitle => '音声の文字起こし';

  @override
  String get voiceOnRow => 'ボイスメッセージを文字起こし';

  @override
  String get voiceOnHint => 'すべてのボイスメッセージの下に表示します';

  @override
  String get voiceOffDeletes => 'オフにすると、保存した文字起こしは削除されます。';

  @override
  String get voiceModelTitle => '音声モデル';

  @override
  String voiceModelLine(Object size) {
    return '約$sizeを1回ダウンロードするだけで、すべての言語に対応します。';
  }

  @override
  String get voiceModelPrivacy => 'Tor経由でダウンロードし、このスマホに保存します。ボイスメッセージがスマホの外に出ることはありません。';

  @override
  String get voiceModelPrivacyDesk => 'Tor経由でダウンロードし、このパソコンに保存します。ボイスメッセージがパソコンの外に出ることはありません。';

  @override
  String get voiceModelFailNoTor => 'Torがまだ接続されていません。モデルはTor経由でしかダウンロードしないので、接続してからもう一度お試しください。';

  @override
  String get voiceModelRemoveTitle => '音声モデルを削除しますか？';

  @override
  String get voiceModelRemoveLine => '既にある文字起こしは残ります。新しく文字起こしするには、またモデルが必要です。';

  @override
  String get voiceKeptNote => '文字起こしはチャットと一緒に、このスマホに暗号化して保存され、チャットと一緒に削除されます。';

  @override
  String get voiceKeptNoteDesk => '文字起こしはチャットと一緒に、このパソコンに暗号化して保存され、チャットと一緒に削除されます。';

  @override
  String get voiceNotNow => '後で';

  @override
  String get linkCheckWaitLine => 'このパソコンがリンクされていると確認されるまで、送信は待機します。';

  @override
  String get unlinkedTitle => 'この端末はリンクが解除されています';

  @override
  String get unlinkedRemovedLine => 'スマホがこの端末をあなたのアカウントから外したため、Kryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedUnusedLine => '30日間開かれなかったため、Kryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedSilentLine => '30日間スマホから何も届かなかったため、Kryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedClockLine => '時計が過去に戻されたため、チャットを守るためにKryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedBrokenLine => '最後にいつ開かれたか分からなかったため、チャットを守るためにKryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedSelfLine => 'あなたがリンクを解除したため、Kryfoはここに保存していたものをすべて消去しました。';

  @override
  String get unlinkedAgainLine => 'チャットはスマホに残っています。ここでまたKryfoを使うには、この端末をスマホにリンクしてください。';

  @override
  String get unlinkedClose => 'Kryfoを閉じる';

  @override
  String get devicesLeave => 'この端末のリンクを解除';

  @override
  String get devicesLeaveTitle => 'この端末のリンクを解除しますか？';

  @override
  String get devicesLeaveLine => 'Kryfoはスマホに知らせて、ここに保存しているものをすべて消去します。チャットはスマホに残ります。';

  @override
  String get devicesLeaveYes => 'リンクを解除して消去';

  @override
  String get devicesGoneNotice => '端末を外しました';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$nameは$dateにあなたのアカウントから外されました。';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$nameは30日間使われなかったため、$dateにあなたのアカウントから外されました。';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$nameは$dateに自らリンクを解除し、保存していたものを消去しました。';
  }

  @override
  String get devicesChangedNotice => '端末が変わりました';

  @override
  String get devicesChangedLine => '何が変わったかは「リンクした端末」で確認できます。';

  @override
  String get devicesUnknownNotice => '別の場所でリンクされた端末';

  @override
  String get devicesUnknownLine => '別のKryfoがあなたのアカウントに端末をリンクしました。このスマホはそれを一覧から外しました。';

  @override
  String get albumPrevious => '前へ';

  @override
  String get albumNext => '次へ';

  @override
  String get notesHoldHintDesk => 'メモを右クリックすると、コピーや削除ができます。';

  @override
  String get pinsNothingPinnedHereYetDesk => 'まだピン留めはありません。メッセージを右クリックして「ピン留め」を選ぶと、チャットの全員に見えるようにここに置かれます。';

  @override
  String get chatGalleryDesk => '画像';

  @override
  String get groupChatGalleryDesk => '画像';

  @override
  String get photoChooseDesk => '画像ファイルを選ぶ';

  @override
  String get wallpaperFromYourPhotosDesk => '画像ファイルから';

  @override
  String get notificationsSoundAndVibrationDesk => '音';

  @override
  String get notificationsDeskSound => '通知音';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfoの音';

  @override
  String get notificationsDeskSoundSystem => 'システムの音';

  @override
  String get notificationsPlaySoundHint => 'このパソコンの通知ごとに';

  @override
  String bridgesShareBridgeN(String n) {
    return 'ブリッジ$nを共有';
  }

  @override
  String get bridgesShareThisBridge => 'このブリッジを共有';

  @override
  String get bridgesShareItPrivately => '信頼できる人に、こっそり共有してください。公開のページに載らないブリッジは長く使えます。';

  @override
  String get bridgesCopyBridge => 'ブリッジをコピー';

  @override
  String get bridgesBridgeCopied => 'ブリッジをコピーしました';

  @override
  String get bridgesSendBridgeTo => 'ブリッジを送る相手';

  @override
  String get linkedAddOnPhone => '連絡先はスマホで追加してください。ここにも表示されます。';

  @override
  String get linkedGroupOnPhone => 'グループはスマホで作成してください。ここにも表示されます。';

  @override
  String get linkedLinkOnPhone => 'このリンクはスマホで開いてください。';

  @override
  String get linkedDoOnPhone => 'スマホで行ってください。';

  @override
  String get linkedAskSent => 'スマホに送りました。スマホで追加されると、ここにも表示されます。';

  @override
  String linkedAskAdded(String name) {
    return '$nameが連絡先に追加されました。';
  }

  @override
  String get linkedGroupAskSent => 'スマホに送りました。スマホでグループが作成されると、ここにも表示されます。';

  @override
  String get linkedChangeAskSent => 'スマホに送りました。スマホで変更されると、ここにも表示されます。';

  @override
  String linkedGroupMade(String name) {
    return 'グループ「$name」ができました。';
  }

  @override
  String get linkedRemoveOnPhone => 'メンバーの削除はスマホで行ってください。';

  @override
  String get groupMadeFromComputer => 'パソコンから作成されました。';

  @override
  String groupMadeFromNamed(String name) {
    return '$nameから作成されました。';
  }

  @override
  String get tipsTitle => 'Kryfoを支援';

  @override
  String get tipsHeadline => 'Kryfoを*誰でも無料*のままに';

  @override
  String get tipsLine => '広告も投資家もアカウントもありません。チップはサーバーとKryfoの開発の費用になります。';

  @override
  String get tipsLeave => 'チップを送る';

  @override
  String get tipsYours => '購入済み';

  @override
  String get tipsAsking => 'Google Playに価格を問い合わせています';

  @override
  String get tipsBadgeOnly => 'チップでもらえるのはサポーターバッジだけです。バッジがあってもなくても、Kryfoのすべては誰でも無料のままです。';

  @override
  String get tipsThroughPlay => '支払いはGoogle Playを通ります。私たちにカード情報や名前が見えることはありません。';

  @override
  String get tipsBadgeStays => 'バッジはこのスマホに保存されます。「自分」で、表示するかどうか、連絡先に見せるかどうかを選べます。';

  @override
  String get tipsRestore => 'バッジを復元';

  @override
  String get tipsRestoreLine => '以前にチップを送りましたか？同じGoogleアカウントでログインしているスマホなら、どれでもバッジが戻ります。';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'サポーターバッジが戻りました',
        'patron': 'パトロンバッジが戻りました',
        'guardian': 'ガーディアンバッジが戻りました',
        'other': 'サポーターバッジが戻りました',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'このGoogleアカウントではまだチップがありません';

  @override
  String get tipsUnavailable => 'チップはGoogle Playを通ります。このスマホでGoogle Playが使えるようになると、ここに表示されます。';

  @override
  String get tipsSoon => 'チップはまもなくここで使えるようになります。';

  @override
  String get tipsPending => 'Google Playがまだ支払いを処理しています。支払いが完了したらすぐにバッジが届きます。';

  @override
  String get tipsFailed => 'Google Playで支払いが完了しませんでした。少ししてからもう一度お試しください。';

  @override
  String get tipsThanks => 'ありがとうございます';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'サポーターバッジを獲得しました。他に何かが使えるようになるわけではありません。Kryfoのすべては誰でも無料のままです。',
        'patron': 'パトロンバッジを獲得しました。他に何かが使えるようになるわけではありません。Kryfoのすべては誰でも無料のままです。',
        'guardian': 'ガーディアンバッジを獲得しました。他に何かが使えるようになるわけではありません。Kryfoのすべては誰でも無料のままです。',
        'other': 'サポーターバッジを獲得しました。他に何かが使えるようになるわけではありません。Kryfoのすべては誰でも無料のままです。',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'チップをありがとうございます。より上位のサポーターバッジはそのままです。',
        'patron': 'チップをありがとうございます。より上位のパトロンバッジはそのままです。',
        'guardian': 'チップをありがとうございます。より上位のガーディアンバッジはそのままです。',
        'other': 'チップをありがとうございます。より上位のサポーターバッジはそのままです。',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'チップでKryfoの独立を支える';

  @override
  String chatDeviceLinked(Object name) {
    return '$nameが新しい端末をリンクしました';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$nameが端末を外しました';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return '$nameの端末一覧を確認できませんでした';
  }

  @override
  String get notesDropToKeep => 'ここにドロップして保存';

  @override
  String get notesKeepAnything => '文字、写真、ファイルをここに保存できます。すべての端末に表示されます。';

  @override
  String get notesGoneEverywhere => 'すべての端末から完全に消えます。';

  @override
  String get notesDeleteAllEverywhere => 'すべてのメモが、すべての端末から完全に消えます。';

  @override
  String get notesDeleteAllHereOnly => 'すべてのメモがこの端末からだけ消えます。スマホには残ります。';

  @override
  String get notesAddItem => '写真やファイルを追加';

  @override
  String get notesVoiceNotKept => 'ボイスメッセージは保存されませんでした';

  @override
  String get handleOlderKryfo => '相手は古いKryfoを使っています。更新してもらってから追加してください。';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$nameは古いKryfoを使っています。ここでメッセージを受け取るには更新が必要です。';
  }

  @override
  String get groupMembersNeedUpdate => '古いKryfoを使っているメンバーがいます。ここでメッセージを受け取るには更新が必要です。';

  @override
  String get onboardingAlwaysOnNotice => 'Kryfoを閉じていてもメッセージが届くように、Androidには常に表示される音なしの通知が1つ必要です。';

  @override
  String get toolsSendToAChat => 'チャットに送る';

  @override
  String get toolsOneFileAtATime => '1回に1ファイル';

  @override
  String get toolsLockThisFile => 'このファイルをロック';

  @override
  String get toolsLockThisFileLine => 'Kryfoはパスワードでロックできるので、それを知っている人だけが開けます。';

  @override
  String get toolsDropHere => 'ファイルをここにドロップしてツールで開く';

  @override
  String get toolsCopyPicture => '画像をコピー';

  @override
  String get toolsPictureCopied => '画像をコピーしました';

  @override
  String get toolsCouldNotCopy => '画像をコピーできませんでした';

  @override
  String get cleanNotYetHere => 'この画像はまだここではクリーンにできません';

  @override
  String get cleanNotYetHereLine => '今後のアップデートで、このような画像もパソコンでクリーンにできるようになります。画像は元のままです。';

  @override
  String get deskLinkRowHint => 'スマホのKryfoをここで使う';

  @override
  String get deskLinkHead => 'スマホのKryfoをここで使う';

  @override
  String get deskLinkLine => 'このパソコンにスマホのチャットと連絡先が表示され、あなたとして送信します。';

  @override
  String get deskLinkGoesTitle => 'まず、このパソコンが消去されます';

  @override
  String get deskLinkGoesLine => 'このパソコンにある独自のアイデンティティ、チャット、連絡先は削除されます。非表示のチャット、ダミー、自分へのメモも消えます。自分のフォルダに保存したファイルは残ります。';

  @override
  String get deskLinkBackupRow => '先にバックアップ';

  @override
  String get deskLinkBackupHint => 'このパソコンのチャットを、12文字以上のパスフレーズでファイルに保存します';

  @override
  String get deskLinkConfirmLine => 'このパソコンのアイデンティティとチャットが消去されます。その後Kryfoが開き直し、読み取るコードが表示されます。';

  @override
  String get deskLinkConfirmYes => '消去してリンク';

  @override
  String get deskLinkReplace => 'このパソコンのアイデンティティを置き換える';

  @override
  String get deskLinkErasing => 'このパソコンを消去中';

  @override
  String get deskLinkErasingLine => 'まもなくKryfoが開き直し、読み取るコードが表示されます。';

  @override
  String get deskLinkNotStarted => 'リンクを始められませんでした。後でもう一度お試しください。';

  @override
  String get settingsLinkedToYourPhone => 'スマホにリンク済み';

  @override
  String get settingsLinkedPhoneHint => 'バックアップと招待はスマホに残ります';

  @override
  String get settingsUnlinkComputer => 'このパソコンのリンクを解除';

  @override
  String get settingsUnlinkComputerTitle => 'このパソコンのリンクを解除しますか？';

  @override
  String get settingsUnlinkComputerLine => 'このパソコンのチャットは削除されます。スマホにはすべて残ります。';

  @override
  String get metaReaderColourProfileName => 'カラープロファイル名';

  @override
  String get cleanPixelMarksStay => '画像生成ツールが埋め込む透かしのように、ピクセル自体に隠された印や、画像に見えているものはそのままです。';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language（$size）をダウンロードしますか？';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$languageをダウンロード中…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return '$languageのダウンロードのためWi-Fiを待っています';
  }

  @override
  String translateLineNotYet(Object language) {
    return '$languageのメッセージ翻訳はまだ利用できません';
  }

  @override
  String get translateWaitsWifi => 'Wi-Fiを待っています。このスマホがWi-Fiにつながると、ダウンロードは自動で始まります。';

  @override
  String get translateWaitsWifiDesk => 'Wi-Fiを待っています。このパソコンがWi-Fiにつながると、ダウンロードは自動で始まります。';

  @override
  String get translateWaitsWifiShort => 'Wi-Fiを待っています';

  @override
  String get translateWaitingTor => 'Torを待っています';

  @override
  String get translateStalled => '1分間何も届いていません。引き続き試しています。';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'メッセージはこのスマホの中で翻訳され、外には出ません。そのためには$languageと$otherの言語パック、合わせて約$sizeを、Tor経由で1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'メッセージはこのパソコンの中で翻訳され、外には出ません。そのためには$languageと$otherの言語パック、合わせて約$sizeを、Tor経由で1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'メッセージはこのスマホの中で翻訳され、外には出ません。そのためには$languageと$otherの言語パック、合わせて約$sizeを、私たちのサーバーから1回ダウンロードする必要があります。';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'メッセージはこのパソコンの中で翻訳され、外には出ません。そのためには$languageと$otherの言語パック、合わせて約$sizeを、私たちのサーバーから1回ダウンロードする必要があります。';
  }

  @override
  String get translateLanguagesHint => '1回ダウンロードすれば、あとはこのスマホの中で翻訳します';

  @override
  String get translateLanguagesHintDesk => '1回ダウンロードすれば、あとはこのパソコンの中で翻訳します';

  @override
  String get translateSuggested => 'おすすめ';

  @override
  String get translateMoreLanguages => '他の言語';

  @override
  String get translateWaysBoth => '英語との相互翻訳';

  @override
  String get translateWaysInto => '英語への翻訳のみ';

  @override
  String get translateWaysFrom => '英語からの翻訳のみ';

  @override
  String get translateGet => 'ダウンロード';

  @override
  String get translateRemove => '削除';

  @override
  String translateRemoveTitle(Object language) {
    return '$languageを削除しますか？';
  }

  @override
  String translateRemoveLine(Object size) {
    return '$sizeが空きます。この言語で保存した翻訳も削除されます。いつでもまたダウンロードできます。';
  }

  @override
  String get translateResumeShort => '再開';

  @override
  String get translateTagApp => 'アプリの言語';

  @override
  String get translateTagRead => '読める言語';

  @override
  String get chatInboxAnswerFromPhone => 'このチャットにはスマホから返信してください。';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'スマホがオンラインになると送信されます。';

  @override
  String get chatInboxFilesFromPhone => 'ファイルはスマホから送ってください。';

  @override
  String get devicesManyAnswersNotice => 'パソコンを確認してください';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$nameが1時間に$count件を超える返信を送ろうとしました。あなたでなければ、外してください。';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$nameが1時間に$count件を超えるメッセージを削除しようとしました。あなたでなければ、外してください。';
  }

  @override
  String get fileViewInKryfo => 'Kryfoで見る';

  @override
  String get fileOpenWith => 'アプリで開く…';

  @override
  String get fileOpenWithNote => '他のアプリからこのファイルが見えるようになります。それまでKryfoは暗号化したまま保管します。';

  @override
  String get fileOtherAppKeepsCopy => '他のアプリにコピーが残ります。';

  @override
  String fileFrom(String name) {
    return '$nameから';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n行',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'このファイルはテキストではありません。保存するか、他のアプリで開いてください。';

  @override
  String fileShowsFirst(String size) {
    return '最初の$sizeを表示しています。すべて読むにはファイルを保存してください。';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nページ',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return '$pageページ';
  }

  @override
  String get fileSearchIn => 'ファイル内を検索';

  @override
  String get fileSearchHint => 'このPDF内の言葉を探す';

  @override
  String get fileCopyOutside => 'コピーがKryfoの外に保存されます。';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nシート',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nスライド',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'このファイル内を探す';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n行',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => '表で表示';

  @override
  String get fileShowText => 'テキストで表示';

  @override
  String fileTableRow(String n) {
    return '$n行目';
  }

  @override
  String fileTableShowsRows(String n) {
    return '最初の$n行を表示しています。他のアプリならすべて開けます。';
  }

  @override
  String fileTableShowsColumns(String n) {
    return '最初の$n列を表示しています。他のアプリならすべて開けます。';
  }

  @override
  String get filePictureNotHere => 'Kryfoではこの画像をここに表示できません。保存するか、他のアプリで開いてください。';

  @override
  String get fileSvgSimple => 'シンプルな形で表示しています。他のアプリなら細部まで表示できます。';

  @override
  String get fileZoomIn => '拡大';

  @override
  String get fileZoomOut => '縮小';

  @override
  String get filePdfLocked => 'このPDFにはパスワードがあります。読むには他のアプリで開いてください。';

  @override
  String get filePdfUnreadable => 'KryfoではこのPDFを表示できません。保存するか、他のアプリで開いてください。';

  @override
  String get soundOpenPlayer => 'プレーヤーを開く';

  @override
  String get soundSpeed => '再生速度';

  @override
  String get soundClosePlayer => 'プレーヤーを閉じる';

  @override
  String get soundPlayingInKryfo => 'Kryfoで再生中';

  @override
  String get soundBack15 => '15秒戻る';

  @override
  String get soundForward15 => '15秒進む';

  @override
  String get soundRepeat => 'リピート';

  @override
  String get soundUpNext => '次に再生';

  @override
  String soundVoiceFrom(String name) {
    return '$nameからのボイスメッセージ';
  }

  @override
  String get sendSheetTo => '送信先';

  @override
  String get sendSheetCleaned => '送信前にクリーン済み';

  @override
  String get sendSheetCleanedSome => '写真と動画はクリーンにします';

  @override
  String get sendSheetFiles => 'ファイル';

  @override
  String get sendSheetRecent => '最近';

  @override
  String get sendSheetChoosePhotos => '写真と動画を選ぶ';

  @override
  String get sendSheetBrowseFiles => 'このスマホのすべてのファイルを見る';

  @override
  String get sendSheetNoRecent => 'チャットで送受信したファイルがここに表示されます。';

  @override
  String sendSheetChosen(String n) {
    return '選択済み、$n番目';
  }

  @override
  String get sendSheetAsFile => 'ファイルとして送信';

  @override
  String get sendSheetAsFileLine => '元の画質のまま、圧縮なし';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n件を送信',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return '$nameと共有したもの';
  }

  @override
  String sharedIn(String name) {
    return '$nameで共有したもの';
  }

  @override
  String get sharedTabMedia => 'メディア';

  @override
  String get sharedTabFiles => 'ファイル';

  @override
  String get sharedTabVoice => 'ボイス';

  @override
  String get sharedTabLinks => 'リンク';

  @override
  String get sharedNoPhotos => 'このチャットで送られた写真がここに表示されます。';

  @override
  String get sharedNoFiles => 'このチャットで送られたファイルがここに表示されます。';

  @override
  String get sharedNoVoice => 'このチャットで送られたボイスメッセージがここに表示されます。';

  @override
  String get sharedNoLinks => 'このチャットで送られたリンクがここに表示されます。';

  @override
  String get sharedYourVoice => 'あなたのボイスメッセージ';

  @override
  String get sharedOpensLink => 'リンクを他のアプリで開きます';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return '再生速度 $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at / $total';
  }

  @override
  String get chatReactHeart => 'ハートでリアクション';

  @override
  String get homeDraftLabel => '下書き:';

  @override
  String homeDraftA11y(String text) {
    return '下書き: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handleが使えます。これにする';
  }

  @override
  String get notifRequestsChannel => 'メッセージリクエスト';

  @override
  String get notifRequestsChannelLine => 'まだ追加していない人からの最初のメッセージ';

  @override
  String get notifRequestPopups => 'メッセージリクエストのポップアップ';

  @override
  String get notifRequestPopupsHint => 'オンなら、新しいリクエストが音とともにポップアップします。オフなら、通知の中で静かに待ちます。';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'チャットを開く';

  @override
  String bannerOpenWith(String name) {
    return '$nameとのチャットを開く';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着メッセージ$countString件',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => '音なしで送信';

  @override
  String get composerSendHoldHint => '長押しで他のオプション';

  @override
  String get homeGroupShotsLine => 'メッセージ';

  @override
  String get autoGetFilesWait => 'ファイルはタップしたときにダウンロードされます。';

  @override
  String fileSetGetAll(String size) {
    return 'すべて受け取る · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$done/$totalを受け取り中';
  }

  @override
  String fileUntil(String date) {
    return '$dateまで';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '送信待ち$n件',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'ファイルを長押しすると名前を変更できます。すべてのファイルは送信前にクリーンにします。';

  @override
  String get trayHintSome => 'ファイルを長押しすると名前を変更できます。写真と動画はクリーンにします。その他のファイルはそのまま送られます。';

  @override
  String get trayTimeSoon => 'Tor経由で1分未満';

  @override
  String trayTimeMinutes(String n) {
    return 'Tor経由で約$n分';
  }

  @override
  String get trayTimeSoonDirect => '1分未満';

  @override
  String trayTimeMinutesDirect(String n) {
    return '約$n分';
  }

  @override
  String get torNeedsTrying => 'Tor接続が必要です。接続中…';

  @override
  String trayMost(String size) {
    return '1ファイル$sizeまで';
  }

  @override
  String get trayRenameHint => '長押しで名前を変更';

  @override
  String get trayRenameTitle => 'ファイル名を変更';

  @override
  String get traySpoiler => 'ネタバレ';

  @override
  String get filesSearchHint => '名前でファイルを検索';

  @override
  String get filesClearSearch => '検索をクリア';

  @override
  String get filesAllTypes => 'すべての種類';

  @override
  String get filesTypeTitle => '表示するファイルの種類';

  @override
  String get filesTypeDocs => '文書';

  @override
  String get filesTypeCode => 'コードとテキスト';

  @override
  String get filesTypeAudio => '音声';

  @override
  String get filesTypeVideo => '動画';

  @override
  String get filesTypeArchives => '圧縮ファイル';

  @override
  String get filesTypeOther => 'その他のファイル';

  @override
  String get filesFromAnyone => 'すべての人から';

  @override
  String filesFrom(String name) {
    return '送信者: $name';
  }

  @override
  String get filesFromTitle => '表示するファイルの送信者';

  @override
  String get filesSomeone => 'メンバー';

  @override
  String get filesNewest => '新しい順';

  @override
  String get filesOldest => '古い順';

  @override
  String get filesLargest => '大きい順';

  @override
  String get filesOrderTitle => 'ファイルの並べ替え';

  @override
  String get filesOnPhone => 'このスマホにある';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => '別の名前か絞り込みをお試しください。';

  @override
  String get filesOpen => '開く';

  @override
  String get filesShowInChat => 'チャットで表示';

  @override
  String get spoilerLabel => 'ネタバレ写真';

  @override
  String get spoilerTapToSee => 'タップして見る';

  @override
  String get selectStart => '選択';

  @override
  String get selectDone => '選択を終える';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n件を選択中',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'ダウンロードを削除';

  @override
  String get filesRemoveDownloadLine => 'このスマホの容量が空きます。メッセージは残ります。ファイルはもうダウンロードできないので、必要ならもう一度送ってもらってください。';

  @override
  String get filesRemoveDownloadYes => '削除';

  @override
  String get fileNotHere => 'このスマホから削除済み';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n件のファイルを破棄しますか？',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'まだ何も送信していません。';

  @override
  String get sendSheetDiscard => '破棄';

  @override
  String get sendSheetKeep => '残す';

  @override
  String get fileDocUnreadable => 'この文書はここでは表示できません。保存するか、他のアプリで開いてください。';

  @override
  String get fileDocCut => 'この文書の残りは長すぎてここでは表示できません。';

  @override
  String get mediaProgressPreparingNow => '準備中';

  @override
  String get mediaProgressFinishing => '仕上げ中';

  @override
  String archiveMore(String n) {
    return '+ 他$n件';
  }

  @override
  String archiveUnpacked(String size) {
    return '展開後$size';
  }

  @override
  String get archiveProtected => '保護あり';

  @override
  String get settingsShareMenu => '共有メニューにチャットを表示';

  @override
  String get settingsShareMenuHint => '他のアプリから共有するとき、最近のチャットが名前付きで表示されます。';

  @override
  String get settingsShareMenuHintLocked => '最近のチャットが他のアプリの共有メニューに名前付きで表示されるのは、Kryfoのロックが解除されている間だけです。';

  @override
  String get settingsShareMenuDisguised => 'Kryfoが別のアイコンを使っている間、チャットは共有メニューに表示されません。';

  @override
  String get connCheckTitle => '接続を確認';

  @override
  String get connCheckLine => '共有されるのはこれですべてです。ここでTorがどう外に出るか、どれくらいかかったか、何が通らなかったか。IPアドレス、位置、ブリッジ行、端末を特定するものは含みません。コピーするか送信するまで、何も外に出ません。';

  @override
  String get connCheckEnglish => 'どこでも同じように読めるよう、確認結果は英語です。';

  @override
  String get connCheckAgain => 'もう一度確認';

  @override
  String get connCheckSend => 'Mariosに送る';

  @override
  String get storyRow => 'あなたの体験を共有';

  @override
  String get storyHint => 'Kryfoを使う理由を、あなたの言葉で。体験は同意を得た場合にだけ共有します。';

  @override
  String get storyHintAnon => 'Kryfoを使う理由を、あなたの言葉で。匿名でも書けます。体験は同意を得た場合にだけ共有します。';

  @override
  String get storyTemplate => 'Kryfoを使う理由:\n\n住んでいる場所でブロックされているもの:\n\n地域（任意）:\n';

  @override
  String get chatFindingMessage => 'メッセージを探しています';

  @override
  String get chatMessageGone => 'そのメッセージはもうありません。';

  @override
  String get gifFavTab => 'お気に入り';

  @override
  String get gifFavAdd => 'お気に入りに追加';

  @override
  String get gifFavAdded => 'お気に入りに追加しました';

  @override
  String get gifFavCouldNotAdd => 'お気に入りに追加できませんでした。もう一度お試しください。';

  @override
  String get gifFavRemove => 'お気に入りから削除';

  @override
  String get gifFavRemoved => 'お気に入りから削除しました';

  @override
  String get gifFavEdit => 'お気に入りを編集';

  @override
  String get gifFavEditTitle => 'あなたの*お気に入り*';

  @override
  String get gifFavEditHint => '長押ししてドラッグで並べ替え。×をタップで削除。';

  @override
  String get gifFavKept => 'このスマホに暗号化して保存します。GIF検索がなくても使えます。';

  @override
  String get gifFavKeptDesk => 'このパソコンに暗号化して保存します。GIF検索がなくても使えます。';

  @override
  String get gifFavEmptyTitle => 'まだお気に入りはありません';

  @override
  String get gifFavEmptyLine => 'チャットやGIFでGIFを長押しすると、ここに追加できます。';

  @override
  String get gifFavMoveEarlier => '前に移動';

  @override
  String get gifFavMoveLater => '後ろに移動';

  @override
  String gifFavTileA11y(String number) {
    return 'お気に入りのGIF $number';
  }

  @override
  String get groupPhotoRowHint => 'グループの全員に見えます';

  @override
  String get groupPhotoYouChanged => 'グループの写真を変更しました';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$nameがグループの写真を変更しました';
  }

  @override
  String get groupPhotoYouRemoved => 'グループの写真を削除しました';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$nameがグループの写真を削除しました';
  }

  @override
  String get docTraceNames => '作成者名';

  @override
  String get docTraceDates => '日付';

  @override
  String get docTraceApp => 'アプリ名と端末名';

  @override
  String get docTraceHistory => '編集履歴';

  @override
  String get docTracePaths => 'フォルダのパス';

  @override
  String get docTracePreview => 'プレビュー画像';

  @override
  String get docTraceTags => '曲の情報';

  @override
  String get docTracePhotoDetails => '写真の情報';

  @override
  String get docTraceOther => 'その他の隠れた情報';

  @override
  String get docListSep => '、';

  @override
  String docCleanedLine(String list) {
    return '送信前にクリーン済み: $list';
  }

  @override
  String get docSendAsItIsTitle => 'そのまま送信しますか？';

  @override
  String get docCantCleanLine => 'Kryfoはこのファイルをクリーンにできません。そのままの状態で送られます。';

  @override
  String get docCantCleanLocked => 'パスワードで保護されているため、Kryfoはクリーンにできません。そのままの状態で送られます。';

  @override
  String get docCantCleanSigned => '署名付きで、クリーンにすると署名が壊れます。そのままの状態で送られます。';

  @override
  String get docCantCleanPhoto => 'Kryfoはこの写真をクリーンにできません。そのままの状態で送られます。';

  @override
  String get docSendAsItIs => 'そのまま送信';

  @override
  String get deskBarMinimize => '最小化';

  @override
  String get deskBarMaximize => '最大化';

  @override
  String get deskBarRestore => '元のサイズに戻す';

  @override
  String get appearanceSystemBar => 'システムのタイトルバーを使う';

  @override
  String get appearanceSystemBarHint => '次にKryfoを起動したときに反映されます';

  @override
  String get reactHeart => 'ハート';

  @override
  String get reactThumbsUp => 'いいね';

  @override
  String get reactLaughing => '笑い';

  @override
  String get reactSurprised => 'びっくり';

  @override
  String get reactSad => '悲しい';

  @override
  String get reactFire => '炎';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name、あなたのリアクション';
  }

  @override
  String get reactHoldHint => '大きなエフェクトを再生';

  @override
  String reactChipYours(String name, String count) {
    return '$name、$count件、あなたを含む。タップで取り消し';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name、$count件。タップで自分も追加';
  }

  @override
  String get fmtBarLabel => '書式';

  @override
  String get fmtBold => '太字';

  @override
  String get fmtItalic => '斜体';

  @override
  String get fmtUnderline => '下線';

  @override
  String get fmtStrike => '取り消し線';

  @override
  String get fmtCode => 'コード';

  @override
  String get fmtSpoiler => 'ネタバレ';

  @override
  String get fmtLink => 'リンク';

  @override
  String get fmtQuote => '引用';

  @override
  String get fmtList => 'リスト';

  @override
  String get fmtLinkHint => 'リンクを貼り付けるか入力';

  @override
  String get fmtLinkAdd => 'リンクを追加';

  @override
  String get fmtLinkCancel => '文字はそのままにする';

  @override
  String get fmtLinkSheetTitle => 'このリンクを開きますか？';

  @override
  String fmtLinkSheetLine(String words) {
    return '表示されている文字は「$words」です。実際の行き先はこちらです:';
  }

  @override
  String get fmtLinkOpen => '開く';

  @override
  String get fmtLinkCopy => 'アドレスをコピー';

  @override
  String get fmtLinkCopied => 'アドレスをコピーしました';

  @override
  String get fmtSpoilerHidden => '隠された文字、タップして表示';

  @override
  String get fmtCodeLabel => 'コード';

  @override
  String get fmtCopy => 'コピー';

  @override
  String get fmtCopied => 'コピーしました';

  @override
  String get fmtCopyCode => 'コードをコピー';

  @override
  String get reactHoldPill => '❤️ 🔥 😂 かFokiaを長押しで大きなエフェクト';

  @override
  String get fmtTipLead => '文字を選択して書式を設定するか、次のように入力';

  @override
  String get fmtTipSamples => '**太字** _斜体_ ||ネタバレ||';

  @override
  String get backupTipPill => '何かあったときのために、時々バックアップを作りましょう';

  @override
  String get linkCheckPillChecking => 'リンクを確認中…';

  @override
  String get linkCheckPillRetrying => '確認できません、再試行中';

  @override
  String get sendSheetOpenInGallery => 'ギャラリーで開く';

  @override
  String get pickNotOnPhone => '写真を受け取れませんでした。クラウドにしかない場合は、先に Google フォトで開いてください。';

  @override
  String get settingsBlockAi => 'AIとスクリーンショットをブロック';

  @override
  String get settingsBlockAiLine => 'スクリーンショットをブロックし、Geminiやその他のアシスタントがKryfoを読み取れないようにします。';

  @override
  String get settingsBlockAiLineDesk => 'Kryfoのウィンドウのスクリーンショットと画面録画をブロックし、Windows Recallに記録されないようにします。';

  @override
  String get shareOfflineRow => 'Kryfoをオフラインで共有';

  @override
  String get shareOfflineRowHint => 'インターネット不要';

  @override
  String get shareNoKryfoYet => 'まだKryfoがない相手に';

  @override
  String get shareGiveOffline => 'オフラインで、スマホからスマホへ渡す';

  @override
  String get sharePickTitle => 'Kryfoを共有';

  @override
  String get sharePickHead => 'インターネットがない？\n*手渡しで。*';

  @override
  String get sharePickLine => '近くの人にKryfoを渡せます。アプリストアもインターネットも不要、間に誰も入りません。';

  @override
  String get shareHow => '方法';

  @override
  String get sharePhoneToPhone => 'スマホからスマホへ';

  @override
  String get shareBest => 'おすすめ';

  @override
  String get sharePhoneHint => 'このスマホが小さなWi-Fiを作ります。相手はスキャンしてダウンロード。';

  @override
  String get sharePhoneHintOwn => 'テザリングをオンにします。相手はスキャンしてダウンロード。';

  @override
  String get shareSendFileHint => 'Quick Share、Bluetooth、ほかのアプリ';

  @override
  String get shareUsb => 'USBメモリやSDカードに保存';

  @override
  String get shareUsbHint => 'あとで会う人のために';

  @override
  String get shareYourWords => 'このKryfoの4つの単語';

  @override
  String get shareTheirsShowSame => '相手のKryfoも、インストール後に同じ4つの単語を表示します。';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · Androidスマホ用。iPhoneはApp Storeからしかインストールできません。';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'ステップ 1/2 · 相手のスマホ';

  @override
  String get shareMakingWifi => '小さなWi-Fiを作っています';

  @override
  String get shareMakingWifiLine => 'このスマホと相手のスマホだけのものです。数秒かかります。';

  @override
  String get shareScanToJoin => 'スキャンして私のWi-Fiに接続';

  @override
  String get shareQrJoinLabel => 'Wi-Fiに接続するQRコード';

  @override
  String get shareNetwork => 'ネットワーク';

  @override
  String get sharePassword => 'パスワード';

  @override
  String get shareOnlyTheseTwo => 'このスマホと相手のスマホだけのものです。インターネットにはつながっていません。';

  @override
  String get shareLeftWifi => 'このためにスマホが自分のWi-Fiから外れました。共有を止めるまで、Kryfoはモバイルデータを使います。';

  @override
  String get shareTheyreConnected => '相手が接続しました';

  @override
  String get shareStepOneHotspot => 'ステップ 1/2 · あなたのテザリング';

  @override
  String get shareTurnOnHotspot => 'テザリングをオンに';

  @override
  String get shareOwnLine => 'このAndroidのバージョンでは、KryfoがWi-Fiを自分で作れません。設定のスイッチ1つです。';

  @override
  String get shareOpenHotspotSettings => 'テザリングの設定を開く';

  @override
  String get shareOwnStep2 => 'Wi-Fiテザリングをオンにする';

  @override
  String get shareOwnStep3 => 'Kryfoに戻る';

  @override
  String get shareHotspotOn => 'テザリングがオンです';

  @override
  String get shareWaitingHotspot => 'テザリングを待っています';

  @override
  String get shareOwnJoinLine => '相手は自分のWi-Fi設定から、あなたの設定に表示される名前とパスワードで接続します。モバイルデータがオンなら、接続中は相手も使えます。';

  @override
  String get shareStepTwo => 'ステップ 2/2 · 相手のカメラ';

  @override
  String get shareScanToDownload => 'スキャンしてダウンロード';

  @override
  String get shareQrPageLabel => 'KryfoをダウンロードするQRコード';

  @override
  String shareOrOpen(String link) {
    return 'または $link を開く';
  }

  @override
  String get shareWhileOpen => 'このコードはこの画面を開いている間だけ使えます。';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '件のダウンロード完了',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'ダウンロード中 · $doneString / $totalString MB';
  }

  @override
  String get shareReadyNext => '次の人の準備ができました';

  @override
  String get shareWaitingThem => '相手を待っています';

  @override
  String get shareTheirsWillShow => '相手のKryfoに表示される単語';

  @override
  String get shareCheckTogether => '一緒に確認';

  @override
  String get shareKeepOpen => '相手が終わるまで、この画面を開いたままにしてください。';

  @override
  String get shareStop => '共有を止める';

  @override
  String get shareCheckTitle => '4つの単語を確認';

  @override
  String get shareSameWords => '同じ*4つの単語？*';

  @override
  String get shareSameOk => '4つの単語で取り違えに気づけます。本物だと確かめるには、自分のWi-Fiかケーブルで共有してください。';

  @override
  String get shareSameBad => '違う単語：使わずに削除するよう伝えてください。';

  @override
  String get shareBackToSharing => '共有に戻る';

  @override
  String get shareDoneHead => 'Kryfoを*手渡しました*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString人があなたから受け取りました。',
    );
    return '$_temp0使う前に4つの単語を確認するよう伝えてください。';
  }

  @override
  String get shareDoneOwn => '共有はオフです。テザリングはまだオンなので、終わったらオフにしてください。';

  @override
  String get shareNothingKept => '誰がダウンロードしたかは何も残りません。';

  @override
  String get shareWifiOffKept => '小さなWi-Fiはオフに戻りました。誰がダウンロードしたかは何も残りません。';

  @override
  String shareCheckVersionLine(String version) {
    return '相手の画面にも Kryfo $version と表示されるはずです。古いバージョンなら、削除してもらいましょう。';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'このコピーは Kryfo $version です。友だちの画面にも同じバージョンが表示されるはずです。';
  }

  @override
  String sharePageVersion(String version) {
    return 'これは Kryfo $version です。最初に開いたときに同じバージョンが表示されます。';
  }

  @override
  String get sharePageAfter => 'インストール後は、ダウンロードしたファイルを削除し、このWi-Fiの設定も削除してください。';

  @override
  String get shareDeskOwnUnchecked => 'まだ公開版と照合していません。Tor につながると Kryfo が照合します。';

  @override
  String get shareDeskOwnOther => '公開版と一致しないため、Kryfo は渡しません。';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo は照合済みのインストーラーだけを渡します';

  @override
  String get shareWifiOffKryfoKept => '小さなWi-Fiはオフに戻りました。誰がダウンロードしたかは Kryfo に何も残りません。';

  @override
  String get shareShowMyQr => 'QRを見せて追加してもらう';

  @override
  String get shareStopped => '共有を止めました';

  @override
  String get shareStoppedZero => '今回は誰もダウンロードしませんでした。小さなWi-Fiはオフに戻りました。';

  @override
  String get shareStoppedZeroOwn => '今回は誰もダウンロードしませんでした。テザリングはまだオンです。いつでも設定からオフにできます。';

  @override
  String get shareStoppedLeft => '共有画面を離れたので、Kryfoは共有を止めました。進行中のダウンロードには終わるまで2分ありました。';

  @override
  String get shareStoppedLock => 'Kryfoがロックされたので、共有を止めました。進行中のダウンロードには終わるまで2分ありました。';

  @override
  String get shareStoppedGuess => '間違ったリンクが何度も試されたので、安全のためKryfoは止まりました。もう一度始めると新しいコードになります。';

  @override
  String get shareStartAgain => 'もう一度始める';

  @override
  String get shareFailedHead => 'スマホがWi-Fiを開始しませんでした';

  @override
  String get shareFailedLine => 'テザリングや別のWi-Fi共有がすでにオンだと起こります。オフにしてから、もう一度試してください。';

  @override
  String get shareFileInstead => '代わりにアプリのファイルを送る';

  @override
  String shareSignedSize(String size) {
    return '$size · Kryfoの署名入り';
  }

  @override
  String get shareFileLine => 'Quick ShareとBluetoothはインターネットなしで使えます。インストールしたら、一緒に4つの単語を確認してください。';

  @override
  String get shareChooseApp => 'アプリを選ぶ';

  @override
  String get shareUsbLine => 'USBメモリやカードを入れて、選んでください。Kryfoはアプリのファイルと、4つの単語を書いた短いメモを保存します。';

  @override
  String get shareUsbNoteHint => '4つの単語と確認の仕方';

  @override
  String get shareChooseWhere => '保存先を選ぶ';

  @override
  String get shareUsbPlace => 'USBメモリかカード';

  @override
  String get shareSaveToUsb => 'USBに保存';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfoを$placeにコピーしています';
  }

  @override
  String get shareKeepPlugged => '終わるまで挿したままにしてください。';

  @override
  String shareSavedTo(String place) {
    return '*$place*に保存しました';
  }

  @override
  String get shareSavedLater => 'あとで受け取る人へ：アプリをインストールして、4つの単語がメモと同じか確認してください。';

  @override
  String shareNoSpace(String place) {
    return '$placeの空きが足りません';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfoには$need必要です。空きは$freeです。';
  }

  @override
  String get shareSaveFailed => 'Kryfoはそこに保存できませんでした';

  @override
  String get shareSaveFailedLine => 'USBメモリかカードが抜けたのかもしれません。もう一度試すか、別の場所を選んでください。';

  @override
  String get shareChooseAnother => '別の場所を選ぶ';

  @override
  String shareNoteTitle(String version) {
    return 'Android用 Kryfo $version';
  }

  @override
  String shareNoteHow(String file) {
    return '$fileをインストールして開いてください。Kryfoは最初に開いたときに4つの単語を表示します。次の単語のはずです：';
  }

  @override
  String get shareNoteSame => 'F-Droid、GitHub、kryfo.appのどのコピーも同じ単語を表示します。違う単語なら使わずに削除してください。';

  @override
  String shareWordsSaid(String words) {
    return '4つの単語：$words';
  }

  @override
  String get sharePageFriend => 'Kryfoが共有されています。インターネット不要です。';

  @override
  String sharePageDownload(String size) {
    return 'Kryfoをダウンロード · $size';
  }

  @override
  String get sharePageForAndroid => 'Androidスマホ用';

  @override
  String get sharePageForAndroidNewer => 'Androidスマホ用。このファイルは新しいスマホ用です。古いスマホで「アプリはインストールされていません」と出たら、あとでkryfo.appかF-DroidからKryfoを入手してください。';

  @override
  String get sharePageThen => 'そのあと';

  @override
  String get sharePageStep1 => 'ブラウザに聞かれたら「保存」をタップ';

  @override
  String get sharePageStep2 => 'ファイルを開き、このブラウザからのインストールを許可';

  @override
  String get sharePageStep3 => 'Kryfoを開き、共有してくれた人と4つの単語を確認';

  @override
  String get sharePageWordsLabel => '共有してくれた人のKryfoはこの4つの単語を表示します';

  @override
  String get sharePageWordsLine => 'Kryfoを最初に開いたときに表示されます。違う単語なら使わずに削除してください。';

  @override
  String sharePageVerifier(String start, String end) {
    return 'AppVerifierをお持ちですか？フィンガープリントは$startで始まり、$endで終わります。';
  }

  @override
  String get sharePageIosA => 'このページはAndroidスマホ用のKryfoです。';

  @override
  String get sharePageIosB => 'iPhoneはApp Storeからしかアプリをインストールできません。';

  @override
  String get shareRxIsReal => 'これは本物のKryfo？';

  @override
  String get shareRxCompare => 'この*4つの単語*を比べて';

  @override
  String get shareRxLine => '共有してくれた人にも同じ4つの単語が見えています。単語で取り違えに気づけます。本物だと確かめるには、相手自身のWi-Fiかケーブルで受け取ってください。';

  @override
  String get shareRxSigned => 'F-Droid、GitHub、kryfo.app のどの Android 版でも同じ単語です';

  @override
  String get shareRxDifferent => '違う単語なら使わないでください。削除して、Kryfoを入手し直してください。';

  @override
  String get shareRxTheyDont => '一致しない';

  @override
  String get shareRxTheyMatch => '一致する';

  @override
  String get shareRxWelcome => '*Kryfo*へようこそ';

  @override
  String get shareRxWelcomeLine => '単語が一致しました。設定しましょう。';

  @override
  String get shareRxSetUp => 'Kryfoを設定';

  @override
  String get shareGiveOfflinePc => 'このパソコンからオフラインで渡す';

  @override
  String get shareKryfoWindows => 'Windows 版 Kryfo';

  @override
  String get shareKryfoLinux => 'Linux 版 Kryfo';

  @override
  String get shareKryfoAndroid => 'Android スマホ版 Kryfo';

  @override
  String get shareDeskPickLine => 'このパソコンから直接、近くの人に Kryfo を渡せます。アプリストアも、間に入る人もいりません。';

  @override
  String get shareDeskSmallWifi => '小さなWi-Fiを作る';

  @override
  String get shareDeskSmallHintWin => 'このパソコンと相手だけのもので、公共の場所でいちばん安全です。Windows で作れないときは、ホットスポットの設定を開きます。';

  @override
  String get shareDeskSmallHintLinux => 'このパソコンと相手だけのもので、公共の場所でいちばん安全です。';

  @override
  String get shareDeskLan => 'このWi-Fiやネットワークで';

  @override
  String get shareDeskLanHint => 'ほかのパソコン向け。リンクを開いて、ダウンロードします。';

  @override
  String get shareDeskLanPhones => 'Androidスマホは、小さなWi-FiかUSBメモリで受け取ります。これならこのネットワーク上の誰もファイルをすり替えられません。';

  @override
  String get shareDeskLanPhonesUsb => 'AndroidスマホはUSBメモリで受け取ります。これならこのネットワーク上の誰もファイルをすり替えられません。';

  @override
  String get sharePageAndroidLan => 'このパソコンは、Android 版 Kryfo を自分のWi-FiかUSBメモリでしか渡しません。これなら共有ネットワーク上の誰もファイルをすり替えられません。友だちにどちらかを頼んでください。';

  @override
  String get shareDeskReplaceHead => '同じ名前のファイルを置き換えますか？';

  @override
  String get shareDeskReplaceLine => 'このフォルダーには同じ名前のファイルがすでにあります。Kryfoのコピーに置き換わります。';

  @override
  String get shareDeskReplace => '置き換える';

  @override
  String get shareDeskUsb => 'USBメモリかフォルダーに保存';

  @override
  String get shareDeskWhat => 'このパソコンが渡せるもの';

  @override
  String get shareDeskReady => '準備完了';

  @override
  String get shareDeskNoCopy => 'このパソコンにはまだインストーラーのコピーがありません';

  @override
  String get shareDeskAndroidRow => 'Android スマホ';

  @override
  String get shareDeskAndroidGet => 'このパソコンにはまだありません。Tor 経由で一度だけ取得します。';

  @override
  String get shareDeskMakingLine => 'このパソコンと相手のスマホだけのものです。数秒で終わります。';

  @override
  String get shareDeskOnlyTwo => 'このパソコンと相手のスマホだけのものです。インターネットにはつながっていません。';

  @override
  String get shareDeskOnlineLine => 'このパソコンと相手のスマホだけのものです。接続中は、相手がこのパソコンのインターネットを使えます。';

  @override
  String get shareDeskLeftWifi => 'このパソコンは、このために自分のWi-Fiから離れました。共有をやめるとまたつながります。';

  @override
  String get shareDeskStepWin => 'ステップ 1/2 · Windows のホットスポット';

  @override
  String get shareDeskTurnOnWin => 'Windows でモバイル ホットスポットをオンに';

  @override
  String get shareDeskWinLine => 'このパソコンのWi-Fiでは Kryfo 用のネットワークを作れません。Windows なら、スイッチひとつで作れます。';

  @override
  String get shareDeskWinStep2 => 'モバイル ホットスポットをオンにする';

  @override
  String get shareDeskWinOn => 'モバイル ホットスポットがオンです';

  @override
  String get shareDeskWinWaiting => 'モバイル ホットスポットを待っています';

  @override
  String get shareDeskWinJoin => '相手は Windows がそこに表示する名前とパスワードでつなぎます。このパソコンがオンラインなら、接続中はそのインターネットを使えます。';

  @override
  String get shareDeskOnWifi => 'このWi-Fiで';

  @override
  String get shareDeskFirewall => 'Kryfo がこのネットワークにアクセスしてよいか Windows が尋ねます。プライベート ネットワークを選んでください。';

  @override
  String get shareDeskOnlyNetwork => 'このネットワークだけです。インターネットからはアクセスできません。';

  @override
  String get shareDeskOnlySmall => 'この小さなWi-Fiだけです。';

  @override
  String get shareDeskNewLink => 'この画面を開くたびに、リンクは新しくなります。';

  @override
  String get shareDeskPublicHint => 'カフェなどの公共Wi-Fiでは、小さなWi-Fiを作るかUSBメモリを使ってください。';

  @override
  String get shareDeskPublicHintUsb => 'カフェなどの公共Wi-Fiでは、USBメモリを使ってください。';

  @override
  String get shareDeskCanGet => '相手が受け取れるもの · 4つの単語を確かめる';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command は $hex で始まります';
  }

  @override
  String get shareDeskSameAndroid => 'F-Droid、GitHub、kryfo.app のどの Android 版でも同じ単語です';

  @override
  String shareDeskPhonesSee(String name) {
    return 'リンクを開いたスマホには「このパソコンには $name しかありません」と表示されます。';
  }

  @override
  String get shareDeskKeepOpen => '相手が終わるまで、このウィンドウを開いたままにしてください。';

  @override
  String get shareDeskBlockedHead => '相手の端末がこのパソコンにつながりません';

  @override
  String get shareDeskBlockedWin => '同じWi-Fiにいるか確かめてください。Windows が Kryfo について尋ねたら、プライベート ネットワークで許可してください。';

  @override
  String get shareDeskBlockedLinux => 'このパソコンのファイアウォールが Kryfo を止めているかもしれません。許可するか、USBメモリを使ってください。';

  @override
  String get shareDeskUseUsb => '代わりにUSBメモリを使う';

  @override
  String get shareDeskUseUsbShort => 'USBメモリを使う';

  @override
  String get shareDeskPublicHead => 'このネットワークでは共有できません';

  @override
  String get shareDeskPublicLine => 'ここではこのパソコンにインターネットからアクセスできるため、Kryfo はページを開きません。小さなWi-Fiを作るかUSBメモリを使ってください。';

  @override
  String get shareDeskPublicLineUsb => 'ここではこのパソコンにインターネットからアクセスできるため、Kryfo はページを開きません。USBメモリを使ってください。';

  @override
  String get shareDeskOfflineHead => 'このパソコンはどのネットワークにもつながっていません';

  @override
  String get shareDeskOfflineLine => 'Wi-Fiにつなぐか、小さなWi-Fiを作るか、USBメモリを使ってください。';

  @override
  String get shareDeskOfflineLineUsb => 'Wi-Fiかネットワークにつなぐか、USBメモリを使ってください。';

  @override
  String get shareDeskFailedHead => 'このパソコンはWi-Fiを始められませんでした';

  @override
  String get shareDeskFailedLine => 'Wi-Fiが使用中か、オフになっているかもしれません。もう一度試すか、このWi-Fiで共有してください。';

  @override
  String get shareDeskNoPageHead => 'Kryfo がページを開けませんでした';

  @override
  String get shareDeskNoPageLine => 'もう一度試してください。続くようならUSBメモリを使ってください。';

  @override
  String get shareDeskPageOff => 'ページは閉じ、ポートも閉じました。';

  @override
  String get shareDeskWinOffLine => 'Kryfo のページは閉じました。終わったら Windows の設定でモバイル ホットスポットをオフにしてください。';

  @override
  String get shareDeskStoppedZero => '今回は誰もダウンロードしませんでした。ページは閉じ、ポートも閉じました。';

  @override
  String get shareDeskUsbLine => '保存するものを選び、次にUSBメモリかフォルダーを選んでください。4つの単語を書いた短いメモも一緒に入ります。';

  @override
  String get shareDeskNoteHint => '4つの単語とハッシュのコマンド';

  @override
  String get shareDeskTotal => '合計';

  @override
  String get shareDeskChooseFolder => 'フォルダーを選ぶ';

  @override
  String get shareDeskOpenFolder => 'フォルダーを開く';

  @override
  String get shareDeskSavedLater => 'あとで受け取る人へ：実行する前に、ファイルの4つの単語かハッシュをメモと比べてください。';

  @override
  String get shareDeskSpaceFewer => 'ファイルのチェックを外すか、別の場所を選んでください。';

  @override
  String get shareDeskSpaceOther => '別の場所を選んでください。';

  @override
  String get shareDeskPickFewer => 'ファイルを減らす';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version、オフラインで受け渡し';
  }

  @override
  String get shareDeskNoteCheck => '実行やインストールの前にファイルを確かめてください。パソコン用ファイルの SHA-256 ハッシュは下と同じ文字で始まります。Android 用ファイルは、Kryfo を初めて開いたときに4つの単語を表示します。';

  @override
  String get shareDeskNoCopyHead => 'このパソコンにはまだインストーラーのコピーがありません';

  @override
  String get shareDeskNoCopyWin => 'セットアップ ファイルでインストールすると、Kryfo はコピーを残します。zip 版や古いインストールにはありません。';

  @override
  String get shareDeskNoCopyLinux => '取得した tar.gz を install.sh に渡すと、Kryfo はコピーを残します。';

  @override
  String get shareDeskStillAndroid => 'それでも Android スマホ版 Kryfo は渡せます。';

  @override
  String get shareDeskGetAndroidLine => 'Tor 経由で取得すれば、Android スマホ版 Kryfo を渡せます。';

  @override
  String get shareDeskGetAndroid => 'Android 版を取得';

  @override
  String get shareDeskOtherTitle => 'ほかのバージョンを取得';

  @override
  String get shareDeskOtherHead => '*Tor 経由で*取得';

  @override
  String get shareDeskOtherHeadRunning => '*Tor 経由で*取得中';

  @override
  String get shareDeskOtherLine => 'Kryfo のリリースページから取得します。どのファイルも、残す前に Kryfo のチェックサムと署名鍵で確かめます。';

  @override
  String get shareDeskOtherKeep => 'そのあいだも Kryfo は使えます。';

  @override
  String get shareDeskOtherTor => 'この Kryfo のバージョンのファイルだけです。勝手には始まりません。';

  @override
  String shareDeskAlready(String size) {
    return 'このパソコンにあります · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · ほとんどのスマホ';

  @override
  String get shareDeskAndroidOlder => 'Android · 古いスマホ';

  @override
  String get shareDeskMostHint => '小さいほうのファイル、ほとんどのスマホ向け';

  @override
  String get shareDeskChecked => '確認済み';

  @override
  String get shareDeskNext => '次';

  @override
  String get shareDeskNotKept => '残していません';

  @override
  String get shareDeskConnecting => 'Tor 経由で接続中';

  @override
  String shareDeskOf(int done, String total) {
    return '$done / $total';
  }

  @override
  String get shareDeskFetchSig => 'Kryfo の署名がないため削除しました';

  @override
  String get shareDeskFetchHash => 'Kryfo のチェックサムと一致しないため削除しました';

  @override
  String get shareDeskFetchSpace => 'このパソコンの空き容量が足りません';

  @override
  String get shareDeskFetchNet => '接続が切れました。もう一度試すと、止まったところから続けます。';

  @override
  String get shareDeskStoppedGetting => '止めました。もう一度試すと、止まったところから続けます。';

  @override
  String get shareDeskGetThem => '取得する';

  @override
  String get shareDeskStopGetting => '取得をやめる';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name をダウンロード · $size';
  }

  @override
  String get sharePageAlsoHere => 'こちらもあります：';

  @override
  String get sharePageBeforeRun => '実行する前に';

  @override
  String get sharePageCheckPs => 'PowerShell でファイルを確かめてください：';

  @override
  String get sharePageCheckTerm => 'ターミナルでファイルを確かめてください：';

  @override
  String sharePageHashStarts(String hex) {
    return 'ハッシュは $hex で始まります。友だちの画面にも同じものが、この4つの単語と一緒に表示されています：';
  }

  @override
  String get sharePageSmartScreen => 'Windows が PC を保護したと表示することがあります。「詳細情報」を選び、次に「実行」を選んでください。';

  @override
  String get sharePageDiffStart => '始まりが違う？実行しないでください。削除してください。';

  @override
  String sharePageOnlyComputer(String name) {
    return 'このパソコンには $name しかありません。';
  }

  @override
  String get sharePageAskAndroid => '友だちに、まず Android 版を取得してもらうか、別の方法でアプリのファイルを送ってもらってください。';

  @override
  String get shareRxBadHead => 'このコピーは使わないで';

  @override
  String get shareRxBadLine => '今すぐ削除してください。そのあと、kryfo.app、F-Droid、または信頼できる人からKryfoを入手してください。';

  @override
  String get shareRxDelete => 'このアプリを削除';

  @override
  String get shareRxCompareAgain => 'もう一度比べる';

  @override
  String get shareRxRedHead => 'このコピーはKryfoの署名ではありません';

  @override
  String get shareRxRedLine => 'この4つの単語はKryfoのものではありません。使わないでください。削除して、Kryfoを入手し直してください。';

  @override
  String shareRxRedCard(String words) {
    return 'Kryfo本来の単語は$wordsです。F-Droid、GitHub、kryfo.appのどのコピーでも同じです。';
  }

  @override
  String get shareAppFile => 'アプリのファイルを送る';

  @override
  String get shareWordsAskLine => '相手のKryfoに表示される4つの単語を読み上げてもらいましょう。こちらがあなたの単語です。';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '写真を$n枚保存しました',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '動画を$n本保存しました',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '写真と動画を$n件保存しました',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$total件中$saved件を保存しました。残りはビューアで開いて保存できます。';
  }

  @override
  String photoQualityAbout(String size) {
    return '約$size';
  }

  @override
  String get voiceHowTitle => 'しくみ';

  @override
  String get voiceHowWhat => 'ボイスメッセージが文字になり、それぞれのすぐ下で読めます。';

  @override
  String get voiceHowHere => 'すべてこのスマホの中で動き、ネットがなくても使えます。聞いた内容がどこかに送られることはありません。';

  @override
  String get voiceHowHereDesk => 'すべてこのパソコンの中で動き、ネットがなくても使えます。聞いた内容がどこかに送られることはありません。';

  @override
  String voiceHowSize(String size) {
    return '音声モデル Whisper は約$sizeです。そのおかげで、ネットなしで多くの言語を聞き取れます。ダウンロードは一度だけで、設定を変えない限り Wi-Fi のときだけです。';
  }

  @override
  String voiceHowDelete(String model) {
    return '削除するには、「$model」の横にあるごみ箱をタップします。作成済みの文字起こしは残ります。';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいメッセージが$n件',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$c件のチャットに新しいメッセージが$m件',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'ウィンドウを閉じたとき';

  @override
  String get desktopCloseKeep => '実行を続ける';

  @override
  String get desktopCloseQuit => 'Kryfoを終了';

  @override
  String get desktopCloseKeepLine => 'Kryfoはトレイに残り、メッセージは届き続けます。';

  @override
  String get desktopCloseQuitLine => 'Kryfoは終了します。もう一度開くとメッセージが届きます。';

  @override
  String get desktopStartRowWindows => 'Windowsと一緒にKryfoを起動';

  @override
  String get shareInChat => 'Kryfoのチャットで送る';

  @override
  String get shareInChatHint => '最新のKryfoを使っていて、手渡しできる連絡先へ';

  @override
  String get shareChatLimit => 'ファイルは50 MBまでです。Kryfo自身のアプリファイルだけはそれを超えられます。';

  @override
  String shareChatAppTitle(String version) {
    return 'Android版Kryfo $version';
  }

  @override
  String get shareChatAppPlain => 'Android版Kryfo';

  @override
  String get shareChatNeedsLatest => '最新のKryfoが必要です';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$nameがこれを受け取るには最新のKryfoが必要です。アップデート後にもう一度お試しください。';
  }

  @override
  String get shareChatUnknown => '相手からメッセージが届くと、Kryfoがバージョンを確認できます';

  @override
  String shareChatUnknownLine(String name) {
    return '$nameからメッセージが届くと、Kryfoがバージョンを確認できます。その後もう一度お試しください。';
  }

  @override
  String get shareChatCantTake => '相手のKryfoはアプリファイルを受け取れません';

  @override
  String get shareChatOnPhone => 'スマホで開いてください';

  @override
  String get shareChatNotSent => 'このコピーの署名を確認できなかったため、ここに残ります。';

  @override
  String shareChatSending(int done, int total) {
    return '送信中 · $done / $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'ダウンロード · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done / $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return '空き容量が足りません。$need必要で、空きは$freeです。';
  }

  @override
  String shareChatWords(String words) {
    return '4つの単語: $words';
  }

  @override
  String get shareChatSave => '保存';

  @override
  String get shareChatPass => '手渡しする';

  @override
  String get shareChatInstallLine => '保存したファイルは「ファイル」アプリからインストールできます。';

  @override
  String get shareChatRefused => 'このファイルはKryfoの署名ではなかったため、Kryfoが削除しました。';

  @override
  String get linkConfirmTitle => 'スマホで確認してください';

  @override
  String get linkConfirmLine => 'スマホでKryfoを開いてください。このパソコンがまだリンクされていると確認されると、ここからメッセージを送れます。';

  @override
  String get devicesLinkOwnWarning => '自分のもので、いま目の前にあるパソコンだけをリンクしてください。リンクした相手は、あなたのメッセージをすべて読んで送ることができます。';

  @override
  String get devicesNewComputerNotice => '新しいパソコンがリンクされました';

  @override
  String get devicesNewComputerShade => 'このパソコンはあなたのメッセージを読んで送れます。心当たりがなければ、Kryfoを開いて削除してください。';

  @override
  String get notesSyncedWithDevices => 'あなたの端末と同期済み';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $versionの準備ができました';
  }

  @override
  String get pcUpdateReadyLine => 'ダウンロードと確認が済みました。更新のためKryfoを再起動します。';

  @override
  String get pcUpdateNow => '更新';

  @override
  String get pcUpdateLater => '後で';

  @override
  String get pcUpdateRefused => 'このダウンロードは署名済みのリリースと一致しなかったため、何もインストールしていません。ダウンロードページからKryfoを入手してください。';

  @override
  String get pcUpdateNoFolder => 'ここではKryfoが自分のフォルダを更新できません。新しいバージョンはダウンロードページにあります。';

  @override
  String get pcUpdateCouldNotStart => '更新を開始できませんでした。少ししてからもう一度お試しください。';

  @override
  String get findNameRow => '@nameで探す';

  @override
  String get findNameRowLine => '公開名で相手を探します';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => '3文字以上の英数字を入力してください';

  @override
  String get settingsCantStop => 'Kryfo が防げないこと';

  @override
  String get cantStopLede => 'Kryfo の各機能は、説明どおりに動きます。ここでは、それぞれの機能が届かないところを説明します。';

  @override
  String get cantStopShotsHead => 'チャット、グループ、ルームでのスクリーンショットのブロック';

  @override
  String get cantStopShotsA11y => '画面の読み取りを許可したアプリ（ユーザー補助アプリ）は、引き続きチャットを読み取れます。';

  @override
  String get cantStopShotsMod => 'root 化または改造されたスマホ、またはブロックを無視するよう改変された Kryfo。';

  @override
  String get cantStopShotsDesk => 'Linux のパソコンではスクリーンショットをブロックできません。Windows では「AIとスクリーンショットをブロック」で防げます。';

  @override
  String get cantStopAiHead => 'AIとスクリーンショットをブロック';

  @override
  String get cantStopAiA11y => 'Android 8〜13 では、画面へのアクセスを許可したアプリ（ユーザー補助）は引き続き Kryfo を読み取れます。Android 14 以降は、TalkBack のような本来のユーザー補助ツールだけが読み取れます。';

  @override
  String get cantStopAiGemini => 'Gemini の新しい画面操作機能（Android 16、一部の Pixel と Galaxy）は、あなたが選んだアプリでしか動かず、Kryfo はそこに含まれません。まだテストはできていません。';

  @override
  String get cantStopAiKeyboard => 'キーボードアプリは、どのアプリでも同じように、Kryfo で入力する内容も見ています。信頼できるキーボードを使ってください。';

  @override
  String get cantStopAiDesk => 'Windows では Recall と画面キャプチャがブロックされます。Linux ではブロックできません。';

  @override
  String get cantStopIconHead => 'アプリアイコンを隠す';

  @override
  String get cantStopIconApps => 'スマホの他のアプリからは、Kryfo がインストールされていることが引き続き見えます。';

  @override
  String get cantStopIconAndroid => 'Android 自体のダイアログや確認画面に、アプリ名が表示されることがあります。';

  @override
  String get cantStopDeviceHead => 'リンクした端末の削除';

  @override
  String get cantStopDeviceKept => '誰かに改ざんされた端末には、すでに届いたメッセージが残ることがあります。';

  @override
  String get cantStopCleanHead => '写真と動画のクリーンアップ';

  @override
  String get cantStopCleanMarks => '見えない透かしや、カメラのセンサー固有の指紋は写真に残ります。';

  @override
  String get cantStopCleanShown => '写っているもの（顔、場所、映り込み）もそのまま残ります。';

  @override
  String get cantStopPassHead => 'パソコンのパスフレーズ';

  @override
  String get cantStopPassGuess => 'Kryfo のフォルダをコピーした人は、自分のパソコンでパスフレーズを試せます。ランダムな単語が4つ以上なら持ちこたえますが、短いパスフレーズでは持ちこたえられません。';

  @override
  String get cantStopOnSite => 'kryfo.app で読む';

  @override
  String get trayVideoDeskLine => 'パソコンからは動画を元の画質で送ります。';

  @override
  String get fileNeedsTor => '大きなファイルは Tor 経由で送ります。Tor につながったらタップして送信してください。';

  @override
  String get shareKryfoOlder => '古いスマホ用 Kryfo';

  @override
  String get sharePickFirst => 'まず上のほうを選んでください。インストールできなければ、もう一方を。';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return '先に入手 · $size';
  }

  @override
  String get shareOlderHint => '最初のものが入らないスマホ用';

  @override
  String get shareFetchSpacePhone => 'このスマホの空き容量が足りません';

  @override
  String shareGetFirstAbout(String size) {
    return '先に入手 · 約 $size';
  }

  @override
  String get nameOfferTitle => '@nameを取る';

  @override
  String get nameOfferLine => '名前で追加してもらえます';

  @override
  String get nameOfferYours => 'あなたの@name';

  @override
  String handleRemoveLock(Object handle) {
    return '30日間、誰も@$handleを取得できません。';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handleを外しました';
  }

  @override
  String get handleListOff => 'オフ：正確な@nameを入力すれば、これまでどおり追加できます。';

  @override
  String get handleListOn => 'オン：検索で一部を入力すると、あなたの@nameが表示されます。';

  @override
  String get handleTakeBack => '最近手放した名前です。取り戻せるのはあなただけです。';

  @override
  String get contactWhoTheyAre => 'この人について';

  @override
  String get contactWordsAreTheirs => 'この人の3つの単語。安全番号で本人であることを確かめられます。';
}
