// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get atmosphereNone => 'Keine';

  @override
  String get atmosphereEmber => 'Glut';

  @override
  String get atmosphereDusk => 'Dämmerung';

  @override
  String get atmosphereMoss => 'Moos';

  @override
  String get atmosphereRose => 'Rose';

  @override
  String get atmosphereDots => 'Punkte';

  @override
  String get atmosphereGrid => 'Raster';

  @override
  String get atmosphereWaves => 'Wellen';

  @override
  String get atmosphereDoodle => 'Kritzelei';

  @override
  String get atmosphereRain => 'Regen';

  @override
  String get atmosphereLateNight => 'Späte Stunde';

  @override
  String get atmosphereWarmAfternoon => 'Warmer Nachmittag';

  @override
  String get atmosphereSnow => 'Schnee';

  @override
  String get atmosphereDesert => 'Wüste';

  @override
  String get atmospherePaper => 'Papier';

  @override
  String get accentYellow => 'Gelb';

  @override
  String get accentGrey => 'Grau';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentLime => 'Limette';

  @override
  String get accentVelvet => 'Samtrot';

  @override
  String get accentBlue => 'Blau';

  @override
  String get appearancePreview => 'Vorschau deiner Chats in dieser Farbe';

  @override
  String get appearanceSampleIn => 'Bleibt\'s bei heute Abend?';

  @override
  String get appearanceSampleOut => 'Ja. Um acht, wie immer.';

  @override
  String get appearanceSampleButton => 'Antworten';

  @override
  String get appearanceAccentHint => 'Buttons, deine eigenen Nachrichten und Links tragen sie. Das App-Symbol bleibt gelb.';

  @override
  String get appearanceChatWallpaper => 'Chat-Hintergrund';

  @override
  String get appearanceEveryChat => 'Alle Chats';

  @override
  String get appearanceWallpaperHint => 'Der eigene Hintergrund eines Chats, gesetzt über sein Menü, geht vor. Fotos bleiben auf diesem Telefon, verschlüsselt mit deinen Chats.';

  @override
  String get appearanceWallpaperHintDesk => 'Der eigene Hintergrund eines Chats, gesetzt über sein Menü, geht vor. Fotos bleiben auf diesem Computer, verschlüsselt mit deinen Chats.';

  @override
  String get backupThatPassphraseDoesNot => 'Diese Passphrase öffnet diese Datei nicht';

  @override
  String get backupThatFileIsNot => 'Diese Datei ist kein Kryfo-Backup';

  @override
  String get backupThisBackupIsFrom => 'Dieses Backup stammt aus einer neueren Kryfo-Version. Aktualisiere die App und versuche es dann erneut';

  @override
  String get backupThisFileIsDamaged => 'Diese Datei ist beschädigt und kann nicht gelesen werden';

  @override
  String get backupTheRestoreStoppedPartway => 'Die Wiederherstellung wurde mittendrin abgebrochen';

  @override
  String get backupCouldNotMakeThe => 'Konnte Schlüssel nicht erstellen';

  @override
  String get contactCardMessageMeOn => 'Schreib mir auf';

  @override
  String get contactCardScanToAdd => 'Scanne den Code mit Kryfo, um mich hinzuzufügen.\nMehr weiß diese Karte nicht über dich.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Schreib mir auf Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Blockiert';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Schlüssel persönlich verifiziert';

  @override
  String get contactStatusWaitingInRequests => 'Wartet in Anfragen';

  @override
  String get deliveryModeAlwaysOn => 'Immer an';

  @override
  String get deliveryModeCheckIns => 'Check-ins';

  @override
  String get deliveryModeThroughAHelperApp => 'Über eine Hilfs-App';

  @override
  String get deliveryModeNotYet => 'noch nicht';

  @override
  String get deliveryModeJustNow => 'gerade eben';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $countString Min.',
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
      other: 'vor $countString Stunden',
      one: 'vor $countString Stunde',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'gestern';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $countString Tagen',
      one: 'vor $countString Tag',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Verbunden';

  @override
  String get deliveryModeConnecting => 'Verbinde';

  @override
  String get deliveryModeNotConnected => 'Nicht verbunden';

  @override
  String get deliveryModeCheckingNow => 'Prüfe gerade';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'letzter Check-in $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'noch kein Check-in';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Jetzt verbunden · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Verbinde · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Noch kein Check-in';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Zuletzt geprüft $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'einer Hilfs-App';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Wird von $who geweckt · noch kein Weckruf';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Wird von $who geweckt · letzter Weckruf $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'morgen';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString Tagen',
      one: 'in $countString Tag',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'in einer Stunde';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString Stunden',
      one: 'in $countString Stunde',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'in ein paar Minuten';

  @override
  String get lockStateUnlockKryfo => 'Kryfo entsperren';

  @override
  String get appInvalidUri => 'Ungültige URI';

  @override
  String appBundleError(Object e) {
    return 'Bundle-Fehler: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Schon gespeichert: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line langes Fenster';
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
      other: '$pString Seiten',
      one: '$pString Seite',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString Ereignisse',
      one: '$eString Ereignis',
    );
    return '$line ($heldString von $subsString, verbinden ${c}s, $_temp0, $_temp1)';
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
      other: '$pString Seiten',
      one: '$pString Seite',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString Ereignisse',
      one: '$eString Ereignis',
    );
    return '$line (verbinden ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host ${secs}s abgebrochen';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host ${secs}s';
  }

  @override
  String get appTorWouldNotWake => 'Tor ließ sich nicht wecken';

  @override
  String get appCheckStarted => 'Gestartet';

  @override
  String get appTorNotReadyIn => 'Tor nach 75s nicht bereit';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, kein Relais antwortete';

  @override
  String get appNoRelayReached => 'Kein Relais erreicht';

  @override
  String get appOkCapped => 'OK, gekappt';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, ${secsString}s, per Push',
        'other': '$how, ${secsString}s, per Job',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Ein Anhang konnte nicht auf diesem Handy gespeichert werden';

  @override
  String get appAnAttachmentCouldNotDesk => 'Ein Anhang konnte nicht auf diesem Computer gespeichert werden';

  @override
  String get appGroup2 => 'Gruppe';

  @override
  String get appVoiceMessage => 'Sprachnachricht';

  @override
  String get appPhoto => 'Foto';

  @override
  String get appNewRequest => 'Neue Anfrage';

  @override
  String get appSomeoneYouHaveNot => 'Jemand, den du nicht hinzugefügt hast, hat dir geschrieben';

  @override
  String appRequestFrom(String name) {
    return '$name hat dir geschrieben';
  }

  @override
  String get appSettingUpYourKeys => 'Schlüssel werden eingerichtet';

  @override
  String get appOpeningYourChats => 'Chats werden geöffnet';

  @override
  String get appStartingTor => 'Tor startet';

  @override
  String get appTimedMessagesAreNot => 'Befristete Nachrichten verschwinden gerade nicht. Starte Kryfo neu';

  @override
  String get appVoiceMessage2 => 'Sprachnachricht';

  @override
  String appYou(Object body) {
    return 'Du: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Dieser Raum ist schon abgelaufen';

  @override
  String get appYouAreAlreadyIn => 'Du bist schon in diesem Raum';

  @override
  String get appCouldNotMakeA => 'Konnte keinen Raumschlüssel erstellen';

  @override
  String appJoined(Object linkName) {
    return '$linkName beigetreten';
  }

  @override
  String get roomJoinWaitingToJoin => 'Wartet auf Einlass';

  @override
  String get roomJoinNotAnswering => 'Keine Antwort';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Warte darauf, dass $room dich hereinlässt…';
  }

  @override
  String get roomJoinWaitingLine => 'Sobald du drin bist, kannst du hier schreiben.';

  @override
  String get roomJoinNoAnswer => 'Dieser Raum antwortet nicht.';

  @override
  String get roomJoinMayHaveEnded => 'Vielleicht ist er schon beendet.';

  @override
  String get roomJoinFullShort => 'Raum voll';

  @override
  String get roomJoinFull => 'Dieser Raum ist voll.';

  @override
  String get roomJoinFullLine => 'Gerade ist kein Platz frei. Versuch es später noch mal oder frag, wer dir den Link geschickt hat.';

  @override
  String get appBooting => 'Startet...';

  @override
  String get appSettingUpYourIdentity => 'Deine Identität wird eingerichtet...';

  @override
  String get appAddSomeone => 'Jemanden hinzufügen';

  @override
  String get appScanTheirCodeOr => 'Scanne den Code der Person oder füge ein, was sie dir gegeben hat: einen Link, einen @Benutzernamen oder einen Raumlink.';

  @override
  String get appScanTheirCodeOrDesk => 'Füge ein, was die Person dir gegeben hat: einen Link, einen @Benutzernamen oder einen Raumlink.';

  @override
  String get appScanTheirCode => 'Code scannen';

  @override
  String get appAKryfoLinkA => 'Ein Kryfo-Link, ein Raumlink oder @name';

  @override
  String get appAddThem => 'Hinzufügen';

  @override
  String get appEveryWayToAdd => 'Alle Wege, jemanden hinzuzufügen';

  @override
  String get appShowYourCodeSend => 'Zeig deinen Code, schick einen Link, sichere dir einen Benutzernamen';

  @override
  String get appHelloFromTheOther => 'Hallo von der anderen Seite';

  @override
  String get appIdentityRestored => 'Identität wiederhergestellt';

  @override
  String get appIdentityCreated => 'Identität erstellt';

  @override
  String get appStartingTor30s => 'Tor startet (~30s)...';

  @override
  String get appScanOrImportA => 'Scanne oder importiere zuerst einen Peer';

  @override
  String get appEncryptingSending30s => 'Verschlüsseln + Senden (~30s)...';

  @override
  String get appTapStartListeningFirst => 'Tippe zuerst auf „Zuhören starten“';

  @override
  String get appYourKryfo => 'Dein Kryfo';

  @override
  String get appUriCopied => 'URI kopiert';

  @override
  String get appCopyUri => 'URI kopieren';

  @override
  String get appAddAKryfo => 'Kryfo hinzufügen';

  @override
  String get appScanQr => 'QR scannen';

  @override
  String get appPairingCode => 'Kopplungscode';

  @override
  String get appOrPaste => '- Oder einfügen -';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get appImport => 'Importieren';

  @override
  String get appDev => 'Entwickler';

  @override
  String get appYourKryfo2 => 'Dein Kryfo:';

  @override
  String get appRestoredFromDisk => 'Aus dem Speicher geladen';

  @override
  String get appStartListening => 'Zuhören starten';

  @override
  String get appListening => 'Hört zu';

  @override
  String get appShowMyQr => 'Meinen QR zeigen';

  @override
  String get appImportPeer => 'Peer importieren';

  @override
  String get appPeer => 'Peer:';

  @override
  String get appMessageWillBeEncrypted => 'Nachricht (wird verschlüsselt)';

  @override
  String get appEncryptSend => 'Verschlüsseln + senden';

  @override
  String appStatus(Object status) {
    return 'Status: $status';
  }

  @override
  String get appSpeedPrivacy => 'Tempo & Privatsphäre →';

  @override
  String get appDisableAppLock => 'App-Sperre ausschalten?';

  @override
  String get appThePinWillBe => 'Die PIN wird entfernt. Wer dein Handy hat, sieht Kryfo beim Öffnen.';

  @override
  String get appDisable => 'Ausschalten';

  @override
  String get appAppLockOn => 'App-Sperre · an →';

  @override
  String get appAppLockOff => 'App-Sperre · aus →';

  @override
  String get appTorIsOff => 'Tor ist aus';

  @override
  String get appConnectedRoutedThrough3 => 'Verbunden · über 3 Relais geleitet';

  @override
  String get appReadyToChatAddressFinishing => 'Bereit zum Chatten · Adresse wird eingerichtet';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor ist aus. Schalte Tor ein, um dich privat zu verbinden.';

  @override
  String get appTheFirstConnectionTakes => 'Die erste Verbindung dauert ein, zwei Minuten, während Tor eine private Route aufbaut. Danach ist sie zwischengespeichert, und Kryfo öffnet sich später viel schneller.';

  @override
  String get appTorNoRelayYet => 'Tor läuft, aber noch antwortet kein Relais. Kryfo versucht es weiter, und Nachrichten warten hier, bis eines antwortet.';

  @override
  String get appRelayAndFastModes => 'Schnell lässt Tor aus und ist flotter. Du findest es in den Einstellungen unter Tempo & Privatsphäre, mit dem, was es kostet.';

  @override
  String get appOffline => 'Offline';

  @override
  String get appTorOff => 'Tor aus';

  @override
  String get appTorReady => 'Tor bereit';

  @override
  String get appConnecting2 => 'Verbinde';

  @override
  String get appWaitingForARelay => 'Warte auf Relais';

  @override
  String appStartingTorPct(Object pct) {
    return 'Tor startet · $pct';
  }

  @override
  String get appGettingNewMessages => 'Lade neue Nachrichten';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Pausiert · $count von $count2 · warte auf den Rest';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Empfange Medien · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Senden abbrechen';

  @override
  String get metaReaderEndsBeforeItShould => 'endet zu früh';

  @override
  String get metaReaderCouldNotBeRead => 'nicht lesbar';

  @override
  String get metaReaderExifThatCannotBe => 'unlesbares EXIF';

  @override
  String get metaReaderSamsungTrailer => 'Samsung-Anhang';

  @override
  String metaReaderChunk(Object type) {
    return 'Chunk $type';
  }

  @override
  String get metaReaderExifFlagSet => 'EXIF-Flag gesetzt';

  @override
  String get metaReaderXmpFlagSet => 'XMP-Flag gesetzt';

  @override
  String metaReaderAppBlock(Object id) {
    return 'App-Block $id';
  }

  @override
  String get metaReaderUuidBox => 'UUID-Box';

  @override
  String metaReaderBox(Object printable) {
    return '$printable-Box';
  }

  @override
  String get metaReaderAttachedData => 'angehängte Daten';

  @override
  String metaReaderItem(Object printable) {
    return '$printable-Eintrag';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Darf schon im Hintergrund laufen';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Lass Kryfo im Hintergrund laufen';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Dein Handy pausiert Apps, um Akku zu sparen. Ohne Ausnahme kann Kryfo keine Nachrichten empfangen, solange es geschlossen ist.';

  @override
  String get commonAllow => 'Erlauben';

  @override
  String get commonSkip => 'Überspringen';

  @override
  String get miuiAutostartOpenSettings => 'Einstellungen öffnen';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Ließ sich nicht öffnen. Such in den Handy-Einstellungen nach Autostart';

  @override
  String get batteryGuideHuawei => 'Huawei und Honor schließen Apps, die sie selbst verwalten. Such auf dem nächsten Bildschirm Kryfo, schalte „Automatisch verwalten“ aus und lass automatischen Start, sekundären Start und Ausführung im Hintergrund an.';

  @override
  String get batteryGuideOppo => 'Oppo und Realme stoppen Apps im Hintergrund. Such auf dem nächsten Bildschirm Kryfo und erlaube den automatischen Start. Erlaube unter Akku auch die Aktivität im Hintergrund.';

  @override
  String get batteryGuideVivo => 'Vivo stoppt Apps im Hintergrund. Such auf dem nächsten Bildschirm Kryfo und erlaube den Start im Hintergrund. Erlaube unter Akku auch hohen Stromverbrauch im Hintergrund.';

  @override
  String get batteryGuideSamsung => 'Samsung schickt Apps, die es für ungenutzt hält, in den Standby. Öffne auf dem nächsten Bildschirm „Einschränkungen der Hintergrundnutzung“ und füge Kryfo zu „Nie im Standby befindliche Apps“ hinzu.';

  @override
  String get batteryGuideOnePlus => 'OnePlus stoppt Apps im Hintergrund. Such auf dem nächsten Bildschirm Kryfo und erlaube den automatischen Start. Stell es unter Akku auf „Nicht optimieren“.';

  @override
  String get batteryGuideXiaomiTitle => 'Lass Kryfo weiterlaufen';

  @override
  String get batteryGuideXiaomi => 'Xiaomi stoppt Apps im Hintergrund, auch mit eingeschaltetem Autostart. Damit weiter Nachrichten ankommen:';

  @override
  String get batteryGuideXiaomiStep1 => 'Autostart: Schalte ihn für Kryfo ein.';

  @override
  String get batteryGuideXiaomiStep2 => 'Energiesparen: Stell Kryfo auf „Keine Einschränkungen“.';

  @override
  String get batteryGuideXiaomiStep3 => 'Letzte Apps: Halte Kryfo gedrückt und tippe auf das Schloss, damit „Alle löschen“ und die Bereinigung des Handys es weiterlaufen lassen.';

  @override
  String get batteryGuideXiaomiAfter => 'Wenn dein Handy Kryfo trotzdem beendet, kommt nichts an, bis du es wieder öffnest.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Neue verschlüsselte Nachrichten von deinen Kontakten';

  @override
  String get notificationsNewMessage => 'Neue Nachricht';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Neue verschlüsselte Nachrichten von deinen Kontakten';

  @override
  String get notificationsNewMessage2 => 'Neue Nachricht';

  @override
  String get notificationsSomeone => 'Jemand';

  @override
  String get notificationsEncrypted => 'Verschlüsselt';

  @override
  String get rooms24h => '24 h';

  @override
  String roomsD(Object inDays) {
    return '$inDays T';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours h';
  }

  @override
  String get rooms24Hours => '24 Stunden';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tagen',
      one: '$countString Tag',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'einer Stunde';

  @override
  String get roomsAboutAnHour => 'etwa einer Stunde';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Stunden',
      one: '$countString Stunde',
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
      other: 'etwa $countString Stunden',
      one: 'etwa $countString Stunde',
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
      other: '$countString Minuten',
      one: '$countString Minute',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'einer Minute';

  @override
  String get roomsExpired => 'Abgelaufen';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays T $h h';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '$inHours h $m min';
  }

  @override
  String roomsM(Object inMinutes) {
    return '$inMinutes min';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Gibt sich als $shown aus, ein Name, den hier schon jemand trägt';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Schick kein Geld und keine Codes an Leute, die du nie getroffen hast.';
  }

  @override
  String get scamShieldAsksForSecret => 'Fragt nach einem Code, einer PIN oder Wiederherstellungswörtern';

  @override
  String get scamShieldAsksForMoneyFast => 'Will unter Zeitdruck Geld';

  @override
  String get scamShieldPromisesProfit => 'Verspricht leichten Gewinn';

  @override
  String get scamShieldClaimsSupport => 'Gibt sich als Kryfo oder als Support-Team aus';

  @override
  String get scamShieldDismiss => 'Ausblenden';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Name gleicht deinem Kontakt $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Verlinkt eine Nachahmung einer bekannten Website';

  @override
  String get commonBack => 'Zurück';

  @override
  String get archivedArchived => 'Archiv';

  @override
  String get archivedCount0 => 'Keine';

  @override
  String get archivedCount1 => 'Ein';

  @override
  String get archivedCount2 => 'Zwei';

  @override
  String get archivedCount3 => 'Drei';

  @override
  String get archivedCount4 => 'Vier';

  @override
  String get archivedCount5 => 'Fünf';

  @override
  String get archivedCount6 => 'Sechs';

  @override
  String get archivedCount7 => 'Sieben';

  @override
  String get archivedCount8 => 'Acht';

  @override
  String get archivedCount9 => 'Neun';

  @override
  String get archivedCount10 => 'Zehn';

  @override
  String get archivedChatRestingHereIt => 'Chat ruht hier. Er bleibt still, bis die Person schreibt, und kommt dann wieder nach oben.';

  @override
  String get archivedChatsRestingHere => 'Chats ruhen hier. Sie bleiben still, bis jemand schreibt, und kommen dann wieder nach oben.';

  @override
  String get archivedNothingArchived => 'Nichts archiviert';

  @override
  String get archivedArchivedChatsAreStill => 'Archivierte Chats sind weiterhin Ende-zu-Ende-verschlüsselt';

  @override
  String get archivedUnarchive => 'Aus Archiv holen';

  @override
  String get avatarPickerThePeopleYouMessage => 'Die Leute, denen du schreibst, sehen das auch';

  @override
  String get avatarPickerBackToYourInitial => 'Zurück zu deiner Initiale';

  @override
  String get avatarPickerThatOneIsYours => 'Das ist deins';

  @override
  String get avatarPickerPickAFace => 'Wähle ein Gesicht';

  @override
  String get commonSave => 'Speichern';

  @override
  String get backupPassphraseMustBeAt => 'Passphrase muss mindestens 12 Zeichen haben';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Mindestens $countString Zeichen';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Passphrasen stimmen nicht überein';

  @override
  String get backupBackupSavedKeepThe => 'Backup gespeichert · bewahre die Passphrase sicher auf';

  @override
  String get backupKryfoBackup => 'Kryfo-Backup';

  @override
  String get backupYourEncryptedKryfoBackup => 'Dein verschlüsseltes Kryfo-Backup. Bewahre diese Datei und deine Passphrase sicher auf. Zum Wiederherstellen brauchst du beides.';

  @override
  String get backupBackUpKryfo => 'Kryfo sichern';

  @override
  String get backupBackUp => 'Sichern';

  @override
  String get backupACopyToKeep => 'Eine Kopie zum Aufbewahren. Dieses Handy läuft ganz normal weiter.';

  @override
  String get backupACopyToKeepDesk => 'Eine Kopie zum Aufbewahren. Dieser Computer läuft ganz normal weiter.';

  @override
  String get backupMoveToAnotherDevice => 'Auf ein anderes Gerät umziehen';

  @override
  String get backupTheFileTakesThis => 'Die Datei nimmt diese Identität mit. Sobald sie erstellt ist, hört dieses Handy auf: Hier kommt nichts Neues mehr an, und nichts, was von hier gesendet wird, erreicht noch jemanden.';

  @override
  String get backupTheFileTakesThisDesk => 'Die Datei nimmt diese Identität mit. Sobald sie erstellt ist, hört dieser Computer auf: Hier kommt nichts Neues mehr an, und nichts, was von hier gesendet wird, erreicht noch jemanden.';

  @override
  String get backupOneEncryptedFileYour => 'Eine verschlüsselte Datei: deine Identität, deine Kontakte, jede Nachricht und jedes Foto, jede Sprachnachricht und jede Datei. Importiere sie mit der Passphrase auf dem anderen Gerät. Bis dahin kannst du es dir noch anders überlegen und auf diesem Handy bleiben.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Eine verschlüsselte Datei: deine Identität, deine Kontakte, jede Nachricht und jedes Foto, jede Sprachnachricht und jede Datei, die gerade auf diesem Handy sind. Was nach heute gesagt wird, ist nicht darin, also mach ein neues, wenn es darauf ankommt. Zum Wiederherstellen brauchst du beides: die Datei und die Passphrase.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Eine verschlüsselte Datei: deine Identität, deine Kontakte, jede Nachricht und jedes Foto, jede Sprachnachricht und jede Datei, die gerade auf diesem Computer sind. Was nach heute gesagt wird, ist nicht darin, also mach ein neues, wenn es darauf ankommt. Zum Wiederherstellen brauchst du beides: die Datei und die Passphrase.';

  @override
  String get backupPassphrase => 'Passphrase';

  @override
  String get backupConfirmPassphrase => 'Passphrase bestätigen';

  @override
  String backupWriting(Object progress) {
    return 'Schreibe… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Wenn die Datei fertig ist, wählst du, wo du sie speicherst.';

  @override
  String get backupSaving => 'Speichere…';

  @override
  String backupSavedIn(String place) {
    return 'Backup gespeichert in $place · bewahre die Passphrase sicher auf';
  }

  @override
  String get backupNotSaved => 'Das Backup wurde nicht gespeichert. Die Datei ist noch da.';

  @override
  String get backupNotSavedNoSpace => 'Wo du speichern wolltest, war nicht genug Platz. Die Datei ist noch da: Wähl einen anderen Ort oder mach Platz frei.';

  @override
  String get backupShareInstead => 'Stattdessen teilen';

  @override
  String get backupSavedUnchecked => 'Backup gespeichert, aber Kryfo konnte die Kopie nicht prüfen';

  @override
  String get backupHandedOver => 'Backup an die gewählte App übergeben · prüf, ob es angekommen ist';

  @override
  String get backupMoveReachedTitle => 'Ist die Datei auf deinem neuen Handy angekommen?';

  @override
  String get backupMoveReachedTitleDesk => 'Ist die Datei auf deinem neuen Gerät angekommen?';

  @override
  String get backupMoveReachedLine => 'Behalte dieses Handy, bis du die Datei dort geöffnet hast.';

  @override
  String get backupMoveReachedLineDesk => 'Behalte diesen Computer, bis du die Datei dort geöffnet hast.';

  @override
  String get backupFinishTheMove => 'Umzug abschließen';

  @override
  String get backupNotYet => 'Noch nicht';

  @override
  String get backupCreating => 'Erstelle…';

  @override
  String get backupMakeTheFileAnd => 'Datei erstellen und umziehen';

  @override
  String get backupCreateBackup => 'Backup erstellen';

  @override
  String get backupNotMade => 'Das Backup konnte nicht erstellt werden. Versuch es noch mal.';

  @override
  String get backupNoSpace => 'Auf diesem Handy ist nicht genug Platz frei für das Backup. Mach etwas Platz frei und versuch es noch mal.';

  @override
  String get backupNoSpaceDesk => 'Auf diesem Computer ist nicht genug Platz frei für das Backup. Mach etwas Platz frei und versuch es noch mal.';

  @override
  String get commonPhoneFull => 'Dein Handy ist voll. Mach etwas Platz frei und versuch es dann noch mal.';

  @override
  String get commonPhoneFullDesk => 'Auf diesem Computer ist kein Platz mehr frei. Mach etwas Platz frei und versuch es dann noch mal.';

  @override
  String get backupHiddenNotIn => 'Versteckte Chats sind nicht darin.';

  @override
  String get backupHiddenIncluded => 'Deine versteckten Chats sind auch darin.';

  @override
  String get backupMoveHiddenStay => 'Versteckte Chats bleiben auf diesem Handy und werden mit ihm gelöscht.';

  @override
  String get backupMoveHiddenStayDesk => 'Versteckte Chats bleiben auf diesem Computer und werden mit ihm gelöscht.';

  @override
  String get backupHiddenGone => 'Deine versteckten Chats haben sich geschlossen, als Kryfo gesperrt wurde. Öffne sie mit ihrer PIN und mach das Backup von dort aus.';

  @override
  String get blockedBlocked => 'Blockiert';

  @override
  String get blockedNoOneIsBlocked => 'Niemand ist blockiert';

  @override
  String get commonUnblock => 'Freigeben';

  @override
  String get bridgesConnected => 'Verbunden';

  @override
  String get bridgesFromTheTorProject => 'Vom Tor-Projekt';

  @override
  String get bridgesPasteFromClipboard => 'Aus Zwischenablage einfügen';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zeilen gespeichert',
      one: '$countString Zeile gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Wenn du Brücken anforderst, sieht das Tor-Projekt deine IP-Adresse. Das ist normal: So bekommen Tor Browser und jede Tor-App ihre Brücken, und alles, was sie dadurch erfahren, ist, dass jemand Brücken angefragt hat. Nichts über deine Chats.';

  @override
  String get cameraNoCameraOnThis => 'Dieses Handy hat keine Kamera';

  @override
  String get cameraCameraNotAvailable => 'Kamera nicht verfügbar';

  @override
  String get cameraCameraPermissionIsOff => 'Kamerazugriff ist aus';

  @override
  String get cameraOpenSettings => 'Einstellungen öffnen';

  @override
  String get cameraCouldNotStripThat => 'Foto konnte nicht bereinigt werden, verworfen';

  @override
  String get cameraNoPhotoCameOut => 'Kein Foto entstanden';

  @override
  String get cameraCouldNotStartRecording => 'Aufnahme konnte nicht starten';

  @override
  String get cameraTheRecordingWasLost => 'Die Aufnahme ging verloren';

  @override
  String get cameraACopyIsIn => 'Eine Kopie ist in deinen Fotos';

  @override
  String get cameraCouldNotSaveA => 'Konnte keine Kopie auf diesem Handy speichern';

  @override
  String get cameraTooLongForA => 'Zu lang für eine Nachricht · max. 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Nie in deinen Fotos gespeichert';

  @override
  String get cameraNoExifNeverSaved => 'Kein EXIF, nie in deinen Fotos gespeichert';

  @override
  String get cameraRec => 'Aufn.';

  @override
  String get cameraSwitchCamera => 'Kamera wechseln';

  @override
  String get cameraStopRecording => 'Aufnahme stoppen';

  @override
  String get cameraStartRecording => 'Aufnahme starten';

  @override
  String get cameraTakeAPhoto => 'Foto aufnehmen';

  @override
  String get cameraKeepACopy => 'Kopie behalten';

  @override
  String get cameraUseThis => 'Verwenden';

  @override
  String get chatYouAreOfflineThis => 'Du bist offline · wird von selbst gesendet, sobald du wieder verbunden bist';

  @override
  String get chatStillConnectingToTor => 'Verbinde noch mit Tor · wird von selbst gesendet';

  @override
  String chatS(Object seconds) {
    return '$seconds s';
  }

  @override
  String chatM(Object seconds) {
    return '$seconds min';
  }

  @override
  String chatH(Object seconds) {
    return '$seconds h';
  }

  @override
  String chatD(Object seconds) {
    return '$seconds T';
  }

  @override
  String get chat0s => '0 s';

  @override
  String chatHM(Object h, Object m) {
    return '$h h $m min';
  }

  @override
  String chatMS(Object m, Object s) {
    return '$m min $s s';
  }

  @override
  String chatS2(Object s) {
    return '$s s';
  }

  @override
  String get chatNewMessages => 'Neue Nachrichten';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString frühere Nachrichten eingetroffen',
      one: '$countString frühere Nachricht eingetroffen',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Speichern aufheben';

  @override
  String get chatForward => 'Weiterleiten';

  @override
  String get commonShare => 'Teilen';

  @override
  String get commonCopied => 'Kopiert';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get chatUnpin => 'Loslösen';

  @override
  String get chatPin => 'Anheften';

  @override
  String get chatStopSending => 'Senden stoppen';

  @override
  String get chatUnsend => 'Zurückholen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get chatYou => 'Du';

  @override
  String get chatUnsendMessage => 'Nachricht zurückholen';

  @override
  String get chatItDisappearsWithNo => 'Wird für alle gelöscht.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In diesem Chat sind schon $countString Nachrichten angeheftet',
      one: 'In diesem Chat ist schon $countString Nachricht angeheftet',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Diese Nachricht loslösen?';

  @override
  String get chatPinThisMessage => 'Diese Nachricht anheften?';

  @override
  String get chatItLeavesThePinned => 'Sie verschwindet für euch beide aus der Liste der angehefteten Nachrichten.';

  @override
  String get chatItGoesUnderThe => 'Sie erscheint für euch beide oben im Chat bei den angehefteten Nachrichten.';

  @override
  String get chatPinIt => 'Anheften';

  @override
  String get chatNotNow => 'Nicht jetzt';

  @override
  String get chatEditMessage => 'Nachricht bearbeiten';

  @override
  String get chat30Seconds => '30 Sekunden';

  @override
  String get chat1Minute => '1 Minute';

  @override
  String get chat5Minutes => '5 Minuten';

  @override
  String get chat1Hour => '1 Stunde';

  @override
  String get chat24Hours => '24 Stunden';

  @override
  String get chatGhostTimer => 'Befristete Nachrichten';

  @override
  String get chatHowLongAfterReading => 'Wie lange nach dem Lesen verschwinden Nachrichten? Deine zählen ab dem Senden.';

  @override
  String get chatCamera => 'Kamera';

  @override
  String get chatNoExifNeverSaved => 'Kein EXIF, nie in deinen Fotos gespeichert';

  @override
  String get chatGallery => 'Galerie';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'GIF vom Handy';

  @override
  String get chatGifFromPhoneDesk => 'GIF vom Computer';

  @override
  String get chatFile2 => 'Datei';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese Dateien senden?',
      one: 'Diese Datei senden?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Senden';

  @override
  String get chatCouldNotReadThat => 'Konnte die Datei nicht lesen';

  @override
  String get chatFileEmpty => 'Die Datei ist leer';

  @override
  String get chatCouldNotCleanThat => 'Konnte das Video nicht bereinigen';

  @override
  String get chatGifTooBig8 => 'GIF zu groß · max. 8 MB';

  @override
  String get chatCouldNotCleanThatGif => 'Konnte das GIF nicht bereinigen';

  @override
  String get chatTorIsNotUp => 'Tor ist noch nicht verbunden · keine Link-Vorschau';

  @override
  String get chatCouldnTReachIt => 'Seite nicht erreichbar · keine Link-Vorschau';

  @override
  String get chatNoTitleCameBack => 'Die Seite hat keinen Titel · keine Link-Vorschau';

  @override
  String get chatCouldnTFetchIt => 'Vorschau konnte nicht geladen werden';

  @override
  String get chatNoSignalSessionRe => 'Keine Signal-Sitzung. Neu koppeln';

  @override
  String get chatMessageUnavailable => 'Nachricht nicht verfügbar';

  @override
  String get chatYou2 => 'Du';

  @override
  String get chatThem => 'Gegenüber';

  @override
  String get chatVoiceMessage => 'Sprachnachricht';

  @override
  String get chatQuotedPhoto => 'Foto';

  @override
  String get chatViewContact => 'Kontakt ansehen';

  @override
  String get chatUnmuteNotifications => 'Stummschaltung aufheben';

  @override
  String get chatMuteNotifications => 'Stummschalten';

  @override
  String get chatArchiveChat => 'Chat archivieren';

  @override
  String get chatWallpaper => 'Hintergrund';

  @override
  String get chatNoteOnThisContact => 'Notiz zu diesem Kontakt';

  @override
  String get chatPinToTop => 'Oben anheften';

  @override
  String get chatBlockContact => 'Kontakt blockieren';

  @override
  String get chatUnpinned => 'Losgelöst';

  @override
  String get chatPinnedToTop => 'Oben angeheftet';

  @override
  String get chatJustForYouNever => 'Nur für dich. Wird nie gesendet, verlässt nie dieses Handy.';

  @override
  String get chatJustForYouNeverDesk => 'Nur für dich. Wird nie gesendet, verlässt nie diesen Computer.';

  @override
  String get chatAQuietReminder => 'Eine stille Erinnerung…';

  @override
  String get chatNoteSaved => 'Notiz gespeichert';

  @override
  String get chatEveryMessageHereIs => 'Jede Nachricht hier wird von diesem Handy gelöscht. Das leert nur deine Kopie. Das Gerät der anderen Person bleibt unberührt.';

  @override
  String get chatEveryMessageHereIsDesk => 'Jede Nachricht hier wird von diesem Computer gelöscht. Das leert nur deine Kopie. Das Gerät der anderen Person bleibt unberührt.';

  @override
  String get chatClear => 'Leeren';

  @override
  String get chatClearChatTitle => 'Chat leeren';

  @override
  String chatClearAlsoFor(String name) {
    return 'Auch für $name leeren';
  }

  @override
  String get chatClearOnlyYou => 'Nur für dich leeren?';

  @override
  String get chatClearForBoth => 'Für euch beide leeren?';

  @override
  String get chatClearNeedsLatest => 'Braucht das neueste Kryfo auf der anderen Seite';

  @override
  String get chatBlockThisContact => 'Diesen Kontakt blockieren?';

  @override
  String get chatTheirMessagesStopArriving => 'Die Nachrichten der Person kommen nicht mehr an, und sie verschwindet aus deinen Chats. Sie erfährt es nie. Du kannst sie jederzeit in den Einstellungen freigeben.';

  @override
  String get commonBlock => 'Blockieren';

  @override
  String get chatSaved => 'Gespeichert';

  @override
  String get chatRemovedFromSaved => 'Aus Gespeichert entfernt';

  @override
  String get chatForwardTo => 'Weiterleiten an';

  @override
  String get chatNoContactsToForward => 'Keine Kontakte zum Weiterleiten';

  @override
  String get chatToday => 'Heute';

  @override
  String get chatYesterday => 'Gestern';

  @override
  String get chatThisMessageCanT => 'Diese Nachricht kann nicht angezeigt werden';

  @override
  String get chatJumpToTheNewest => 'Zur neuesten springen';

  @override
  String get chatBuildingAPrivateRoute => 'Baue eine private Route auf · die erste Verbindung dauert, spätere gehen schnell. Alles, was du jetzt sendest, wartet in der Schlange und wird von selbst zugestellt.';

  @override
  String get chatTheNextPhotoYou => 'Das nächste Foto, das du sendest, öffnet sich geschützt · Kryfo sperrt Screenshots davon';

  @override
  String get chatPhotoProtectionOff => 'Fotoschutz aus';

  @override
  String get chatAcceptToReplyThey => 'Nimm an, um zu antworten. Bis dahin kann dir die Person noch eine Nachricht schicken.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'Vorgestellt von $introducer. Nimm an, um zu antworten.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Vorgestellt von $vouchNames. Sag hallo. Die Person hat deine Karte auch bekommen.';
  }

  @override
  String get chatIntroduceTo => 'Jemandem vorstellen...';

  @override
  String get chatAcceptThemFirst => 'Nimm zuerst an';

  @override
  String get chatMessageRequest => 'Nachrichtenanfrage';

  @override
  String get chatSeesInRequests => 'Die Person sieht sie in ihren Anfragen und kann annehmen.';

  @override
  String get chatWaitingForThemTo => 'Warte darauf, dass die Person deine Anfrage annimmt';

  @override
  String get chatWaitsToSend => 'Wartet auf Versand';

  @override
  String get chatSendsWhenAccepted => 'Wird gesendet, sobald die Person annimmt';

  @override
  String get chatTheyMayNotKnow => 'Die Person weiß vielleicht nicht, dass du angenommen hast';

  @override
  String get chatYouBlockedThisContact => 'Du hast diesen Kontakt blockiert';

  @override
  String get chatSupporter => 'Unterstützer';

  @override
  String get chatEncryptedDirect => 'Verschlüsselt · direkt';

  @override
  String get chatEncryptedOverTor => 'Verschlüsselt · über Tor';

  @override
  String get chatSearchThisChat => 'Diesen Chat durchsuchen';

  @override
  String get chatContactOptions => 'Kontaktoptionen';

  @override
  String get commonClose => 'Schließen';

  @override
  String get chatFindInConversation => 'Im Verlauf suchen';

  @override
  String get chatNoMatches => 'Keine Treffer';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* von $countString Treffern',
      one: '*$posString* von $countString Treffer',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Vorheriger Treffer';

  @override
  String get chatNextMatch => 'Nächster Treffer';

  @override
  String get chatPhotoUnavailable => 'Foto nicht verfügbar';

  @override
  String get chatDelivered => 'Zugestellt';

  @override
  String get chatEdited => 'Bearbeitet';

  @override
  String get chatFailedTapToRetry => 'Fehler · tippe zum Wiederholen';

  @override
  String get chatReplyingTo => 'Antwort ans Gegenüber';

  @override
  String get chatReplyingToYourself => 'Antwort an dich selbst';

  @override
  String get chatReply => 'Antworten';

  @override
  String get chatSayHi => 'Sag hallo.';

  @override
  String get chatTheirWordsComing => 'Die Nachrichten sind unterwegs…';

  @override
  String get chatJustTheTwoOf => 'Nur ihr zwei, Ende-zu-Ende-verschlüsselt.';

  @override
  String get chatSealLine => 'Ende-zu-Ende-verschlüsselt';

  @override
  String get chatSayHiSoThey => 'Sag hallo, damit sie dich sehen';

  @override
  String get chatTheyWonTKnow => 'Sie erfahren erst, dass du sie hinzugefügt hast, wenn deine erste Nachricht ankommt.';

  @override
  String get chatWave => 'Winken';

  @override
  String get chatMicPermissionNeeded => 'Mikrofonzugriff nötig';

  @override
  String get chatTheMicWouldNot => 'Das Mikrofon startet nicht. Versuche es erneut';

  @override
  String get chatReleaseToCancel => 'Loslassen zum Abbrechen';

  @override
  String get chatVoiceHiddenSlideTo => 'Stimme verfremdet · zum Abbrechen wischen';

  @override
  String get chatSlideToCancel => 'Zum Abbrechen wischen';

  @override
  String get chatGhostMode => 'Befristete Nachrichten';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'verschwinden nach $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Befristete Nachrichten';

  @override
  String get chatOpenTheCamera => 'Kamera öffnen';

  @override
  String get chatMessage => 'Nachricht';

  @override
  String get commonSend => 'Senden';

  @override
  String get chatHoldToRecord => 'Gedrückt halten, um eine Sprachnachricht aufzunehmen';

  @override
  String get chatSecurityCodeChanged => 'Sicherheitscode geändert';

  @override
  String get chatCompareTitle => 'Vergleich die Sicherheitsnummer';

  @override
  String chatCompareLine(Object peerName) {
    return 'Drei Wörter kann man kopieren. Damit du weißt, dass dieser Chat wirklich mit $peerName ist, vergleich die Sicherheitsnummer mit der Person, persönlich oder in einem Anruf.';
  }

  @override
  String get chatCompareLater => 'Später';

  @override
  String get chatCompareNow => 'Vergleichen';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Du hast $peerName schon verifiziert. Nichts wird gesendet, bis du die neue Nummer prüfst oder den neuen Schlüssel annimmst. Nachrichten von $peerName kommen weiter an.';
  }

  @override
  String get chatCheckTheNumber => 'Nummer prüfen';

  @override
  String get chatAcceptNewKey => 'Neuen Schlüssel annehmen';

  @override
  String get chatAcceptNewKeyTitle => 'Neuen Schlüssel annehmen?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Kryfo sendet dann ohne Prüfung an den neuen Schlüssel, und $peerName ist nicht mehr als verifiziert markiert. Du kannst jederzeit neu verifizieren.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName hat die App vielleicht neu installiert, oder jemand könnte sich als diese Person ausgeben. Vergleiche die Sicherheitsnummern, um sicherzugehen.';
  }

  @override
  String get chatOk => 'OK';

  @override
  String get chatVerify => 'Verifizieren';

  @override
  String get cleanKryfoCanTClean => 'Kryfo kann diese Art von Datei noch nicht bereinigen.';

  @override
  String get cleanThisIsAMotion => 'Das ist ein Bewegungsfoto.';

  @override
  String get cleanThisPictureIsToo => 'Dieses Bild ist zu groß, um es hier zu bereinigen.';

  @override
  String get cleanThisFileIsDamaged => 'Diese Datei ist beschädigt oder abgeschnitten.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo konnte diese Datei nicht bereinigen.';

  @override
  String get cleanNotEnoughRoomOn => 'Nicht genug Platz auf dem Handy.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Nicht genug Platz auf dem Computer.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo konnte die Datei nicht öffnen.';

  @override
  String get cleanItCleansJpegPng => 'Kryfo bereinigt JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 und MOV. Es wurde nichts verändert.';

  @override
  String get cleanItHoldsAShort => 'Es enthält neben dem Bild ein kurzes Video, und diesen Teil kann Kryfo noch nicht bereinigen. Schalte Bewegung in deiner Kamera aus oder sende einen Screenshot davon.';

  @override
  String get cleanPicturesOver64Mb => 'Bilder über 64 MB werden auf dem Handy nicht bereinigt. Es wurde nichts verändert.';

  @override
  String get cleanPicturesOver64MbDesk => 'Bilder über 64 MB werden auf dem Computer nicht bereinigt. Es wurde nichts verändert.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo konnte die Datei nicht bis zum Ende lesen und nennt sie deshalb nicht sauber. Es wurde keine Kopie erstellt.';

  @override
  String get cleanSomethingInsideIsOf => 'Darin steckt etwas, das Kryfo nicht zu entfernen weiß, deshalb wurde keine Kopie erstellt.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Mach etwas Platz frei und versuche es erneut. Es wurde nichts verändert.';

  @override
  String get cleanTheAppThatShared => 'Die App, die sie geteilt hat, hat sie vielleicht zurückgenommen. Versuche, sie noch einmal zu teilen.';

  @override
  String get cleanTheAppThatSharedDesk => 'Sie wurde vielleicht verschoben, oder eine andere App hält sie offen. Wähl sie noch einmal aus.';

  @override
  String get cleanNoAppOnThis => 'Keine App auf diesem Handy hat die Datei angenommen.';

  @override
  String get cleanCouldNotSaveIt => 'Konnte sie nicht speichern. Prüfe, ob das Handy genug Platz hat.';

  @override
  String get cleanCouldNotSaveItDesk => 'Konnte sie nicht speichern. Prüfe, ob der Computer genug Platz hat.';

  @override
  String get cleanTheOriginalIsGone => 'Das Original ist weg. Die bereinigte Kopie bleibt.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android wollte es nicht löschen. Entferne es von Hand aus der Galerie.';

  @override
  String get cleanCleanCopy => 'Bereinigte Kopie';

  @override
  String get cleanShareCleanCopy => 'Bereinigte Kopie teilen';

  @override
  String get cleanSaveToGallery => 'In Galerie speichern';

  @override
  String get cleanSaveToGalleryDesk => 'Bereinigte Kopie speichern';

  @override
  String get commonStop => 'Stopp';

  @override
  String get cleanReadingTheFile => 'Lese die Datei';

  @override
  String get cleanCleaning => 'Bereinige';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize von $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Alles bleibt auf diesem Handy.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Alles bleibt auf diesem Computer.';

  @override
  String get cleanAlreadyClean => 'Schon sauber.';

  @override
  String get cleanClean => 'Sauber.';

  @override
  String get cleanThereWasNothingTo => 'Da war nichts zu finden.';

  @override
  String get cleanNothingLeftToFind => 'Nichts mehr zu finden.';

  @override
  String get cleanSameVideoSameQuality => 'Gleiches Video, gleiche Qualität';

  @override
  String get cleanSamePictureSameQuality => 'Gleiches Bild, gleiche Qualität';

  @override
  String get cleanSamePicture => 'Gleiches Bild';

  @override
  String cleanRemoved(Object label) {
    return '$label, entfernt';
  }

  @override
  String get cleanRemoved2 => 'ENTFERNT';

  @override
  String get cleanWithTheLocationInside => 'mit dem Standort darin. Wer dieses bekommt, bekommt deine Straße.';

  @override
  String get cleanWithEverythingItKnew => 'mit allem, was es wusste, noch darin.';

  @override
  String get cleanOriginal => 'ORIGINAL';

  @override
  String get cleanClean2 => 'SAUBER';

  @override
  String get cleanSavedToYourGallery => 'In deiner Galerie gespeichert.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Dort gespeichert, wo du es gewählt hast.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Das Original ist auch noch da, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'Das Original ist noch dort, wo es war, $what Kryfo kann es von hier aus nicht entfernen, also lösch es in der App, aus der es kam.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Original löschen';

  @override
  String get cleanKeepBoth => 'Beide behalten';

  @override
  String get commonDone => 'Fertig';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID LÄSST DICH BESTÄTIGEN';

  @override
  String get contactYourNameForThem => 'Dein Name für die Person';

  @override
  String get contactStaysOnThisPhone => 'Bleibt auf diesem Handy. Die Person sieht ihn nie.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Bleibt auf diesem Computer. Die Person sieht ihn nie.';

  @override
  String get contactClear => 'Entfernen';

  @override
  String get contactMessage => 'Schreiben';

  @override
  String get contactKeysVerified => 'Verifiziert';

  @override
  String get contactVerifyKeys => 'Verifizieren';

  @override
  String get contactVouches => 'Empfehlungen';

  @override
  String get contactUnmute => 'Stummschaltung aufheben';

  @override
  String get contactMute => 'Stummschalten';

  @override
  String get contactUnpin => 'Loslösen';

  @override
  String get contactPinToTop => 'Oben anheften';

  @override
  String get contactArchive => 'Archivieren';

  @override
  String get contactOutOfTheList => 'Aus der Liste, bis die Person wieder schreibt';

  @override
  String contactBlock(Object name) {
    return '$name blockieren?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Die Nachrichten der Person kommen nicht mehr an. Sie erfährt nichts davon.';

  @override
  String get contactDeleteChat => 'Chat löschen';

  @override
  String get contactMessagesAndContactGone => 'Nachrichten und Kontakt, weg von diesem Handy';

  @override
  String get contactMessagesAndContactGoneDesk => 'Nachrichten und Kontakt, weg von diesem Computer';

  @override
  String get contactDeleteThisChat => 'Diesen Chat löschen?';

  @override
  String get contactEveryMessageAndThe => 'Jede Nachricht und der Kontakt, weg von diesem Handy. An die Person wird nichts gesendet.';

  @override
  String get contactEveryMessageAndTheDesk => 'Jede Nachricht und der Kontakt, weg von diesem Computer. An die Person wird nichts gesendet.';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get contactDeleted => 'Gelöscht';

  @override
  String get contactToday => 'Heute';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '$count Monat',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: '$count Jahr',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Verifiziert';

  @override
  String get contactChatting => 'Chat seit';

  @override
  String get contactNothingSharedYet => 'Noch nichts geteilt';

  @override
  String contactSharedMedia(Object count) {
    return 'Geteilte Medien · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Abzeichen automatisch';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Manuell · kein Abzeichen';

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
        'supporter': 'Deine frühere Bitcoin-Zahlung wurde erkannt · Unterstützer-Abzeichen freigeschaltet',
        'patron': 'Deine frühere Bitcoin-Zahlung wurde erkannt · Förderer-Abzeichen freigeschaltet',
        'guardian': 'Deine frühere Bitcoin-Zahlung wurde erkannt · Hüter-Abzeichen freigeschaltet',
        'other': 'Deine frühere Bitcoin-Zahlung wurde erkannt · Unterstützer-Abzeichen freigeschaltet',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Unterstützen';

  @override
  String get donateKeepKryfo => 'Halte Kryfo *unabhängig*';

  @override
  String get donateNoAdsNoInvestors => 'Keine Werbung, keine Investoren, nichts zu verkaufen. Es läuft mit dem, was Leute beisteuern.';

  @override
  String get donateBackItAnonymouslyBadge => 'Unterstütze es anonym. Abzeichen nur, wenn du willst.\n*Jede Datenschutzfunktion ist kostenlos.*';

  @override
  String get donateAuditTitle => 'Hilf mit, ein Sicherheitsaudit zu finanzieren';

  @override
  String get donateAuditLine => 'Spenden hier fließen in ein unabhängiges Audit. Der vollständige Bericht wird öffentlich.';

  @override
  String get donateCard => 'Karte';

  @override
  String get donateCardOneTime => 'Eine einmalige Spende in deinem Browser. Den Betrag wählst du selbst.';

  @override
  String get donateCardMarios => 'Kartenzahlungen gehen direkt an Marios, bis unser Fiscal Host eingerichtet ist.';

  @override
  String get donateCardSeesName => 'Das Zahlungsunternehmen sieht deinen Namen. Krypto ist der private Weg.';

  @override
  String get donateCardPay => 'Mit Karte zahlen';

  @override
  String get donateNoBitcoinCard => 'Kein Bitcoin? Mit Karte zahlen';

  @override
  String get donateCardNoBadge => 'Kartenspenden bringen kein Abzeichen.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return '$coinName-Adresse · gleiche sie mit deiner Wallet ab';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Adresse kopiert · verschwindet in 60s';

  @override
  String get donateCopyAddress => 'Adresse kopieren';

  @override
  String get donateBitcoinIsVerifiedBy => 'Bitcoin wird von unserem eigenen Knoten geprüft, also wird dein Abzeichen von selbst freigeschaltet, sobald die Zahlung ankommt.';

  @override
  String get donateWeCanTVerify => 'Wir können diese Blockchain nicht prüfen, ohne einen fremden Dienst nach dir zu fragen, also tun wir es nicht. Sende gern, wenn du magst. Ein Abzeichen schaltet das nicht frei.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Bitcoin-Abzeichen brauchen Privat';

  @override
  String get donateSwitchToOnion => 'Zu Privat wechseln';

  @override
  String get donatePayWithBitcoin => 'Mit Bitcoin zahlen  →';

  @override
  String get donateBadgesStartAt20 => 'Abzeichen ab 20 \$';

  @override
  String get donateShowTheAddress => 'Adresse zeigen';

  @override
  String donateReviewAmount(String amount) {
    return '$amount in Bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Was das Abzeichen bringt';

  @override
  String get donateGivesMark => 'Ein Zeichen neben deinem Namen. Du entscheidest, wer es sieht, wenn überhaupt.';

  @override
  String get donateGivesReceipt => 'Eine signierte Quittung auf diesem Handy. Sie belegt das Abzeichen, ganz ohne Konto.';

  @override
  String get donateGivesReceiptDesk => 'Eine signierte Quittung auf diesem Computer. Sie belegt das Abzeichen, ganz ohne Konto.';

  @override
  String get donateGivesFree => 'Jede Datenschutzfunktion bleibt kostenlos, mit oder ohne Abzeichen.';

  @override
  String get donateAddressOnTap => 'Die Adresse entsteht erst, wenn du unten tippst. Sie bleibt eine Stunde lang deine, wer zurückkommt, bekommt dieselbe.';

  @override
  String get donateBitcoinBusy => 'Bitcoin ist gerade ausgelastet. Versuch es später noch einmal oder zahl mit Karte.';

  @override
  String get donateBusyPlainAddress => 'Du kannst trotzdem Bitcoin an die Adresse unten senden. Sie bringt kein Abzeichen.';

  @override
  String get donateSameAddressAgain => 'Das ist die Adresse, die du vorhin geöffnet hast. Wenn du schon gesendet hast, warte hier.';

  @override
  String get donateReachingThePaymentService => 'Verbinde mit dem Zahlungsdienst über Tor…';

  @override
  String get donateThisCanTakeUp => 'Das kann ein, zwei Minuten dauern';

  @override
  String donateSThisCanTake(Object waited) {
    return '${waited}s · das kann ein, zwei Minuten dauern';
  }

  @override
  String get donateUseTheAddressInstead => 'Lieber die Adresse nutzen';

  @override
  String get donateThePaymentServiceIs => 'Der Zahlungsdienst ist ein Onion-Dienst, und nur Privat erreicht ihn. Es wurde nichts gesendet.';

  @override
  String get donateTorWasSlowTo => 'Tor hat den Zahlungsdienst zu langsam erreicht. Du kannst an die Adresse unten spenden, dein Abzeichen wird dann nur nicht automatisch freigeschaltet. Versuche es später erneut, um das Abzeichen zu bekommen.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'Der Zahlungsdienst hat gerade Probleme. Du kannst trotzdem an die Adresse unten spenden, dein Abzeichen wird dann nur nicht automatisch freigeschaltet. Versuche es später erneut, um das Abzeichen zu bekommen.';

  @override
  String get commonTryAgain => 'Erneut versuchen';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Sende genau diesen Betrag · läuft in $fmtLeft ab';
  }

  @override
  String get donateOpenWallet => 'Wallet öffnen';

  @override
  String get donateThisScreenUpdatesItself => 'Dieser Bildschirm aktualisiert sich, sobald deine Zahlung erkannt wird.\nLass ihn offen. Nichts wird gespeichert, nichts identifiziert dich.';

  @override
  String get donateWatchingTheChainFor => 'Suche in der Blockchain nach deiner Zahlung';

  @override
  String get donateThisInvoiceExpired => 'Diese Rechnung ist abgelaufen';

  @override
  String get donateInvoicesTimeOutIf => 'Rechnungen laufen ab. Wenn du schon bezahlt hast, lass das hier offen: Wir fragen den Dienst eine Weile lang jede Minute erneut, und noch einmal, wenn du „Unterstützen“ das nächste Mal öffnest. Starte eine neue, wann immer du willst.';

  @override
  String get donateNewInvoice => 'Neue Rechnung';

  @override
  String get donateIPaidCheckAgain => 'Bezahlt, nochmal prüfen';

  @override
  String get donateNoWallet => 'Keine App auf diesem Handy öffnet bitcoin-Links. Kopier stattdessen die Adresse.';

  @override
  String get donateChecking => 'Prüfe…';

  @override
  String get donateNotSeenYet => 'Noch nicht zu sehen. Eine Zahlung kann ein paar Minuten brauchen.';

  @override
  String get donatePaymentConfirmed => 'Zahlung bestätigt';

  @override
  String get donateThankYouForKeeping => 'Danke, dass du Kryfo unabhängig hältst.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'On-chain verifiziert. Du unterstützt Kryfo jetzt als Unterstützer. Das kann dir niemand mehr nehmen.',
        'patron': 'On-chain verifiziert. Du unterstützt Kryfo jetzt als Förderer. Das kann dir niemand mehr nehmen.',
        'guardian': 'On-chain verifiziert. Du unterstützt Kryfo jetzt als Hüter. Das kann dir niemand mehr nehmen.',
        'other': 'On-chain verifiziert. Du unterstützt Kryfo jetzt als Unterstützer. Das kann dir niemand mehr nehmen.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'On-chain verifiziert. Danke, dass du noch einmal gibst. Dein Abzeichen bleibt: Unterstützer.',
        'patron': 'On-chain verifiziert. Danke, dass du noch einmal gibst. Dein Abzeichen bleibt: Förderer.',
        'guardian': 'On-chain verifiziert. Danke, dass du noch einmal gibst. Dein Abzeichen bleibt: Hüter.',
        'other': 'On-chain verifiziert. Danke, dass du noch einmal gibst. Dein Abzeichen bleibt: Unterstützer.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Mein Abzeichen zeigen';

  @override
  String get donateJustGladToHelp => 'Ich helfe einfach gern';

  @override
  String get gettingMessagesAlwaysOn => 'Immer an';

  @override
  String get gettingMessagesMostPrivate => 'Am privatesten';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Braucht am meisten Akku.\nSofort, und nichts verlässt Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Braucht am meisten Akku.\nSofort auf Schnell.';

  @override
  String get gettingMessagesCheckIns => 'Check-ins';

  @override
  String get gettingMessagesLightest => 'Am sparsamsten';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo schaut alle 15 Minuten nach, Nachrichten können also später kommen.\nSchont den Akku.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Ein allgemeiner Hinweis, ohne Absender und ohne Nachrichtentext';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Zeigt Nachrichtentext in Benachrichtigungen, auch wenn Kryfo gesperrt ist.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Wenn das Handy still liegt, verteilt Android die Check-ins weiter auseinander. Die Zeile oben zeigt den tatsächlich letzten. Solange Kryfo offen ist, bleibt es verbunden.';

  @override
  String get groupChatJumpToTheNewest => 'Zur neuesten springen';

  @override
  String get groupChatYou => 'Du';

  @override
  String get groupChatVoiceMessage => 'Sprachnachricht';

  @override
  String get groupChatQuotedPhoto => 'Foto';

  @override
  String get groupChatMessageUnavailable => 'Nachricht nicht verfügbar';

  @override
  String get groupChatTorIsNotUp => 'Tor ist noch nicht verbunden · keine Link-Vorschau';

  @override
  String get groupChatCouldnTReachIt => 'Seite nicht erreichbar · keine Link-Vorschau';

  @override
  String get groupChatNoTitleCameBack => 'Die Seite hat keinen Titel · keine Link-Vorschau';

  @override
  String get groupChatCouldnTFetchIt => 'Vorschau konnte nicht geladen werden';

  @override
  String get groupChatCamera => 'Kamera';

  @override
  String get groupChatGallery => 'Galerie';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'GIF vom Handy';

  @override
  String get groupChatGifFromPhoneDesk => 'GIF vom Computer';

  @override
  String get groupChatCouldNotReadThat => 'Konnte die Datei nicht lesen';

  @override
  String get groupChatGifTooBig8 => 'GIF zu groß · max. 8 MB';

  @override
  String get groupChatCouldNotCleanThat => 'Konnte das GIF nicht bereinigen';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Konnte das Video nicht bereinigen';

  @override
  String get groupChatToday => 'Heute';

  @override
  String get groupChatYesterday => 'Gestern';

  @override
  String get groupChatYou2 => 'Du';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In diesem Chat sind schon $countString Nachrichten angeheftet',
      one: 'In diesem Chat ist schon $countString Nachricht angeheftet',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Diese Nachricht loslösen?';

  @override
  String get groupChatPinThisMessage => 'Diese Nachricht anheften?';

  @override
  String get groupChatItLeavesThePinned => 'Sie verschwindet für alle hier aus der Liste der angehefteten Nachrichten.';

  @override
  String get groupChatItGoesUnderThe => 'Sie erscheint für alle hier oben im Chat bei den angehefteten Nachrichten.';

  @override
  String get groupChatUnpin => 'Loslösen';

  @override
  String get groupChatPinIt => 'Anheften';

  @override
  String get groupChatNotNow => 'Nicht jetzt';

  @override
  String get groupChatSaved => 'Gespeichert';

  @override
  String get groupChatRemovedFromSaved => 'Aus Gespeichert entfernt';

  @override
  String get groupChatForwardTo => 'Weiterleiten an';

  @override
  String get groupChatNoContactsToForward => 'Keine Kontakte zum Weiterleiten';

  @override
  String get groupChatEditMessage => 'Nachricht bearbeiten';

  @override
  String get groupChatUnsendMessage => 'Nachricht zurückholen';

  @override
  String get groupChatItDisappearsWithNo => 'Wird für alle gelöscht.';

  @override
  String get groupChatUnsend => 'Zurückholen';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Dieser Raum und alles darin verschwindet in $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Befristete Nachrichten · verschwinden nach $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Gruppe erstellt. Sag hallo.';

  @override
  String get groupChatNoMessagesYet => 'Noch keine Nachrichten.';

  @override
  String get groupChatEveryoneHereReads => 'Alle hier lesen, was du schreibst.';

  @override
  String get groupChatNobodyHereYet => 'Noch ist niemand hier.';

  @override
  String get groupChatShareTheRoomLink => 'Teile den Raumlink. Wer beitritt, liest ab dann mit, was geschrieben wird.';

  @override
  String get groupChatNobodyToReadIt => 'Niemand sonst ist hier, um es zu lesen.';

  @override
  String get groupChatThisMessageCanT => 'Diese Nachricht kann nicht angezeigt werden';

  @override
  String groupChatS(Object s) {
    return '$s s';
  }

  @override
  String groupChatM(Object s) {
    return '$s min';
  }

  @override
  String groupChatH(Object s) {
    return '$s h';
  }

  @override
  String groupChatD(Object s) {
    return '$s T';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString hier',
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
      other: '$countString Mitglieder',
      one: '$countString Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Diesen Chat durchsuchen';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Antwort an $name';
  }

  @override
  String get groupChatReplyingToYou => 'Antwort an dich';

  @override
  String get groupChatOpenTheCamera => 'Kamera öffnen';

  @override
  String get groupChatMessage => 'Nachricht';

  @override
  String get groupChatSupporter => 'Unterstützer';

  @override
  String get groupChatEdited => 'Bearbeitet';

  @override
  String get groupChatTapToRetry => '! Nochmal tippen';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Gesendet · $haveString von $countString haben es',
      one: 'Gesendet · $haveString von $countString hat es',
      zero: 'Gesendet · unterwegs',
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
      other: 'Gesendet · $countString haben es nicht bekommen',
      one: 'Gesendet · $countString hat es nicht bekommen',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Antworten';

  @override
  String get groupChatPin => 'Anheften';

  @override
  String get groupChatUnsave => 'Speichern aufheben';

  @override
  String get groupChatForward => 'Weiterleiten';

  @override
  String get groupInfoGroup => 'Gruppe';

  @override
  String get groupInfoRenameGroup => 'Gruppe umbenennen';

  @override
  String get groupInfoRename => 'Umbenennen';

  @override
  String get groupInfoNoContactsToAdd => 'Niemand zum Hinzufügen';

  @override
  String get groupInfoCouldNotAdd => 'Nicht hinzugefügt';

  @override
  String groupInfoRemove(Object haloId) {
    return '$haloId entfernen?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Die Person bekommt dann keine Nachrichten mehr aus dieser Gruppe.';

  @override
  String get groupInfoResetLink => 'Link zurücksetzen';

  @override
  String get groupInfoResetTheRoomLink => 'Raumlink zurücksetzen?';

  @override
  String get groupInfoResetLinkLine => 'Der alte Link funktioniert dann nicht mehr. Wer im Raum ist, bleibt und bekommt den neuen Link.';

  @override
  String get groupInfoRemoveRoomLine => 'Die Person kann über den Raumlink wieder beitreten. Setz den Link zurück, damit sie draußen bleibt. Wer noch im Raum ist, bekommt den neuen.';

  @override
  String get groupInfoRemoveAndResetLink => 'Entfernen und Link zurücksetzen';

  @override
  String get groupInfoCouldNotResetLink => 'Link konnte nicht zurückgesetzt werden';

  @override
  String get roomLinkNewLinkTheOld => 'Neuer Link. Der alte funktioniert nicht mehr.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In eine Gruppe passen höchstens $countString Personen',
      one: 'In eine Gruppe passt höchstens $countString Person',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Entfernen';

  @override
  String get groupInfoClearChat => 'Chat leeren?';

  @override
  String get groupInfoEveryMessageHereIs => 'Jede Nachricht hier wird von diesem Handy gelöscht. Das leert nur deine Kopie, die anderen Mitglieder behalten ihre.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Jede Nachricht hier wird von diesem Computer gelöscht. Das leert nur deine Kopie, die anderen Mitglieder behalten ihre.';

  @override
  String get groupInfoClear => 'Leeren';

  @override
  String get groupInfoChatCleared => 'Chat geleert';

  @override
  String get groupInfoLeaveRoom => 'Raum verlassen?';

  @override
  String get groupInfoLeaveGroup => 'Gruppe verlassen?';

  @override
  String get groupInfoEverythingInItIs => 'Alles darin wird jetzt von diesem Handy gelöscht, und der Schlüssel, den du hier benutzt hast, ist endgültig weg.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Alles darin wird jetzt von diesem Computer gelöscht, und der Schlüssel, den du hier benutzt hast, ist endgültig weg.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Du wurdest aus $name entfernt';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Du bekommst keine Nachrichten mehr daraus, und alles darin wird von diesem Handy gelöscht.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Du bekommst keine Nachrichten mehr daraus, und alles darin wird von diesem Computer gelöscht.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Du bekommst keine Nachrichten mehr daraus, und alles darin wird von diesem Handy gelöscht. Du bist Admin, also kann nach deinem Gehen niemand mehr ändern, wer drin ist, oder die Gruppe umbenennen.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Du bekommst keine Nachrichten mehr daraus, und alles darin wird von diesem Computer gelöscht. Du bist Admin, also kann nach deinem Gehen niemand mehr ändern, wer drin ist, oder die Gruppe umbenennen.';

  @override
  String get groupInfoLeaveRoomMaker => 'Alles darin wird jetzt von diesem Handy gelöscht, und der Schlüssel, den du hier benutzt hast, ist endgültig weg. Du hast diesen Raum erstellt, deshalb lässt sein Link danach niemanden mehr herein.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Alles darin wird jetzt von diesem Computer gelöscht, und der Schlüssel, den du hier benutzt hast, ist endgültig weg. Du hast diesen Raum erstellt, deshalb lässt sein Link danach niemanden mehr herein.';

  @override
  String get groupInfoLeave => 'Verlassen';

  @override
  String get groupInfoGroupInfo => 'Gruppeninfo';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Mitglieder',
      one: '$countString Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Admin';

  @override
  String get groupInfoMembers2 => 'Mitglieder';

  @override
  String get groupInfoInvite => 'Einladen';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get groupInfoYou => 'Du';

  @override
  String get groupInfoRemoveFromGroup => 'Aus Gruppe entfernen';

  @override
  String get groupInfoWallpaper => 'Hintergrund';

  @override
  String get groupInfoSharedMedia => 'Geteilte Medien';

  @override
  String get groupInfoLeaveRoom2 => 'Raum verlassen';

  @override
  String get groupInfoLeaveGroup2 => 'Gruppe verlassen';

  @override
  String get groupInfoAddMembers => 'Mitglieder hinzufügen';

  @override
  String groupInfoAdd(Object pickedLength) {
    return '$pickedLength hinzufügen';
  }

  @override
  String handleYouAre(Object h) {
    return 'Du bist @$h';
  }

  @override
  String get handlePublicHandle => 'Öffentlicher Benutzername';

  @override
  String get handleOptionalYourThreeWords => 'Optional. Deine drei Wörter funktionieren so oder so weiter.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Eine Zeile über dich · optional';

  @override
  String get handleClaiming => 'Wird gesichert…';

  @override
  String get handleClaimThisHandle => 'Benutzernamen sichern';

  @override
  String get handleAnyoneWithThisLink => 'Wer diesen Link hat, kann einen privaten Chat mit dir beginnen. Er enthält deine Einladung und sonst nichts.';

  @override
  String get handleLinkCopied => 'Link kopiert';

  @override
  String get handleDeleteThisHandle => 'Meinen @name entfernen';

  @override
  String handleDeleteTitle(Object handle) {
    return '@$handle entfernen?';
  }

  @override
  String get handleDeleteLine => 'Kryfo sendet ihn nicht mehr. Deine Kontakte sehen den Namen, den sie dir gegeben haben, oder deine drei Wörter, sobald ihr Handy nachsieht.';

  @override
  String get handleDeleteYes => 'Meinen @name entfernen';

  @override
  String get handleDeleting => 'Wird entfernt…';

  @override
  String get handleChecking => 'Prüfe…';

  @override
  String get handleAvailable => 'Verfügbar';

  @override
  String get handleAlreadyTaken => 'Schon vergeben';

  @override
  String get handleNameRule => '5 bis 20 Zeichen: a-z, 0-9 oder _';

  @override
  String get handleWhatAHandleDoes => 'Was ein Benutzername bewirkt';

  @override
  String get handleAnyoneWhoKnowsIt => 'Wer ihn kennt, kann anfragen, dir zu schreiben. Die Seite enthält deine Einladung und die Zeile, die du geschrieben hast, sonst nichts, und führt kein Protokoll darüber, wer sie liest. Du kannst ihn jederzeit löschen.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle gehört auf diesem Handy nicht dir';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle gehört auf diesem Computer nicht dir';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Das Verzeichnis führt ihn unter einem anderen Schlüssel, höchstwahrscheinlich einer Identität, die dieses Handy vor einer Wiederherstellung hatte. Wer @$handle hinzufügt, erreicht nicht dich. Er kann von hier aus weder freigegeben noch aktualisiert werden. Wähle einen anderen Namen.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Das Verzeichnis führt ihn unter einem anderen Schlüssel, höchstwahrscheinlich einer Identität, die dieser Computer vor einer Wiederherstellung hatte. Wer @$handle hinzufügt, erreicht nicht dich. Er kann von hier aus weder freigegeben noch aktualisiert werden. Wähle einen anderen Namen.';
  }

  @override
  String get handleForgetItOnThis => 'Auf diesem Handy vergessen';

  @override
  String get handleForgetItOnThisDesk => 'Auf diesem Computer vergessen';

  @override
  String get homeAddAContact => 'Kontakt hinzufügen';

  @override
  String get commonSettings => 'Einstellungen';

  @override
  String get homeYourKryfo => 'Dein Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'einer Stunde';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Stunden',
      one: '$countString Stunde',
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
      other: '$countString Minuten',
      one: '$countString Minute',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo ist offline';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor konnte sich seit $howLong nicht verbinden. Bis es klappt, kann nichts ankommen oder rausgehen.';
  }

  @override
  String get homeReconnecting => 'Verbinde neu';

  @override
  String get homeReconnect => 'Neu verbinden';

  @override
  String get homeWhatIsWrong => 'Was ist los';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo macht alle 15 Minuten einen Check-in';

  @override
  String get homeYourPhoneKeepsStopping => 'Dein Handy beendet Kryfo immer wieder';

  @override
  String get homeItHasClosedKryfo => 'Es hat Kryfo heute dreimal geschlossen, deshalb kamen Nachrichten verspätet oder mussten warten. Check-ins überstehen das: Kryfo wacht alle 15 Minuten auf, statt verbunden zu bleiben.';

  @override
  String get homeSwitchToCheckIns => 'Zu Check-ins wechseln';

  @override
  String get homeNotNow => 'Nicht jetzt';

  @override
  String get homeNotificationsAreOff => 'Benachrichtigungen sind aus';

  @override
  String get homeAndroidIsBlockingThem => 'Android blockiert sie, deshalb erreicht dich nichts, solange Kryfo geschlossen ist. Nachrichten kommen trotzdem an, wenn du es öffnest.';

  @override
  String get homeCouldnTOpenIt => 'Ließ sich nicht öffnen. Such Kryfo in den Handy-Einstellungen';

  @override
  String get homeTurnThemOn => 'Einschalten';

  @override
  String get homeLeaveThemOff => 'Aus lassen';

  @override
  String get homeKeepWaiting => 'Weiter warten';

  @override
  String get homeFirstRunBridgeHint => 'Noch nicht verbunden? Verbinde dich einmal über ein VPN oder füge Brücken ein.';

  @override
  String get homeOffline => 'Offline';

  @override
  String get homeWaiting => 'Wartet';

  @override
  String get homeNothingWaitingToSend => 'Nichts wartet aufs Senden';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString warten · gehen raus, sobald du zurück bist',
      one: '$countString wartet · geht raus, sobald du zurück bist',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Deine Chats erscheinen hier';

  @override
  String get homeScanTheirCodeSend => 'Scanne den Code der Person, schick ihr einen Link oder gib den @Benutzernamen ein, den sie dir gegeben hat.';

  @override
  String get homeScanTheirCodeSendDesk => 'Schick der Person einen Link oder gib den @Benutzernamen ein, den sie dir gegeben hat.';

  @override
  String get homeAddSomeone => 'Jemanden hinzufügen';

  @override
  String get homeArchived => 'Archiv';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Chats',
      one: '$countString Chat',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Gruppen';

  @override
  String get homeRoom => 'Raum';

  @override
  String get homeNew => 'Neu';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · Raum abgelaufen';
  }

  @override
  String get homeMentionedYou => 'Hat dich erwähnt';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Mitglieder',
      one: '$countString Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Unterstützer';

  @override
  String get homeUnmute => 'Stummschaltung aufheben';

  @override
  String get homeMute => 'Stummschalten';

  @override
  String get homeArchive => 'Archivieren';

  @override
  String get homeDeleteChat => 'Chat löschen';

  @override
  String get homeMessagesAndContactGone => 'Nachrichten und Kontakt, weg von diesem Handy';

  @override
  String get homeMessagesAndContactGoneDesk => 'Nachrichten und Kontakt, weg von diesem Computer';

  @override
  String get homeDeleteThisChat => 'Diesen Chat löschen?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Jede Nachricht mit $c wird gelöscht, und die Person ist kein Kontakt mehr. Das leert nur dieses Handy. Ihre Kopie bleibt bei ihr. Wenn sie wieder schreibt, landet es in den Anfragen.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Jede Nachricht mit $c wird gelöscht, und die Person ist kein Kontakt mehr. Das leert nur diesen Computer. Ihre Kopie bleibt bei ihr. Wenn sie wieder schreibt, landet es in den Anfragen.';
  }

  @override
  String get homeQueued => 'Eingereiht';

  @override
  String get homeBlocked => 'Blockiert';

  @override
  String get homeRoomInvite => 'Raum-Einladung';

  @override
  String get homeNow => 'Jetzt';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes min';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours h';
  }

  @override
  String get homeYesterday => 'Gestern';

  @override
  String homeD(Object inDays) {
    return '$inDays T';
  }

  @override
  String get homeNoteToSelf => 'Notiz an mich';

  @override
  String get homeOnlyOnThisPhone => 'Nur auf diesem Handy';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Nur auf diesem Computer';

  @override
  String get homeSaved => 'Gespeichert';

  @override
  String get homeKeptFromEveryChat => 'Aus allen Chats aufbewahrt';

  @override
  String get homeRequests => 'Anfragen';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen wollen dich erreichen',
      one: '$countString Person will dich erreichen',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b hat es bekommen, aber $c war nicht erreichbar';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c hat es bekommen, aber $b war nicht erreichbar';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b und $c haben jetzt die Karte der anderen Person';
  }

  @override
  String get introduceCouldNotReachEither => 'Keiner der beiden war erreichbar. Versuche es später erneut';

  @override
  String introduceIntroduceTo(Object peerName) {
    return '$peerName jemandem vorstellen...';
  }

  @override
  String get introduceBothOfThemGet => 'Beide bekommen jeweils die Karte der anderen Person. Keine Seite sieht, wie du die andere genannt hast.';

  @override
  String get introduceNoOneElseTo => 'Noch niemand sonst zum Vorstellen. Füge zuerst einen weiteren Kontakt hinzu.';

  @override
  String get introduceANoteLikeMy => 'Eine Notiz, z. B. „mein Cousin“ (optional)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Diese Woche noch $leftString von $maxString Vorstellungen übrig',
      one: 'Diese Woche noch $leftString von $maxString Vorstellung übrig',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Keine Vorstellungen mehr übrig. Die nächste wird $refillPhrase frei';
  }

  @override
  String get introduceIntroduce => 'Vorstellen';

  @override
  String get keyVerificationSafetyNumber => 'Sicherheitsnummer';

  @override
  String get keyVerificationNewNumber => 'Der Sicherheitscode hat sich geändert, während diese Seite offen war. Das ist die neue Nummer, vergleiche sie noch einmal.';

  @override
  String get keyVerificationKeyMoved => 'Der Sicherheitscode hat sich gerade geändert. Vergleiche die neue Nummer.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Noch kein Schlüssel von $peerName. Die Nummer erscheint hier, sobald $peerName dir geschrieben hat.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Mit $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Vergleich alle 12 Gruppen mit $peerName, persönlich oder in einem Anruf, dem du vertraust. Wenn jede Gruppe gleich ist, sitzt niemand dazwischen und eure Nachrichten gehören nur euch beiden.';
  }

  @override
  String get keyVerificationOtherChannel => 'Ein Vergleich per Text geht auch: Schick sie über einen anderen Weg als Kryfo, etwa per E-Mail oder einen anderen Messenger.';

  @override
  String get keyVerificationVerified => 'Verifiziert';

  @override
  String get keyVerificationMarkAsVerified => 'Als verifiziert markieren';

  @override
  String get lockFileThatPasswordDoesNot => 'Dieses Passwort öffnet sie nicht.';

  @override
  String get lockFileThisFileIsDamaged => 'Diese Datei ist beschädigt.';

  @override
  String get lockFileThisFileWasLocked => 'Diese Datei wurde mit einem Schlüssel verschlossen, nicht mit einem Passwort.';

  @override
  String get lockFileThisIsNotA => 'Das ist keine verschlossene Datei.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Gerade ist nicht genug Arbeitsspeicher frei.';

  @override
  String get lockFileStopped => 'Gestoppt.';

  @override
  String get lockFileItNeedsAPassword => 'Sie braucht ein Passwort.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo konnte die Datei nicht lesen oder schreiben.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Achte auf Groß- und Kleinschreibung und Leerzeichen. Niemand kann es zurücksetzen.';

  @override
  String get lockFileItMayHaveBeen => 'Sie wurde unterwegs vielleicht abgeschnitten. Bitte darum, sie noch einmal zu schicken. Es wurde nichts gespeichert.';

  @override
  String get lockFileItOpensWithThe => 'Sie öffnet sich mit der Schlüsseldatei der Person, für die sie gemacht wurde, im age-Programm auf einem Computer. Kryfo öffnet die Art mit Passwort.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo öffnet Dateien, die mit age verschlossen wurden. Die enden meist auf .age.';

  @override
  String get lockFileCloseAFewApps => 'Schließe ein paar Apps und versuche es erneut. Die Passwortprüfung braucht kurz ein paar hundert Megabyte.';

  @override
  String get lockFileNothingWasSaved => 'Es wurde nichts gespeichert.';

  @override
  String get lockFileTypeOneOrLet => 'Gib eins ein oder lass dir von Kryfo vier Wörter vorschlagen.';

  @override
  String get lockFileTheAppThatHolds => 'Die App, in der sie liegt, hat sie vielleicht zurückgenommen. Wähle sie noch einmal.';

  @override
  String get lockFileHidePassword => 'Passwort verbergen';

  @override
  String get lockFileShowPassword => 'Passwort anzeigen';

  @override
  String get lockFileChangeFile => 'Andere Datei';

  @override
  String get lockFileChange => 'Ändern';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize von $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Alles bleibt auf diesem Handy.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Alles bleibt auf diesem Computer.';

  @override
  String get lockFileCouldNotMakeOne => 'Konnte keins erstellen. Gib selbst eins ein.';

  @override
  String get lockFileWriteItDownBefore => 'Schreib es auf, bevor du die Datei verschließt';

  @override
  String get lockFileNoAppOnThis => 'Keine App auf diesem Handy hat die Datei angenommen.';

  @override
  String get linkNoAppOpens => 'Keine App auf diesem Handy öffnet diesen Link.';

  @override
  String get linkNoAppOpensDesk => 'Keine App auf diesem Computer öffnet diesen Link.';

  @override
  String get placeStubLocation => 'Standort';

  @override
  String get lockFileSaved => 'Gespeichert';

  @override
  String get lockFileCouldNotSaveIt => 'Konnte sie dort nicht speichern. Versuche einen anderen Ordner.';

  @override
  String get lockFileLocked => 'Verschlossen';

  @override
  String get lockFileLockAFile => 'Datei verschließen';

  @override
  String get lockFileMixingThePassword => 'Mische das Passwort';

  @override
  String get lockFileLocking => 'Verschließe';

  @override
  String get lockFileSaveToFiles => 'In Dateien speichern';

  @override
  String get lockFileSaveToFilesDesk => 'Datei speichern';

  @override
  String get lockFileLockFile => 'Verschließen';

  @override
  String get lockFileOnePassword => 'Ein Passwort.';

  @override
  String get lockFileNothingElseOpensIt => 'Nichts anderes öffnet sie.';

  @override
  String get lockFileFile => 'Datei';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · aus Dateien';
  }

  @override
  String get lockFileFromFiles2 => 'Aus Dateien';

  @override
  String get lockFilePassword => 'Passwort';

  @override
  String get lockFileSuggestFourWords => 'Vier Wörter vorschlagen';

  @override
  String get lockFileTypeItAgain => 'Nochmal eingeben';

  @override
  String get lockFileTheTwoDoNot => 'Die beiden stimmen noch nicht überein.';

  @override
  String get lockFileHideTheFileName => 'Dateinamen verbergen';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Sie heißt dann „$name“. Sag der Person, was für eine Datei es ist.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Schon der Name kann verraten, was drin ist.';

  @override
  String get lockFileAnyoneWithThePassword => 'Wer das Passwort hat, kann sie öffnen, in Kryfo oder auf jedem Computer mit dem kostenlosen Tool age. Vergisst du es, ist die Datei für immer verloren. Niemand kann es zurücksetzen.';

  @override
  String get lockFileLocked2 => 'Verschlossen.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Nur das Passwort öffnet sie.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · sicher für E-Mail oder USB-Stick';
  }

  @override
  String get lockFileNoKryfoOnThe => 'Kein Kryfo auf der anderen Seite? Auf einem Computer:';

  @override
  String get lockFileItAsksForThe => 'Es fragt nach dem Passwort. age gibt es kostenlos auf age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Zu viele Versuche · ${lockState}s';
  }

  @override
  String get lockNotIt => 'Nicht richtig';

  @override
  String get lockYourPin => 'Deine PIN';

  @override
  String get lockUseFingerprint => 'Fingerabdruck nutzen';

  @override
  String get lockSetupUnlockWithFingerprint => 'Mit Fingerabdruck entsperren?';

  @override
  String get lockSetupThePinStillWorks => 'Die PIN funktioniert weiterhin, wann immer du willst. Das hier ist nur schneller.';

  @override
  String get lockSetupUseFingerprint => 'Fingerabdruck nutzen';

  @override
  String get lockSetupTurningOn => 'Wird eingeschaltet…';

  @override
  String get lockSetupPinOnly => 'Nur PIN';

  @override
  String get lockSetupOnceMore => 'Noch einmal';

  @override
  String get lockSetupSetAPin => 'PIN festlegen';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Die waren verschieden. Noch mal von vorn.';

  @override
  String get lockSetupTheSameFourDigits => 'Dieselben Ziffern noch einmal';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Vier Ziffern oder mehr, die du dir merken kannst';

  @override
  String get modesFast => 'Schnell';

  @override
  String get modesNotChanged => 'Der Modus hat sich nicht geändert. Versuch es noch mal.';

  @override
  String get modesSwitching => 'Wechsle…';

  @override
  String get modesSpeed => 'Tempo';

  @override
  String get modesPrivacy => '& Privatsphäre';

  @override
  String get movedWipeThisPhone => 'Kryfo von diesem Handy löschen?';

  @override
  String get movedWipeThisPhoneDesk => 'Kryfo von diesem Computer löschen?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Alles, was Kryfo hier hat, wird gelöscht: die Nachrichten, die Kontakte, die Schlüssel. Das andere Gerät behält alles. Das lässt sich nicht rückgängig machen.';

  @override
  String get movedWipeIt => 'Löschen';

  @override
  String get movedNotMovingAfterAll => 'Doch nicht umziehen?';

  @override
  String get movedOnlyDoThisIf => 'Tu das nur, wenn das Backup nirgends importiert wurde. Wenn doch, haben jetzt zwei Geräte dieselbe Identität, und auf beiden werden Nachrichten verloren gehen.';

  @override
  String get movedIMStayingHere => 'Ich bleibe hier';

  @override
  String get movedStayingHere => 'Du bleibst hier';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo schließt sich jetzt. Tippe auf das Symbol, um es als $myId wieder zu öffnen.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo schließt sich jetzt. Starte es noch einmal, um es als $myId zu öffnen.';
  }

  @override
  String get movedReopenKryfo => 'Kryfo wieder öffnen';

  @override
  String get movedThisKryfoHasMoved => 'Dieses Kryfo ist umgezogen';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId ist jetzt auf einem anderen Gerät. Dieses Handy kann noch zeigen, was hier war, aber hier kommt nichts Neues mehr an, und was du von hier sendest, erreicht niemanden.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId ist jetzt auf einem anderen Gerät. Dieser Computer kann noch zeigen, was hier war, aber hier kommt nichts Neues mehr an, und was du von hier sendest, erreicht niemanden.';
  }

  @override
  String get movedKeepItToRead => 'Zum Lesen behalten';

  @override
  String get movedWipeThisPhone2 => 'Kryfo von diesem Handy löschen';

  @override
  String get movedWipeThisPhone2Desk => 'Kryfo von diesem Computer löschen';

  @override
  String get movedIMNotMoving => 'Ich ziehe doch nicht um';

  @override
  String get myKryfoAHandleIs3 => 'Ein Benutzername hat 3 bis 20 Buchstaben, Ziffern oder _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Einladung kopiert · verschwindet in 60s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Füg mich auf Kryfo hinzu';

  @override
  String get myKryfoAddSomeone => 'Jemanden hinzufügen';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo durchsucht deine Kontakte nicht, genau darum geht es.';

  @override
  String get myKryfoIfThisLinkEnds => 'Wenn dieser Link irgendwo landet, wo er nicht hin sollte, setz ihn in den Einstellungen zurück. Alle, die ihn haben, brauchen dann einen neuen.';

  @override
  String get myKryfoWayQr => 'QR-Code zeigen';

  @override
  String get myKryfoWayQrLine => 'Am besten, wenn ihr zusammen seid';

  @override
  String get myKryfoWayCode => 'Code vorlesen';

  @override
  String get myKryfoWayCodeLine => 'Acht Ziffern, zehn Minuten';

  @override
  String get myKryfoWayLink => 'Einen Link senden';

  @override
  String get myKryfoWayLinkLine => 'In jedem Messenger';

  @override
  String get myKryfoWayIntro => 'Vorstellen lassen';

  @override
  String get myKryfoWayIntroLine => 'Eine Person, die ihr beide kennt';

  @override
  String get myKryfoWayName => '@Namen eingeben';

  @override
  String get myKryfoWayNameLine => 'Klappt, wenn die Person einen gesichert hat';

  @override
  String get myKryfoMakeACode => 'Code erstellen';

  @override
  String get myKryfoAlreadyShareAFriend => 'Ihr kennt beide schon jemanden auf Kryfo? Diese Person kann euch aus ihrem Chat einander vorstellen, und ihr überspringt die Anfrage.';

  @override
  String get myKryfoHandleCopied => 'Benutzername kopiert';

  @override
  String get myKryfoPointYourPhonesAt => 'Richtet eure Handys aufeinander. Nichts läuft über einen Server.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'Die andere Person scannt diesen Code mit ihrem Handy. Nichts läuft über einen Server.';

  @override
  String get myKryfoScanTheirsInstead => 'Stattdessen Code scannen';

  @override
  String get myKryfoTheyReadYouA => 'Man liest dir einen Code vor';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Dein Link erscheint, sobald du verbunden bist';

  @override
  String get myKryfoTheLinkCarriesYour => 'Der Link enthält deine drei Wörter, deine Adresse und die Schlüssel, um einen Chat zu beginnen. Er funktioniert, bis du ihn in den Einstellungen zurücksetzt.';

  @override
  String get myKryfoSendTheLink => 'Link senden';

  @override
  String get myKryfoAsACard => 'Als Karte';

  @override
  String get myKryfoAnImageWithThe => 'Ein Bild mit dem QR-Code';

  @override
  String get myKryfoAsAFile => 'Als Datei';

  @override
  String get myKryfoContactFile => 'Kontaktdatei';

  @override
  String get myKryfoTheLookupAsksFor => 'Die Suche schickt nur diesen einen Namen und nichts über dich. Deine erste Nachricht kommt bei der Person trotzdem als Anfrage an.';

  @override
  String get myKryfoLooking => 'Suche…';

  @override
  String get myKryfoFindThem => 'Finden';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Deine Adresse erscheint, sobald du verbunden bist';

  @override
  String get myKryfoAPublicHandle => 'Öffentlicher Benutzername';

  @override
  String get myKryfoPutItInA => 'Schreib ihn in eine Bio. Wer ihn kennt, kann dich finden.';

  @override
  String get myKryfoANamePeopleCan => 'Ein Name, unter dem man dich finden kann. Aus, bis du einen sicherst.';

  @override
  String get newGroupCouldNotCreate => 'Erstellen fehlgeschlagen';

  @override
  String get newGroupNewGroup => 'Neue Gruppe';

  @override
  String get newGroupCreating => 'Erstelle…';

  @override
  String get newGroupCreate => 'Erstellen';

  @override
  String get newGroupGroupName => 'Gruppenname';

  @override
  String get newGroupMembers => 'Mitglieder';

  @override
  String get newGroupPickAtLeastOne => 'Mindestens eine wählen';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Füge zuerst mindestens einen Kontakt hinzu, bevor du eine Gruppe erstellst.';

  @override
  String get newGroupNeedsContacts => 'Gruppen entstehen mit deinen Kontakten';

  @override
  String get newGroupAddSomeoneFirst => 'Füge zuerst jemanden hinzu. Ein Raum braucht keine Kontakte: Wer den Link hat, kann beitreten.';

  @override
  String get notesDeleteThisNote => 'Diese Notiz löschen?';

  @override
  String get notesHoldHint => 'Halte eine Notiz gedrückt, um sie zu kopieren oder zu löschen.';

  @override
  String get notesMenu => 'Notizen-Menü';

  @override
  String get notesDeleteAll => 'Alle Notizen löschen';

  @override
  String get notesDeleteAllTitle => 'Alle Notizen löschen?';

  @override
  String get notesDeleteAllLine => 'Jede Notiz auf diesem Handy ist dann für immer weg.';

  @override
  String get notesDeleteAllLineDesk => 'Jede Notiz auf diesem Computer ist dann für immer weg.';

  @override
  String get notesDeleteAllYes => 'Alle löschen';

  @override
  String get notesThisWeek => 'Diese Woche';

  @override
  String get notesShowMore => 'Mehr anzeigen';

  @override
  String get notesShowLess => 'Weniger anzeigen';

  @override
  String get notesGoneFromThisPhone => 'Sie wird endgültig von diesem Handy gelöscht.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Sie wird endgültig von diesem Computer gelöscht.';

  @override
  String get notesNoteToSelf => 'Notiz an mich';

  @override
  String get notesOnlyOnThisPhone => 'Nur auf diesem Handy';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Nur auf diesem Computer';

  @override
  String get notesAQuietPlace => 'Ein stiller Ort';

  @override
  String get notesJotAnythingDownIt => 'Schreib auf, was du willst. Es bleibt auf diesem Handy und verlässt es nie.';

  @override
  String get notesJotAnythingDownItDesk => 'Schreib auf, was du willst. Es bleibt auf diesem Computer und verlässt ihn nie.';

  @override
  String get notesJotSomethingDown => 'Schreib etwas auf…';

  @override
  String get notesExportNotes => 'Notizen exportieren';

  @override
  String get notesExport => 'Exportieren';

  @override
  String get notesExportWorking => 'Exportiere…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Notizen, die älteste zuerst.',
      one: 'Eine Notiz, die älteste zuerst.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Fotos und Sprachnachrichten kommen mit in eine ZIP-Datei.';

  @override
  String get notesExportText => 'Reiner Text';

  @override
  String get notesExportTextLine => 'Eine .txt-Datei, die sich überall öffnen lässt';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Eine .md-Datei mit Überschriften, für Notiz-Apps';

  @override
  String get notesExportLock => 'Mit Passphrase verschließen';

  @override
  String get notesExportLockLine => 'Öffne sie in Werkzeuge mit „Verschlossene Datei öffnen“ oder mit age auf einem Computer';

  @override
  String get notesExportPlainTitle => 'Ohne Passphrase exportieren?';

  @override
  String get notesExportPlainLine => 'Wer diese Datei bekommt, kann sie lesen.';

  @override
  String get notesExportPlainYes => 'Ohne exportieren';

  @override
  String get notesExportKeepLock => 'Passphrase behalten';

  @override
  String get notesExportNotSaved => 'Die Notizen wurden nicht gespeichert. Die Datei ist noch da.';

  @override
  String get notesExportGone => 'Die Datei wurde gelöscht, als Kryfo gesperrt wurde. Exportiere noch einmal, um eine neue zu erstellen.';

  @override
  String get notesExportHoldsInstaller => 'Dieser Export enthält eine Installationsdatei für eine App und kann deshalb nicht geteilt werden. Speichere ihn stattdessen auf deinem Handy.';

  @override
  String get notesExportHoldsInstallerDesk => 'Dieser Export enthält eine Installationsdatei für eine App und kann deshalb nicht geteilt werden. Speichere ihn stattdessen auf diesem Computer.';

  @override
  String get notesExportSaved => 'Notizen gespeichert';

  @override
  String notesExportSavedIn(String place) {
    return 'Notizen gespeichert in $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Notizen gespeichert, aber Kryfo konnte die Kopie nicht prüfen';

  @override
  String get notesExportFailed => 'Die Notizen konnten nicht exportiert werden. Nichts wurde gespeichert.';

  @override
  String get notesExportTooLarge => 'Zu groß zum Exportieren. Fotos und Sprachnachrichten kommen zusammen auf 4 GB oder mehr.';

  @override
  String get notesExportSubject => 'Kryfo-Notizen';

  @override
  String get onboardingPrivateByDefault => 'Privat von Anfang an';

  @override
  String get onboardingPrivateMessaging => 'Private Nachrichten,\n*ohne Haken*.';

  @override
  String get onboardingYourNameIsThree => '*Dein Name besteht aus drei Wörtern.*\nKeine Telefonnummer, keine E-Mail, kein Adressbuch.';

  @override
  String get onboardingNobodyGetsInUnless => '*Niemand kommt rein, außer du lässt es zu.*\nOhne öffentlichen @Namen kann dich niemand suchen.\nFremde können nur anklopfen.';

  @override
  String get onboardingTheFirstConnectionTakes => '*Die erste Verbindung dauert eine Minute.*\nKryfo baut zuerst eine private Route auf. Danach geht es schnell.';

  @override
  String get onboardingBegin => 'Loslegen';

  @override
  String get onboardingHaveABackupRestore => 'Backup vorhanden? Wiederherstellen →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo ist Open Source';

  @override
  String get onboardingYourKryfoId => 'Dein Name';

  @override
  String get onboardingGeneratedFromAKey => 'Erzeugt aus einem Schlüssel, der nur auf diesem Handy liegt.\n*Niemand sonst hat diese Wörter.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Erzeugt aus einem Schlüssel, der nur auf diesem Computer liegt.\n*Niemand sonst hat diese Wörter.*';

  @override
  String get onboardingTryAnother => 'Andere probieren';

  @override
  String get onboardingUseThisName => 'Diesen Namen nehmen →';

  @override
  String get onboardingThreeWords => 'Drei Wörter. *Nur deine.*';

  @override
  String get onboardingContinue => 'Weiter →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo baut eine private Route auf, bevor es etwas sendet. Solange du offline bist, warten Nachrichten und kommen an, wenn du zurück bist.';

  @override
  String get onboardingYourIdentityLivesOn => 'Deine Identität liegt auf diesem Handy.\nSichere sie in den Einstellungen, wenn du so weit bist.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Deine Identität liegt auf diesem Computer.\nSichere sie in den Einstellungen, wenn du so weit bist.';

  @override
  String get onboardingSilentAndAtThe => 'Lautlos, ganz unten in der Benachrichtigungsleiste';

  @override
  String get onboardingItNeverBuzzesTurn => 'Sie vibriert nie.\nSchaltest du sie aus, warten Nachrichten, bis du Kryfo öffnest.';

  @override
  String get onboardingGotIt => 'Alles klar →';

  @override
  String get onboardingEveryWayToAdd => 'Alle Wege, jemanden hinzuzufügen';

  @override
  String get onboardingShowYourCodeSend => 'Zeig deinen Code, teil einen Link oder gib den @Namen ein.';

  @override
  String get onboardingScanTheirs => 'Code scannen';

  @override
  String get onboardingPointTheCameraAt => 'Richte die Kamera auf den Code der Person';

  @override
  String get onboardingNotNowAddPeople => 'Nicht jetzt · später Leute hinzufügen';

  @override
  String get openLockedOpened => 'Geöffnet';

  @override
  String get openLockedOpenALockedFile => 'Verschlossene Datei öffnen';

  @override
  String get openLockedCheckingThePassword => 'Prüfe das Passwort';

  @override
  String get openLockedOpening => 'Öffne';

  @override
  String get openLockedFile => 'Datei';

  @override
  String get openLockedOpenFile => 'Datei öffnen';

  @override
  String get openLockedTypeThePassword => 'Gib das Passwort ein.';

  @override
  String get openLockedItOpensOnThis => 'Sie wird auf diesem Handy geöffnet.';

  @override
  String get openLockedItOpensOnThisDesk => 'Sie wird auf diesem Computer geöffnet.';

  @override
  String get openLockedLockedFile => 'Verschlossene Datei';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · aus Dateien';
  }

  @override
  String get openLockedFromFiles2 => 'Aus Dateien';

  @override
  String get openLockedPassword => 'Passwort';

  @override
  String get openLockedThePasswordIsChecked => 'Zuerst wird das Passwort geprüft. Erst dann fragt Kryfo, wohin die geöffnete Datei soll, und sie geht direkt dorthin.';

  @override
  String get openLockedOpened2 => 'Geöffnet.';

  @override
  String get openLockedSavedWhereYouChose => 'Gespeichert, wo du wolltest.';

  @override
  String get pairCodePairingCode => 'Kopplungscode';

  @override
  String get pairCodeShowACode => 'Code zeigen';

  @override
  String get pairCodeEnterOne => 'Code eingeben';

  @override
  String get pairCodeLooking => 'Suche…';

  @override
  String get pairCodeNothingThereYetTrying => 'Noch nichts da · versuche es erneut';

  @override
  String get pairCodeNothingAtThatCode => 'Unter diesem Code ist nichts. Er ist vielleicht schon verschwunden, oder die Person hat ihn noch nicht geteilt.';

  @override
  String get pairCodeUnreached => 'Die Relais waren nicht erreichbar. Versuch es gleich noch mal.';

  @override
  String get pairCodeFailed => 'Das hat nicht geklappt. Versuch es noch mal.';

  @override
  String get pairCodeAddThem => 'Hinzufügen';

  @override
  String get pairCodeKeyNumber => 'Schlüsselnummer';

  @override
  String get pairCodeNotAdded => 'Nicht hinzugefügt. Bitte um einen neuen Code.';

  @override
  String get pairCodeEightDigits => 'Acht Ziffern';

  @override
  String get pairCodeTypeTheEightDigits => 'Gib die acht Ziffern ein, die dir vorgelesen wurden.';

  @override
  String get pairCodeOldCode => 'Dieser Code stammt aus einem älteren Kryfo. Beide Handys brauchen Kryfo 0.6 oder neuer.';

  @override
  String get pairCodeOldCodeDesk => 'Dieser Code stammt aus einem älteren Kryfo. Beide Geräte brauchen Kryfo 0.6 oder neuer.';

  @override
  String get pairCodeBothNeed06 => 'Beide Handys brauchen Kryfo 0.6 oder neuer.';

  @override
  String get pairCodeBothNeed06Desk => 'Beide Geräte brauchen Kryfo 0.6 oder neuer.';

  @override
  String get pairCodeWaitingForThem => 'Warte auf die andere Person…';

  @override
  String get pairCodeStillWaiting => 'Wir warten noch. Wenn auf dem anderen Bildschirm steht, dass ein falscher Code eingegeben wurde, prüft die Ziffern gemeinsam.';

  @override
  String get pairCodeUnanswered => 'Es kam keine Antwort. Prüft den Code gemeinsam und gib ihn noch einmal ein.';

  @override
  String get pairCodeTooManyTries => 'Dieser Code wurde dreimal versucht. Bitte um einen neuen.';

  @override
  String get pairCodeRanOut => 'Die Zeit für diesen Code ist um. Bitte um einen neuen.';

  @override
  String get pairCodeMatched => 'Der Code passt. Fügt ihr euch gegenseitig hinzu?';

  @override
  String get pairCodeNotThem => 'Nicht die Person';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Lies acht Ziffern laut vor, und ihr fügt euch gegenseitig hinzu. Sonst muss nichts ausgetauscht werden.';

  @override
  String get pairCodePanelOrMakeACode => 'Oder erstelle einen Code zum Vorlesen';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'Die Person öffnet Kryfo, tippt auf Hinzufügen, wählt Kopplungscode und gibt diese acht Ziffern ein. Erstelle für die nächste Person einen neuen.';

  @override
  String get pairCodePanelWrongTyped => 'Es wurde ein falscher Code eingegeben. Lies ihn noch einmal langsam vor.';

  @override
  String get pairCodePanelThreeWrong => 'Dreimal wurde ein falscher Code eingegeben, deshalb gilt dieser nicht mehr. Erstelle einen neuen.';

  @override
  String get pairCodePanelNotAdded => 'Nicht hinzugefügt. Erstelle einen neuen Code, wenn die Person bereit ist.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Die waren verschieden. Noch mal von vorn.';

  @override
  String get panicSetupOnceMore => 'Noch einmal';

  @override
  String get panicSetupTheSameFourDigits => 'Dieselben Ziffern noch einmal';

  @override
  String get photoKnowsEverythingInside => 'Alles, was drin ist';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Foto';

  @override
  String get photoKnowsVideoCleaner => 'Video bereinigen';

  @override
  String get photoKnowsPhotoCleaner => 'Foto bereinigen';

  @override
  String get photoKnowsRemoveAllOfIt => 'Alles entfernen';

  @override
  String get photoKnowsKeepItAsIt => 'So lassen, wie es ist';

  @override
  String get photoKnowsReadingTheFile => 'Lese die Datei';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize von $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Alles bleibt auf diesem Handy.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Alles bleibt auf diesem Computer.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Karte mit Markierung. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'OFFLINE GEZEICHNET';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Alles anzeigen';
  }

  @override
  String get pinsAppLock => 'App-Sperre';

  @override
  String get pinsYourPin => 'Deine PIN';

  @override
  String get commonOn => 'An';

  @override
  String get commonOff => 'Aus';

  @override
  String get pinsOpensKryfoFourDigits => 'Öffnet Kryfo. Wird abgefragt, wenn es in den Vordergrund kommt.';

  @override
  String get pinsChangePin => 'PIN ändern';

  @override
  String get pinsSetAPin => 'PIN festlegen';

  @override
  String get pinsTurnOff => 'Ausschalten';

  @override
  String get pinsTurnOffTheApp => 'App-Sperre ausschalten?';

  @override
  String get pinsThePinGoesAnd => 'Die PIN wird entfernt, und mit ihr die Lösch-PIN und alle versteckten Chats. Wer dein Handy in der Hand hat, öffnet Kryfo als du.';

  @override
  String get pinsThePinGoesAndDesk => 'Die PIN wird entfernt, und mit ihr die Lösch-PIN und alle versteckten Chats. Wer an deinem Computer sitzt, öffnet Kryfo als du.';

  @override
  String get pinsUnlockWithFingerprint => 'Mit Fingerabdruck entsperren';

  @override
  String get pinsFingerOpensDecoy => 'Aus, solange eine Tarn-PIN gesetzt ist: Ein Finger öffnet nur die Tarnung.';

  @override
  String get pinsWipePin => 'Lösch-PIN';

  @override
  String get pinsNeedsAPinFirst => 'Braucht zuerst eine PIN';

  @override
  String get pinsSet => 'Festgelegt';

  @override
  String get pinsChangeWipePin => 'Lösch-PIN ändern';

  @override
  String get pinsRemove => 'Entfernen';

  @override
  String get pinsRemoveTheWipePin => 'Lösch-PIN entfernen?';

  @override
  String get pinsTheLockScreenKeeps => 'Der Sperrbildschirm behält deine PIN. Die Lösch-PIN bewirkt nichts mehr.';

  @override
  String profileCopied(Object what) {
    return '$what kopiert';
  }

  @override
  String get profileProfile => 'Profil';

  @override
  String get profileKryfoId => 'Dein Name';

  @override
  String get profileOnionAddress => 'Onion-Adresse';

  @override
  String get profileSupporterBadge => 'Unterstützer-Abzeichen';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Du unterstützt Kryfo als Unterstützer. Danke.',
        'patron': 'Du unterstützt Kryfo als Förderer. Danke.',
        'guardian': 'Du unterstützt Kryfo als Hüter. Danke.',
        'other': 'Du unterstützt Kryfo als Unterstützer. Danke.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Mein Abzeichen zeigen';

  @override
  String get profileOnMyOwnScreens => 'Auf meinen Bildschirmen';

  @override
  String get profileLetContactsSeeIt => 'Für Kontakte sichtbar';

  @override
  String get profileOffByDefault => 'Standardmäßig aus';

  @override
  String get profileShareConnect => 'Teilen & verbinden';

  @override
  String get profileMyKryfoCode => 'Mein Kryfo-Code';

  @override
  String get profileAddContact => 'Kontakt hinzufügen';

  @override
  String get profileGiveAgain => 'Erneut spenden';

  @override
  String get profileSupportKryfo => 'Kryfo unterstützen';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo lebt von dem, was Leute geben';

  @override
  String get profileKeepKryfoIndependent => 'Halte Kryfo unabhängig';

  @override
  String get qrLink => 'Link';

  @override
  String get qrYourLinkAsTyped => 'Dein Link wie eingegeben · keine Tracking-Weiterleitung';

  @override
  String get qrText => 'Text';

  @override
  String get qrStaysInTheCode => 'Bleibt im Code · kein Server speichert es';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Auf diesem Handy erstellt · keine Website hat das Passwort gesehen';

  @override
  String get qrMadeOnThisPhoneDesk => 'Auf diesem Computer erstellt · keine Website hat das Passwort gesehen';

  @override
  String get qrNetworkName => 'Netzwerkname';

  @override
  String get qrPassword => 'Passwort';

  @override
  String get qrContact => 'Kontakt';

  @override
  String get qrOnlyWhatYouType => 'Nur was du eingibst · nichts aus deinen Kontakten';

  @override
  String get qrName => 'Name';

  @override
  String get qrPhone => 'Telefon';

  @override
  String get qrEmail => 'E-Mail';

  @override
  String get qrOpensTheirMailApp => 'Öffnet die Mail-App der Person · von hier wird nichts gesendet';

  @override
  String get qrTo => 'An';

  @override
  String get qrSubject => 'Betreff';

  @override
  String get qrANumberNothingElse => 'Eine Nummer · sonst nichts';

  @override
  String get qrNumber => 'Nummer';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Öffnet die Nachrichten-App der Person · von hier wird nichts gesendet';

  @override
  String get qrMessage => 'Nachricht';

  @override
  String get qrLocation => 'Standort';

  @override
  String get qrCoordinatesOnlyNoMap => 'Nur Koordinaten · kein Kartendienst gefragt';

  @override
  String get qrLatitude => 'Breitengrad';

  @override
  String get qrLongitude => 'Längengrad';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Adresse und Betrag · keine Zahlungsseite dazwischen';

  @override
  String get qrAddress => 'Adresse';

  @override
  String get qrAmountInBtc => 'Betrag in BTC';

  @override
  String get qrInk => 'Tinte';

  @override
  String get qrAmber => 'Bernstein';

  @override
  String get qrViolet => 'Violett';

  @override
  String get qrCouldNotDrawThe => 'Das Bild konnte nicht gezeichnet werden.';

  @override
  String get qrSavedToYourGallery => 'In deiner Galerie gespeichert';

  @override
  String get qrCouldNotSaveIt => 'Konnte es nicht speichern. Prüfe, ob das Handy genug Platz hat.';

  @override
  String get qrCouldNotSaveItDesk => 'Konnte sie nicht speichern. Prüfe, ob der Computer genug Platz hat.';

  @override
  String get qrNoAppOnThis => 'Keine App auf diesem Handy hat das Bild angenommen.';

  @override
  String get qrTooMuchForOne => 'Zu viel für einen Code. Mach es kürzer.';

  @override
  String get qrThisIsALot => 'Das ist viel für einen Code. Ältere Kameras lesen ihn vielleicht nicht.';

  @override
  String get qrPrivateQrCode => 'Privater QR-Code';

  @override
  String get qrColour => 'Farbe';

  @override
  String get qrCopiedItLeavesThe => 'Kopiert. In einer Minute verschwindet es aus der Zwischenablage';

  @override
  String get qrSecurity => 'Sicherheit';

  @override
  String get qrNone => 'Keine';

  @override
  String get qrSaveImage => 'Bild speichern';

  @override
  String qrColour2(Object name) {
    return 'Farbe $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Tippe unten, und der\nCode zeichnet sich selbst';

  @override
  String get qrQrCode => 'QR-Code';

  @override
  String get qrHidePassword => 'Passwort verbergen';

  @override
  String get qrShowPassword => 'Passwort anzeigen';

  @override
  String get qrCopyPassword => 'Passwort kopieren';

  @override
  String get requestsSentAnAttachment => 'Hat einen Anhang gesendet';

  @override
  String get requestsWantsToConnect => 'Möchte sich verbinden';

  @override
  String get requestsAccepted => 'Angenommen';

  @override
  String get requestsDeclinedNotKept => 'Abgelehnt. Weitere Nachrichten werden nicht gespeichert.';

  @override
  String requestsBlock(Object id) {
    return '$id blockieren?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Von dieser Person erreicht dich nichts mehr. Ihre Anfrage und deren Nachrichten werden gelöscht.';

  @override
  String get requestsRequests => 'Anfragen';

  @override
  String get requestsNoRequests => 'Keine Anfragen';

  @override
  String get requestsMessagesFromPeopleYou => 'Nachrichten von Leuten, die du nicht hinzugefügt hast, landen zuerst hier.';

  @override
  String get commonAccept => 'Annehmen';

  @override
  String get requestsDecline => 'Ablehnen';

  @override
  String get restoreThatFileIsNot => 'Diese Datei ist kein Kryfo-Backup';

  @override
  String get restoreThisFileIsDamaged => 'Diese Datei ist beschädigt und kann nicht gelesen werden';

  @override
  String get restoreTypeThePassphraseThe => 'Gib die Passphrase ein, mit der die Datei erstellt wurde';

  @override
  String get restoreReplaceTheAccountOn => 'Das Konto auf diesem Handy ersetzen?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Das Konto auf diesem Computer ersetzen?';

  @override
  String get restoreWhatIsHereNow => 'Was jetzt hier ist, mit Identität, Kontakten und Nachrichten, wird gelöscht. Die Datei tritt an seine Stelle. Das lässt sich nicht rückgängig machen.';

  @override
  String get restoreReplaceIt => 'Ersetzen';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return '@$mine konnte nicht freigegeben werden';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Das Verzeichnis hat nicht geantwortet. Wenn du weitermachst, zeigt @$mine weiter auf die Identität, die dieses Handy gleich verliert. Wer ihn hinzufügt, schreibt ins Leere, und der Name kann nicht wieder gesichert werden. Geh lieber online und versuche es noch einmal.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Das Verzeichnis hat nicht geantwortet. Wenn du weitermachst, zeigt @$mine weiter auf die Identität, die dieser Computer gleich verliert. Wer ihn hinzufügt, schreibt ins Leere, und der Name kann nicht wieder gesichert werden. Geh lieber online und versuche es noch einmal.';
  }

  @override
  String get restoreRestoreAnyway => 'Trotzdem wiederherstellen';

  @override
  String get restoreNotYet => 'Noch nicht';

  @override
  String get restoreRestored => 'Wiederhergestellt';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo schließt sich jetzt. Tippe auf das Symbol, um es als $haloId wieder zu öffnen.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo schließt sich jetzt. Starte es noch einmal, um es als $haloId zu öffnen.';
  }

  @override
  String get restorePrivacyKept => 'Deine Privatsphäre-Einstellungen kommen mit zurück. PINs reisen nie mit: Lege sie in den Einstellungen neu fest.';

  @override
  String get restoreCheckProtections => 'Einstellungen sind nicht im Backup. Prüfe nach dem Öffnen „Dein Schutz“ in den Einstellungen.';

  @override
  String get restoreReopenKryfo => 'Kryfo wieder öffnen';

  @override
  String get restoreTheRestoreDidNot => 'Die Wiederherstellung wurde nicht abgeschlossen. Es wurde nichts verändert';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Ein Teil der Daten hier ist schon ersetzt. Kryfo schließt sich jetzt. Öffne es wieder und stelle die Datei noch einmal wieder her.';

  @override
  String get restoreThisIdentity => 'diese Identität';

  @override
  String get restoreMoveYourKryfoHere => 'Dein Kryfo hierher holen';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Dieses Backup enthält $name. Beim Wiederherstellen zieht diese Identität auf dieses Gerät um.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Dieses Backup enthält $name, erstellt am $date um $time. Beim Wiederherstellen zieht diese Identität auf dieses Gerät um.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Es enthält $mb an Fotos, Sprachnachrichten und Dateien. Das kann ein paar Minuten dauern. Lass die App offen.';
  }

  @override
  String get restoreWhatFollows => 'Was mitkommt';

  @override
  String get restoreYourNameYourCode => 'Dein Name, dein Code und jeder Kontakt.';

  @override
  String get restoreEveryConversationBackTo => 'Jedes Gespräch, bis zum Anfang.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Deine Fotos, Sprachnachrichten und Dateien.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine Fotos, Sprachnachrichten und Dateien · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Deine Onion-Adresse, damit Leute, die dich direkt erreichen, dich weiter erreichen.';

  @override
  String get restoreAnythingSentToYou => 'Alles, was dir geschickt wurde, während das alte Handy aus war, bis vierzehn Tage nach dem Senden.';

  @override
  String get restoreAnythingSentToYouDesk => 'Alles, was dir geschickt wurde, während das alte Gerät aus war, bis vierzehn Tage nach dem Senden.';

  @override
  String get restoreYourSupporterBadgeIf => 'Dein Unterstützer-Abzeichen, falls du eins hast.';

  @override
  String get restoreWhatDoesnT => 'Was nicht mitkommt';

  @override
  String get restoreTheOldPhoneStops => 'Das alte Handy empfängt nichts mehr, sobald du von hier aus etwas sendest. Die erste Nachricht, die du von diesem Gerät sendest, ist die letzte, der das alte Handy folgen kann, und alles, was danach dort ankommt, ist dort unlesbar und wartet auch hier nicht auf dich.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Das alte Gerät empfängt nichts mehr, sobald du von hier aus etwas sendest. Die erste Nachricht, die du von diesem Computer sendest, ist die letzte, der das alte Gerät folgen kann, und alles, was danach dort ankommt, ist dort unlesbar und wartet auch hier nicht auf dich.';

  @override
  String get restoreIfThePhoneThis => 'Wenn das Handy, von dem diese Datei stammt, noch benutzt wird, hör dort auf, Kryfo zu nutzen, bevor du weitermachst. Zwei Handys mit einem Kryfo verlieren auf beiden Nachrichten.';

  @override
  String get restoreIfThePhoneThisDesk => 'Wenn das Gerät, von dem diese Datei stammt, noch benutzt wird, hör dort auf, Kryfo zu nutzen, bevor du weitermachst. Zwei Geräte mit einem Kryfo verlieren auf beiden Nachrichten.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Benachrichtigungen müssen auf diesem Gerät neu eingerichtet werden.';

  @override
  String get restoreDeletedComeBack => 'Chats, die du nach diesem Backup gelöscht hast, kommen mit ihm zurück, und diese Kontakte sehen vielleicht, dass du Kryfo neu eingerichtet hast.';

  @override
  String get restoreRoomsMayShow => 'Wegwerf-Räume zeigen vielleicht ein paar Tage lang Nachrichten, die entfernt wurden.';

  @override
  String get restoreMoveItHere => 'Hierher holen';

  @override
  String get restoreNotNow => 'Nicht jetzt';

  @override
  String get restoreRestore => 'Wiederherstellen';

  @override
  String get restoreFromABackupFile => 'Aus einer Backup-Datei';

  @override
  String get restoreABackupBringsBack => 'Ein Backup bringt deine Identität und deine Kontakte zurück, und die Nachrichten, die beim Erstellen der Datei auf dem Handy waren. Was seitdem gesagt wurde, ist nicht darin.';

  @override
  String get restoreABackupBringsBackDesk => 'Ein Backup bringt deine Identität und deine Kontakte zurück, und die Nachrichten, die beim Erstellen der Datei auf dem Gerät waren. Was seitdem gesagt wurde, ist nicht darin.';

  @override
  String get restoreTheFile => 'Die Datei';

  @override
  String get restorePickTheBackupFile => 'Backup-Datei wählen';

  @override
  String get restoreThePassphrase => 'Die Passphrase';

  @override
  String get restoreTheOneTheFile => 'Die, mit der die Datei erstellt wurde';

  @override
  String get restoreWhatComesBack => 'Was zurückkommt';

  @override
  String get restoreChecking => 'Prüfe…';

  @override
  String get restoreCheckTheFile => 'Datei prüfen';

  @override
  String get restoreReleasingYourHandle => 'Gebe deinen Benutzernamen frei…';

  @override
  String restoreMoving(Object progress) {
    return 'Ziehe um… $progress';
  }

  @override
  String get restoreRestoring => 'Stelle wieder her…';

  @override
  String get restoreNotThisOne => 'Nicht diese';

  @override
  String get restoreStopRestore => 'Wiederherstellen abbrechen';

  @override
  String get restoreDateUnknown => 'Datum unbekannt';

  @override
  String get restoreAnIdentity => 'Eine Identität';

  @override
  String get restoreMessagesSentOrReceived => 'Nachrichten, die nach diesem Datum gesendet oder empfangen wurden, sind nicht in dieser Datei.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Der Raum konnte nicht erstellt werden';

  @override
  String get roomCreateBurnerRoom => 'Wegwerf-Raum';

  @override
  String get roomCreateARoomThatEnds => 'Ein Raum, der endet. Alle treten mit einem eigens dafür erstellten Schlüssel bei, und wenn er endet, bleibt auf keinem Handy etwas zurück.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Ein Raum, der endet. Alle treten mit einem eigens dafür erstellten Schlüssel bei, und wenn er endet, bleibt auf keinem Gerät etwas zurück.';

  @override
  String get roomCreateRoomName => 'Raumname';

  @override
  String get roomCreateEndsAfter => 'Endet nach';

  @override
  String get roomCreateMemberCap => 'Mitglieder-Limit';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nur die ersten $countString kommen rein',
      one: 'Nur $countString Person kommt rein',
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
      other: 'Aus. Alle mit dem Link, bis zu $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Dieser Raum und alles darin verschwindet in $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Erstelle...';

  @override
  String get roomCreateCreateRoom => 'Raum erstellen';

  @override
  String get roomLinkSendTheRoomTo => 'Raum senden an';

  @override
  String get roomLinkTheyWillKnowThis => 'Die Person weiß dann, dass dieser Raum von dir kommt. Drinnen ist sie ein Schlüssel wie alle anderen.';

  @override
  String get roomLinkNoContactsYet => 'Noch keine Kontakte';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Endet in $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Wer das hat, kann beitreten, bis der Raum endet. Man kommt mit einem eigens für diesen Raum erstellten Schlüssel herein und sieht nichts, was vor dem Beitritt gesendet wurde.';

  @override
  String get roomLinkRoomLinkCopied => 'Raumlink kopiert';

  @override
  String get roomLinkSendToAContact => 'An einen Kontakt senden';

  @override
  String get roomLinkCopyRoomLink => 'Raumlink kopieren';

  @override
  String get savedVoiceNote => 'Sprachnachricht';

  @override
  String get savedPhoto => 'Foto';

  @override
  String get savedSaved => 'Gespeichert';

  @override
  String get savedNothingSavedYet => 'Noch nichts gespeichert';

  @override
  String get savedChatGone => 'Dieser Chat ist nicht mehr auf diesem Handy';

  @override
  String get savedChatGoneDesk => 'Dieser Chat ist nicht mehr auf diesem Computer';

  @override
  String get savedLongPressAnyMessage => 'Halte eine Nachricht gedrückt und tippe auf Speichern, um sie hier aufzubewahren.';

  @override
  String get savedViewInChat => 'Im Chat ansehen';

  @override
  String get savedPhoto2 => 'Foto';

  @override
  String get scanThatSNotA => 'Das ist kein Kryfo-QR · weiter draufhalten';

  @override
  String get scanScanAKryfoQr => 'Kryfo-QR scannen';

  @override
  String get scanFlash => 'Blitz';

  @override
  String get scanPointAtAKryfo => 'Auf einen Kryfo-QR richten · nichts verlässt dein Handy';

  @override
  String get scanFromGallery => 'Aus der Galerie wählen';

  @override
  String get scanChoosePicture => 'Bild auswählen';

  @override
  String get scanQrFound => 'QR-Code gefunden';

  @override
  String get scanPictureNoCode => 'In diesem Bild ist kein QR-Code. Probier ein anderes';

  @override
  String get scanPictureNotKryfo => 'Das ist ein QR-Code, aber keiner von Kryfo';

  @override
  String get seenWhatWeCanSee => 'Was wir sehen können';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Hier ist die Liste, nach Route, auch mit den Schwachstellen. Tippe auf eine Zeile für das Warum.';

  @override
  String get seenHonestAboutTheLast => 'Für die letzten Zeilen gibt es die App-Sperre, die Lösch-PIN und den verschlüsselten Speicher, und kein Werkzeug schützt dich vor jemandem, der dein entsperrtes Handy in der Hand hält. Das vollständige Bedrohungsmodell steht in THREAT_MODEL.md im Repo, geschrieben nach LINDDUN. Der Code ist offen, also kannst du das alles selbst prüfen.';

  @override
  String get seenHonestAboutTheLastDesk => 'Für die letzten Zeilen gibt es die App-Sperre, die Lösch-PIN und den verschlüsselten Speicher, und kein Werkzeug schützt dich vor jemandem, der an deinem entsperrten Computer sitzt. Das vollständige Bedrohungsmodell steht in THREAT_MODEL.md im Repo, geschrieben nach LINDDUN. Der Code ist offen, also kannst du das alles selbst prüfen.';

  @override
  String get seenHidden => 'Verborgen';

  @override
  String get seenNever => 'Nie';

  @override
  String get seenOnDevice => 'Auf dem Gerät';

  @override
  String get seenYours => 'Deins';

  @override
  String get seenUnaudited => 'Nicht auditiert';

  @override
  String get seenWhoYouTalkTo => 'Mit wem du sprichst';

  @override
  String get seenEachConversationGetsIts => 'Jedes Gespräch bekommt eine eigene Adresse, abgeleitet aus beiden Schlüsseln. Ein Relais sieht voneinander unabhängige Ablagen, kein Paar von Menschen. Bei Schnell sehen unsere Server deine IP-Adresse an den Ablagen, die du nutzt, und wenn beide in einem Gespräch Schnell nutzen, dass sich zwei IP-Adressen eine Ablage teilen.';

  @override
  String get seenWhatYouSay => 'Was du sagst';

  @override
  String get seenEndToEndEncrypted => 'Ende-zu-Ende-verschlüsselt mit dem Double Ratchet von Signal und dann noch einmal in einer Geschenkverpackung versiegelt. Wir können es nicht lesen.';

  @override
  String get seenYourIpAddress => 'Deine IP-Adresse';

  @override
  String get seenYourContactGraph => 'Dein Kontaktnetz';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo durchsucht deine Kontakte nicht. Hier gibt es keine Telefonnummer, die durchsickern könnte. Bei Schnell könnten unsere Server einen Teil davon daraus zusammensetzen, welche IP-Adressen sich Ablagen teilen. Sie halten nichts davon fest.';

  @override
  String get seenIntroducer => 'Wer vorstellt';

  @override
  String get seenWhenAContactIntroduces => 'Wenn dich ein Kontakt jemandem vorstellt, erfährt dieser Kontakt, dass ihr beide jetzt verbunden seid. Sonst niemand. Das Relais sieht Chiffretext, und kein Server sieht jemals das Kontaktnetz.';

  @override
  String get seenTheScamShield => 'Der Betrugsschutz';

  @override
  String get seenScamShieldRequestsOnly => 'Läuft auf deinem Handy, mit Regeln, die in der App mitkommen. Kein Netzwerk, keine Listen-Downloads. Er liest nur Nachrichtenanfragen von Fremden, nie, was dir ein Kontakt oder eine Gruppe schickt.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Läuft auf deinem Computer, mit Regeln, die in der App mitkommen. Kein Netzwerk, keine Listen-Downloads. Er liest nur Nachrichtenanfragen von Fremden, nie, was dir ein Kontakt oder eine Gruppe schickt.';

  @override
  String get seenBurnerRooms => 'Wegwerf-Räume';

  @override
  String get seenRoomKeys => 'Raum-Schlüssel';

  @override
  String get seenYouJoinARoom => 'Du trittst einem Raum mit einem eigens dafür erstellten Schlüssel bei, also erfahren die Leute darin nichts, was anderswo funktioniert. Wer später kommt, bekommt keinen Verlauf. Beim Ablauf werden die Schlüssel, die Nachrichten und die Medien vernichtet.';

  @override
  String get seenLinkPreviews => 'Link-Vorschauen';

  @override
  String get seenOverTor => 'Über Tor';

  @override
  String get seenAPreviewIsFetched => 'Eine Vorschau wird vom Absender über Tor abgerufen und reist in der verschlüsselten Nachricht mit. Das empfangende Handy stellt keine Anfrage. Die Website erfährt, dass jemand über Tor eine Seite abgerufen hat, und sonst nichts. Es wird nie ein Bild geladen, und der Link von Fremden bleibt reiner Text.';

  @override
  String get seenAPreviewIsFetchedDesk => 'Eine Vorschau wird vom Absender über Tor abgerufen und reist in der verschlüsselten Nachricht mit. Das empfangende Gerät stellt keine Anfrage. Die Website erfährt, dass jemand über Tor eine Seite abgerufen hat, und sonst nichts. Es wird nie ein Bild geladen, und der Link von Fremden bleibt reiner Text.';

  @override
  String get seenASeizedUnlockedPhone => 'Entsperrtes Handy, beschlagnahmt';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Entsperrter Computer, beschlagnahmt';

  @override
  String get seenIfSomeoneHoldsYour => 'Wenn jemand dein Handy entsperrt in der Hand hält, liest die Person deine Nachrichten. App-Sperre, Lösch-PIN und verschlüsselter Speicher helfen vor diesem Punkt, nicht danach.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Wenn jemand an deinem entsperrten Computer sitzt, liest die Person deine Nachrichten. App-Sperre, Lösch-PIN und verschlüsselter Speicher helfen vor diesem Punkt, nicht danach.';

  @override
  String get seenTheCryptoItself => 'Die Kryptografie selbst';

  @override
  String get seenTheRatchetAndStorage => 'Die Ratchet- und Speicherschichten sind Standard. Die Schicht, die sie verbindet, ist von uns, und niemand Unabhängiges hat sie geprüft. Es ist Alpha-Software.';

  @override
  String get seenFast => 'Schnell';

  @override
  String get settingsWipeKryfo => 'Kryfo löschen?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Identität, Nachrichten, Kontakte und Einstellungen auf diesem Handy. Für immer weg, außer du hast ein Backup.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Identität, Nachrichten, Kontakte und Einstellungen auf diesem Computer. Für immer weg, außer du hast ein Backup.';

  @override
  String get commonContinue => 'Weiter';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Tippe „$word“ zum Bestätigen';
  }

  @override
  String get settingsTheLastStepNothing => 'Der letzte Schritt. Nichts übersteht ihn.';

  @override
  String get settingsWipeWord => 'löschen';

  @override
  String get settingsWipeKryfo2 => 'Kryfo löschen';

  @override
  String get settingsYourProtections => 'Dein Schutz';

  @override
  String get settingsTorRouting => 'Tor-Routing';

  @override
  String get settingsOffFastMode => 'Aus · Schnell-Modus';

  @override
  String get settingsAppLock => 'App-Sperre';

  @override
  String get settingsCoverTraffic => 'Leichter Dummy-Verkehr';

  @override
  String get settingsCoverTrafficLine => 'Sendet kleine Dummy-Nachrichten an dein eigenes Postfach, während Kryfo genutzt wird.';

  @override
  String get settingsBlockedByAndroid => 'Von Android blockiert';

  @override
  String get settingsSpeedPrivacy => 'Tempo & Privatsphäre';

  @override
  String get settingsFast => 'Schnell';

  @override
  String get settingsOnion3Hops => 'Onion · 3 Stationen';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · Vorschau verborgen';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · Vorschau sichtbar';
  }

  @override
  String get settingsRunInBackground => 'Im Hintergrund laufen';

  @override
  String get settingsSoMessagesArrive => 'Damit Nachrichten ankommen';

  @override
  String get settingsTransport => 'Transport';

  @override
  String get settingsWhatTheNetworkIs => 'Was das Netzwerk gerade tut';

  @override
  String get settingsBlocked => 'Blockiert';

  @override
  String get settingsAcceptIntroductions => 'Vorstellungen annehmen';

  @override
  String get settingsFriendsCanIntroduceYou => 'Freunde können dich ihren Freunden vorstellen';

  @override
  String get settingsScamShield => 'Betrugsschutz';

  @override
  String get settingsScamShieldHint => 'Nur auf deinem Handy geprüft, nichts verlässt es';

  @override
  String get settingsScamShieldHintDesk => 'Nur auf deinem Computer geprüft, nichts verlässt ihn';

  @override
  String get typingNow => 'Schreibt';

  @override
  String get recordingVoiceNow => 'Nimmt Sprachnachricht auf';

  @override
  String get recordingVoiceShort => 'Nimmt auf';

  @override
  String get settingsTypingIndicator => 'Tippanzeige';

  @override
  String get settingsTypingIndicatorHint => 'Ihr seht beide, wenn die andere Person schreibt oder eine Sprachnachricht aufnimmt. Das geht direkt über Tor, nie über ein Relay.';

  @override
  String get settingsTypingOnionOnly => 'Verfügbar auf Privat';

  @override
  String get settingsTypingBridgesOff => 'Aus, solange Brücken genutzt werden: Wer deine Verbindung beobachtet, könnte die Tippsignale zuordnen. Ohne Brücken ist es von selbst wieder an.';

  @override
  String get contactTypingPhoneOnly => 'Tippen wird nur auf deinem Handy angezeigt.';

  @override
  String get settingsLightTheme => 'Helles Design';

  @override
  String get settingsSameProtectionBrighter => 'Gleicher Schutz, heller';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsAccentColour => 'Akzentfarbe';

  @override
  String get settingsColoursAndWallpaper => 'Farben und Hintergrund';

  @override
  String get settingsAppLock2 => 'App-Sperre';

  @override
  String get settingsYourPinAndA => 'Deine PIN und erweiterter Schutz';

  @override
  String get settingsPinWipePin => 'PIN · Lösch-PIN';

  @override
  String get settingsBackUpIdentity => 'Identität sichern';

  @override
  String get settingsEncryptedFile => 'Verschlüsselte Datei';

  @override
  String get settingsRestoreFromBackup => 'Aus Backup wiederherstellen';

  @override
  String get settingsReplaceCurrent => 'Ersetzt die aktuelle';

  @override
  String get settingsWhyKryfo => 'Warum Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Wie es dich schützt';

  @override
  String get settingsResetMyInviteLink => 'Einladungslink zurücksetzen';

  @override
  String get settingsOldLinksAndCodes => 'Alte Links und Codes funktionieren nicht mehr, für niemanden';

  @override
  String get settingsResetInviteLink => 'Einladungslink zurücksetzen?';

  @override
  String get settingsAnyoneWithAnOld => 'Wer einen alten Code oder Link hat, kann dich über keinen Weg mehr erreichen. Wer ihn hat, aber nie benutzt hat, braucht einen neuen von dir. Kontakte, Chats und Verlauf bleiben.';

  @override
  String get settingsReset => 'Zurücksetzen';

  @override
  String get settingsInviteResetShareThe => 'Einladung zurückgesetzt · teile den neuen Code';

  @override
  String get settingsWhatWeCanSee => 'Was wir sehen können';

  @override
  String get settingsTheHonestList => 'Die ehrliche Liste';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsReportAnIssue => 'Problem melden';

  @override
  String get settingsReportInKryfo => 'In Kryfo schreiben';

  @override
  String get settingsReportInKryfoSub => 'Der Chat mit Marios. Du kannst anonym schreiben.';

  @override
  String get settingsReportByEmail => 'E-Mail senden';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, aus deiner Mail-App';

  @override
  String get settingsBugOrSecurityFlaw => 'Fehler oder Sicherheitslücke';

  @override
  String get settingsOpenSource => 'Open Source';

  @override
  String get settingsLinkCopied => 'Link kopiert';

  @override
  String get settingsTheOfflineMapIn => 'Die Offline-Karte unter Werkzeuge basiert auf Natural Earth (gemeinfrei). Ortsnamen stammen von GeoNames, geonames.org, unter CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Nicht unabhängig auditiert. Alpha: gut zum Testen, noch nicht für Einsätze, bei denen viel auf dem Spiel steht.';

  @override
  String get settingsFollowTitle => 'GnosiWorks folgen (Entwickler)';

  @override
  String get settingsFollowBrowserNote => 'Öffnet sich in deinem Browser, außerhalb von Kryfo.';

  @override
  String get settingsFollowOpen => 'Öffnen';

  @override
  String settingsFollowOn(Object name) {
    return 'Auf $name folgen, außerhalb von Kryfo';
  }

  @override
  String get settingsDangerZone => 'Gefahrenzone';

  @override
  String get settingsWipeKryfoFromThis => 'Kryfo von diesem Handy löschen';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Kryfo von diesem Computer löschen';

  @override
  String get toolsMoreTools => 'Weitere Werkzeuge';

  @override
  String get toolsMakeAPrivateQr => 'Privaten QR-Code erstellen';

  @override
  String get toolsLinksWiFiContacts => 'Links, Wi-Fi, Kontakte und mehr. Offline erstellt';

  @override
  String get toolsLockAFile => 'Datei verschließen';

  @override
  String get toolsWithAPasswordOpens => 'Mit einem Passwort. Lässt sich überall mit age öffnen';

  @override
  String get toolsOpenALockedFile => 'Verschlossene Datei öffnen';

  @override
  String get toolsAnyAgeFileSomeone => 'Jede .age-Datei, die dir jemand geschickt hat';

  @override
  String get toolsWorksOfflineNoContacts => 'Funktioniert offline · keine Kontakte nötig';

  @override
  String get toolsUsefulFrom => 'Nützlich ab';

  @override
  String get toolsTheFirstMinute => 'der ersten Minute.';

  @override
  String get toolsEverythingHereHappensOn => 'Alles hier passiert auf diesem Handy. Nichts wird hochgeladen, und niemand sonst muss Kryfo haben.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Alles hier passiert auf diesem Computer. Nichts wird hochgeladen, und niemand sonst muss Kryfo haben.';

  @override
  String get toolsPhotoCleaner => 'Foto bereinigen';

  @override
  String get toolsRemovesHiddenInfo => 'Entfernt versteckte Infos (Metadaten) wie Ort, Zeit und Handymodell';

  @override
  String get toolsPickAPhotoAnd => 'Wähl ein Foto oder Video und sieh, was es verrät. Dann entfernst du alles mit einem Tipp. Du kannst es auch aus deiner Galerie mit Kryfo teilen.';

  @override
  String get toolsPickAPhotoAndDesk => 'Wähl ein Foto oder Video und sieh, was es verrät. Dann entfernst du alles mit einem Klick. Du kannst es auch hier ablegen oder einfügen.';

  @override
  String get toolsPickAPhoto => 'Foto wählen';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Transport';

  @override
  String get transportNothingHereLeavesThe => 'Nichts hier verlässt das Handy. Es ist derselbe Zustand, nach dem die Engine entscheidet, was sie tut.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Nichts hier verlässt den Computer. Es ist derselbe Zustand, nach dem die Engine entscheidet, was sie tut.';

  @override
  String get transportStayingAlive => 'Bleibt aktiv';

  @override
  String get transportCanSend => 'Kann senden';

  @override
  String get commonYes => 'Ja';

  @override
  String get transportNotYet => 'Noch nicht';

  @override
  String get transportOnline => 'Online';

  @override
  String get transportOffline => 'Offline';

  @override
  String get transportQueuedToSend => 'Wartet aufs Senden';

  @override
  String get transportOnionPublished => 'Onion veröffentlicht';

  @override
  String transportYes(Object uploads) {
    return 'Ja ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Versuche seit ${pubFor}s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'Pausiert für ${r}s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Fehlschläge',
      one: '$countString Fehlschlag',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Relais-Abonnements';

  @override
  String get transportLastSent => 'Zuletzt gesendet';

  @override
  String get transportNever => 'Nie';

  @override
  String transportSAgo(Object sx) {
    return 'vor $sx s';
  }

  @override
  String get transportLastReceived => 'Zuletzt empfangen';

  @override
  String transportSAgo2(Object rx) {
    return 'vor $rx s';
  }

  @override
  String get transportWithNoContactsThe => 'Ohne Kontakte abonniert die App keine Relais-Adressen, also kann dich keine Nachricht erreichen. Scanne jemanden, um das zu ändern.';

  @override
  String get transportWithNoContactsTheDesk => 'Ohne Kontakte abonniert die App keine Relais-Adressen, also kann dich keine Nachricht erreichen. Füge jemanden hinzu, um das zu ändern.';

  @override
  String get transportSendAnythingWaitingNow => 'Alles Wartende jetzt senden';

  @override
  String get transportSending => 'Wird gesendet…';

  @override
  String get transportNothingLeftWaiting => 'Nichts wartet mehr';

  @override
  String transportStillWaiting(Object count) {
    return 'Wartet noch: $count';
  }

  @override
  String get transportOff => 'Aus';

  @override
  String get transportStarting => 'Startet';

  @override
  String get transportBootstrapped => 'Hochgefahren';

  @override
  String get transportPublishingAddress => 'Veröffentliche Adresse';

  @override
  String get transportReachable => 'Erreichbar';

  @override
  String get transportOurRelayOnion => 'Unser Relais (Onion)';

  @override
  String get transportNever2 => 'nie';

  @override
  String get transportJustNow => 'Gerade eben';

  @override
  String transportMAgo(Object inMinutes) {
    return 'vor $inMinutes min';
  }

  @override
  String transportHAgo(Object inHours) {
    return 'vor $inHours h';
  }

  @override
  String transportDAgo(Object inDays) {
    return 'vor $inDays T';
  }

  @override
  String transportM(Object inMinutes) {
    return '$inMinutes min';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '$inHours h $d min';
  }

  @override
  String transportD(Object inDays) {
    return '$inDays T';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Ja · gerade eben geprüft';

  @override
  String transportNoLast(Object ago) {
    return 'Nein · zuletzt $ago';
  }

  @override
  String get transportLastMessageIn => 'Zuletzt empfangen';

  @override
  String get transportBatteryExemption => 'Akku-Ausnahme';

  @override
  String get transportUnknown => 'Unbekannt';

  @override
  String get transportExempt => 'Ausgenommen';

  @override
  String get transportNotExemptTapTo => 'Keine Ausnahme · zum Beheben tippen';

  @override
  String get transportProcessUp => 'Prozess läuft';

  @override
  String get transportLastStop => 'Letzter Stopp';

  @override
  String get transportStopKilled => 'Vom System abgebrochen';

  @override
  String get transportStopLowMemory => 'Wenig Speicher';

  @override
  String get transportStopCrashed => 'Abgestürzt';

  @override
  String get transportStopNotResponding => 'Reagierte nicht';

  @override
  String get transportStopByYou => 'Von dir beendet';

  @override
  String get transportStopByPhone => 'Vom Telefon beendet';

  @override
  String get transportStopBySecurityApp => 'Von der Sicherheits-App beendet';

  @override
  String get transportStopUpdated => 'Aktualisiert';

  @override
  String get transportStopBySystem => 'Vom System beendet';

  @override
  String get transportStopTooMuch => 'Zu viel verbraucht';

  @override
  String get transportStopPermission => 'Berechtigung geändert';

  @override
  String get transportStopClosedItself => 'Selbst beendet';

  @override
  String get transportStopOther => 'Beendet';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · Engine $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Letzter Relais-Eingang';

  @override
  String get transportLastCheckIn => 'Letzter Check-in';

  @override
  String get transportNoneYet => 'Noch keiner';

  @override
  String get transportLastTorReconnect => 'Letzte Tor-Neuverbindung';

  @override
  String get transportCatchUpByRelay => 'Nachholen pro Relais';

  @override
  String get transportControlPort => 'Steuerport';

  @override
  String get transportReconnects => 'Neuverbindungen';

  @override
  String get transportWhyNetwork => 'Netzwechsel';

  @override
  String get transportWhyHand => 'Von Hand';

  @override
  String get transportWhyRelays => 'Kein Relais antwortete';

  @override
  String get transportWhyStall => 'Start hing fest';

  @override
  String get transportWhyTorOff => 'Tor war aus';

  @override
  String get transportWhyDialer => '3 Minuten kein Relais';

  @override
  String get transportWhyOnion => 'Zurück auf Onion';

  @override
  String get transportWhyBridges => 'Brücken geändert';

  @override
  String get transportWhyAuto => 'Automatisch';

  @override
  String get transportWhyOffline => 'Kein Netz';

  @override
  String get transportWhyCircuits => 'Neue Kanäle';

  @override
  String get transportWhyOther => 'Anderes';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString Versuche',
      one: '$dialsString Versuch',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString Timeouts',
      one: '$timeoutsString Timeout',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Job-Läufe';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · zuletzt $ago';
  }

  @override
  String get transportQuietStretches => 'Stille Phasen';

  @override
  String get transportNone => 'Keine';

  @override
  String get transportClearThisRecord => 'Protokoll leeren';

  @override
  String get transportNothingYetThisProcess => 'Noch nichts in diesem Prozess';

  @override
  String transportM2(Object mins) {
    return '$mins min';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '$mins h $mins2 min';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t bis $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empfohlen von $countString',
      one: 'Empfohlen von',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmosphäre';

  @override
  String get wallpaperJustForYouThey => 'Nur für dich. Die anderen sehen ihren eigenen.';

  @override
  String get wallpaperYourPhoto => 'Dein Foto';

  @override
  String get wallpaperDefault => 'Standard';

  @override
  String get wallpaperDim => 'Hintergrund abdunkeln';

  @override
  String get wallpaperNotSet => 'Der Hintergrund wurde nicht gesetzt. Versuch es noch einmal.';

  @override
  String get wallpaperFromYourPhotos => 'Aus deinen Fotos';

  @override
  String get wallpaperKeepIt => 'Behalten';

  @override
  String get whyKryfoWhyKryfo => 'Warum Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KRIE-fo · griechisch für verborgen.\nEin stiller Ort zum Reden, so gebaut, dass niemand zusieht.';

  @override
  String get whyKryfoRoutedThroughTor => 'Über Tor geleitet';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Standardmäßig reist jede Nachricht durch Tor, eine Kette von Relais. Niemand, weder wir noch dein Netzwerk, kann sehen, mit wem du sprichst oder wo du bist.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Ende-zu-Ende-verschlüsselt';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Nachrichten werden mit Schlüsseln versiegelt, die nur du und die Person, mit der du sprichst, haben. Wir können sie nicht lesen.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Keine Server, die dein Leben speichern';

  @override
  String get whyKryfoNoAccountNoPhone => 'Kein Konto, keine Telefonnummer, kein zentraler Server, der deine Chats speichert. Sie liegen auf diesem Handy, verschlüsselt gespeichert.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Kein Konto, keine Telefonnummer, kein zentraler Server, der deine Chats speichert. Sie liegen auf diesem Computer, verschlüsselt gespeichert.';

  @override
  String get whyKryfoNothingLeaks => 'Nichts sickert durch';

  @override
  String get whyKryfoNoReceiptsTyping => 'Keine Lesebestätigungen, keine hochgeladene Kontaktliste. Dass du schreibst, sieht nur die Person, der du schreibst, direkt über Tor, nie über einen Server. Die meisten Apps geben Metadaten preis. Kryfo ist so gebaut, dass es das nicht tut.';

  @override
  String get whyKryfoVerifyItIsReally => 'Prüfe, ob es wirklich die Person ist';

  @override
  String get whyKryfoCompareASafetyNumber => 'Vergleiche eine Sicherheitsnummer persönlich oder über einen Kanal, dem du vertraust, damit du weißt, dass sich niemand als dein Kontakt ausgibt.';

  @override
  String get whyKryfoTheHonestPart => 'Der ehrliche Teil';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo ist in der Alpha-Phase und wurde nicht auditiert. Die Kryptografie ist echt, aber noch hat sie keine externe Fachperson geprüft, also verlass dich noch nicht darauf, wenn deine Sicherheit davon abhängt.';

  @override
  String get cleanerLocation => 'Standort';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'schon von Android geleert';

  @override
  String get cleanerPhoneModel => 'Handymodell';

  @override
  String get cleanerTimeTaken => 'Aufnahmezeit';

  @override
  String get cleanerSerialNumber => 'Seriennummer';

  @override
  String get cleanerOwnerName => 'Name des Besitzers';

  @override
  String get cleanerHiddenThumbnail => 'Verstecktes Vorschaubild';

  @override
  String get cleanerContentCredentials => 'Inhaltsnachweise';

  @override
  String get cleanerHdrLayer => 'HDR-Ebene';

  @override
  String get cleanerDataAfterThePicture => 'Daten hinter dem Bild';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weitere Felder',
      one: '$countString weiteres Feld',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Vier zufällige Wörter schlagen ein cleveres.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zu kurz. Mindestens $countString Zeichen.',
      one: 'Zu kurz. Mindestens $countString Zeichen.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Schwach. Wer die Datei hat, kann beliebig schnell raten.';

  @override
  String get lockWordsFairLongerIsStronger => 'Okay. Länger ist stärker.';

  @override
  String get lockWordsStrongFourRandomWords => 'Stark. Vier zufällige Wörter schlagen ein cleveres.';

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
      other: '$countString Meter',
      one: '$countString Meter',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Weit weg von jedem Ort';

  @override
  String photoStoryNear(Object where) {
    return 'Bei $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'Etwa $near km von $where';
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
  String get photoStoryNotAKindKryfo => 'Kein Format, das Kryfo lesen kann.';

  @override
  String get photoStorySoItWillNot => 'Deshalb rät es nicht.';

  @override
  String get photoStoryThisFileIsDamaged => 'Diese Datei ist beschädigt oder abgeschnitten.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo konnte sie nicht bis zum Ende lesen.';

  @override
  String get photoStoryWhereItWasRecorded => 'Wo es aufgenommen wurde';

  @override
  String get photoStoryWhereItWasTaken => 'Wo es aufgenommen wurde';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Standort: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Höhe über dem Meer: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Standort von Android verborgen';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android leert ihn, wenn ein Foto auf diesem Weg gewählt wird. Teilst du es aus deiner Galerie mit Kryfo, bleibt er oft erhalten. Das Foto in deiner Galerie hat ihn vielleicht noch.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Standort: von Android geleert, bevor Kryfo ihn gesehen hat';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Aufgenommen mit';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Handy oder Kamera: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Wann es aufgenommen wurde';

  @override
  String get photoStoryToTheSecondWith => 'Auf die Sekunde, mit Zeitzone';

  @override
  String get photoStoryToTheSecond => 'Auf die Sekunde';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Zeit: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Objektiv';

  @override
  String photoStoryLens2(Object lens) {
    return 'Objektiv: $lens';
  }

  @override
  String get photoStorySoftware => 'Software';

  @override
  String photoStorySoftware2(Object software) {
    return 'Software: $software';
  }

  @override
  String get photoStorySerialNumber => 'Seriennummer';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Seriennummer: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Name des Besitzers';

  @override
  String photoStoryOwner(Object r) {
    return 'Besitzer: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Verstecktes Vorschaubild';

  @override
  String get photoStoryASmallCopyOf => 'Eine kleine Kopie des Bildes in der Datei. Sie kann zeigen, was ein Zuschnitt entfernt hat';

  @override
  String get photoStoryMakerNotes => 'Herstellernotizen';

  @override
  String get photoStoryMakerNotesABlock => 'Herstellernotizen: ein Block, den nur der Hersteller lesen kann';

  @override
  String get photoStoryEditingHistory => 'Bearbeitungsverlauf';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: Bearbeitungsverlauf und Tags';

  @override
  String get photoStoryCaptions => 'Beschriftung';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: Beschriftungen und Urheberangaben';

  @override
  String get photoStoryComment => 'Kommentar';

  @override
  String get photoStoryAWrittenComment => 'Ein geschriebener Kommentar';

  @override
  String get photoStoryContentCredentials => 'Inhaltsnachweise';

  @override
  String get photoStorySecondPicture => 'Zweites Bild';

  @override
  String get photoStoryASecondPictureInside => 'Ein zweites Bild in der Datei';

  @override
  String get photoStoryMotionVideo => 'Bewegungsvideo';

  @override
  String get photoStoryAShortVideoInside => 'Ein kurzes Video in der Datei';

  @override
  String get photoStorySaveTime => 'Speicherzeit';

  @override
  String get photoStoryTheTimeItWas => 'Wann sie zuletzt gespeichert wurde';

  @override
  String get photoStoryTimeStamps => 'Zeitstempel';

  @override
  String get photoStoryCreationTimeStamps => 'Erstellungszeitstempel';

  @override
  String get photoStoryDataAfterThePicture => 'Daten hinter dem Bild';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Daten hinter dem Ende des Bildes: $countString Byte',
      one: 'Daten hinter dem Ende des Bildes: $countString Byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Textfeld: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Video-Tag: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Außerdem: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Kameraeinstellungen (Blitz, Fokus, Belichtung)',
      one: '$countString Kameraeinstellung (Blitz, Fokus, Belichtung)',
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
      other: '$countString weitere Felder',
      one: '$countString weiteres Feld',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Kameraeinstellungen';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Auf etwa $metres genau.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Genug, um die Tür zu finden.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Genug, um die Straße zu finden.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Genug, um die Gegend zu finden.';

  @override
  String get photoStoryItKnowsWhereYou => 'Es weiß, wo du warst.';

  @override
  String get photoStoryDownToTheBuilding => 'Bis aufs Gebäude genau.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android hat den Standort verborgen.';

  @override
  String get photoStoryTheOriginalMayStill => 'Das Original hat ihn vielleicht noch.';

  @override
  String get photoStoryNoLocationInThis => 'Hier ist kein Standort drin.';

  @override
  String get photoStoryItStillSaysPlenty => 'Es verrät trotzdem viel.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Dieses weiß nichts.';

  @override
  String get photoStoryNothingToRemove => 'Nichts zu entfernen.';

  @override
  String get qrPayloadOpensALink => 'ÖFFNET EINEN LINK';

  @override
  String qrPayloadOpens(Object host) {
    return 'ÖFFNET $host';
  }

  @override
  String get qrPayloadShowsANote => 'ZEIGT EINE NOTIZ';

  @override
  String get qrPayloadScanToJoin => 'SCANNEN & VERBINDEN';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'SCANNEN & VERBINDEN · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Ein Netzwerkname hat höchstens 32 Zeichen.';

  @override
  String get qrPayloadAWiFiPassword => 'Ein Wi-Fi-Passwort hat mindestens 8 Zeichen.';

  @override
  String get qrPayloadSavesAContact => 'SPEICHERT EINEN KONTAKT';

  @override
  String get qrPayloadWritesAnEmail => 'SCHREIBT EINE E-MAIL';

  @override
  String get qrPayloadThatDoesNotLook => 'Das sieht nicht nach einer E-Mail-Adresse aus.';

  @override
  String get qrPayloadCallsANumber => 'RUFT EINE NUMMER AN';

  @override
  String get qrPayloadWritesAText => 'SCHREIBT EINE SMS';

  @override
  String get qrPayloadOpensAMap => 'ÖFFNET EINE KARTE';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'Der Breitengrad reicht von -90 bis 90, der Längengrad von -180 bis 180.';

  @override
  String get qrPayloadPayThisAddress => 'AN DIESE ADRESSE ZAHLEN';

  @override
  String get qrPayloadABitcoinAddressIs => 'Eine Bitcoin-Adresse besteht nur aus Buchstaben und Ziffern.';

  @override
  String get qrPayloadTheAmountIsIn => 'Der Betrag ist in BTC, mit bis zu 8 Nachkommastellen.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names und $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$names, $names2 und $restString weiteren Personen, die du kennst',
      one: '$names, $names2 und $restString weiteren Person, die du kennst',
    );
    return '$_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Empfohlen von $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Vorgestellt von $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Damit teilst du die Adresse von $a mit $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo konnte nicht starten';

  @override
  String get bootFailedThisIsAFault => 'Das ist ein Fehler auf diesem Gerät, nicht im Netzwerk. Tor ist nicht beteiligt.';

  @override
  String get bootFailedKeysDidNotAnswer => 'Der Schlüsselspeicher deines Telefons antwortet nicht mehr. Kryfo zu schließen und wieder zu öffnen hilft meistens.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'Der Schlüsselspeicher dieses Computers antwortet nicht mehr. Kryfo zu schließen und wieder zu öffnen hilft meistens.';

  @override
  String get bootFailedCloseAndReopen => 'Kryfo schließen und wieder öffnen';

  @override
  String get bootFailedStillStuck => 'Wenn ein neuer Versuch nicht hilft';

  @override
  String get bootFailedRestoreBackup => 'Backup wiederherstellen';

  @override
  String get bootFailedStartFresh => 'Neu anfangen';

  @override
  String get bootFailedStartFreshTitle => 'Neu anfangen?';

  @override
  String get bootFailedStartFreshLine => 'Das löscht alles, was Kryfo auf diesem Handy hat: Chats, Kontakte, Medien, versteckte Chats und deine drei Wörter. Eine Backup-Datei, die woanders gespeichert ist, bleibt unberührt.';

  @override
  String get bootFailedStartFreshLineDesk => 'Das löscht alles, was Kryfo auf diesem Computer hat: Chats, Kontakte, Medien, versteckte Chats und deine drei Wörter. Eine Backup-Datei, die woanders gespeichert ist, bleibt unberührt.';

  @override
  String get bootFailedStartFreshNext => 'Weiter';

  @override
  String get bootFailedStartFreshSure => 'Alles auf diesem Handy löschen?';

  @override
  String get bootFailedStartFreshSureDesk => 'Alles auf diesem Computer löschen?';

  @override
  String get bootFailedStartFreshSureLine => 'Das lässt sich nicht rückgängig machen. Kryfo schließt sich und startet wie frisch installiert.';

  @override
  String get bootFailedStartFreshYes => 'Löschen und neu anfangen';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Diesen Link kann Kryfo nicht lesen';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '$who hinzufügen?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Das ist eine Einladung zum Gespräch mit $who. Füge die Person nur hinzu, wenn du weißt, woher der Link kommt.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Hinzufügen';

  @override
  String get kryfoLinkTextNotNow => 'Nicht jetzt';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'Du hast $who schon';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Du nennst jemanden in deinen Chats $who. Dieser Link ist von jemand anderem. Füge die Person nur hinzu, wenn du weißt, woher er kommt.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return '$roomName beitreten';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Kryfo-Link';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return '$who hinzufügen';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Wegwerf-Raum';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Dieser Raum ist geschlossen';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Schließt in $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Schließt in $time · bis zu $capString',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Beitreten';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Du trittst mit einem eigens für diesen Raum erstellten Schlüssel bei. Niemand darin sieht deine drei Wörter.';

  @override
  String get linkStubFetchedOverTorBy => 'Über Tor abgerufen · von deinem Gerät';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Über Tor abgerufen · vom Gerät der anderen Person';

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
  String get mediaBubblesFile => 'DATEI';

  @override
  String get mediaBubblesAudioUnavailable => 'Audio nicht verfügbar';

  @override
  String get mediaBubblesHidden => 'Verborgen';

  @override
  String get mediaBubblesPlaying => 'Wird abgespielt';

  @override
  String get mediaBubblesSendPhoto => 'Foto senden';

  @override
  String get mediaBubblesAddACaption => 'Beschriftung…';

  @override
  String get motionStandby => 'WARTET';

  @override
  String get motionConnecting => 'VERBINDE';

  @override
  String get motionBuilding => 'BAUE AUF';

  @override
  String get motionPublishing => 'VERÖFFENTLICHE';

  @override
  String get motionReady => 'BEREIT';

  @override
  String get motionPreparingToConnect => 'Bereite Verbindung vor';

  @override
  String get motionFindingAPrivatePath => 'Suche einen privaten Weg';

  @override
  String get motionCarvingThePath => 'Bahne den Weg';

  @override
  String get motionAnnouncingYourArrival => 'Kündige deine Ankunft an';

  @override
  String get motionYouReAnonymous => 'Du bist anonym';

  @override
  String get motionReadyToChat => 'Bereit zum Chatten';

  @override
  String get motionTorIsStartingIn => 'Tor startet im Hintergrund. Diese Grafik leuchtet auf, während die Verbindung entsteht.';

  @override
  String get motionMakingAFreshRoute => 'Baue eine neue Route über anonyme Relais.';

  @override
  String get motionBouncingThroughRelaysSo => 'Springe über Relais, damit niemand das zu dir zurückverfolgen kann.';

  @override
  String get motionTellingTheNetworkYou => 'Sage dem Netzwerk, dass du online bist, ohne zu verraten, wo.';

  @override
  String get motionYourIpIsHidden => 'Deine IP ist verborgen. Nur Leute mit deinem Kryfo können dich erreichen.';

  @override
  String get motionAddressFinishing => 'Nachrichten gehen schon über Tor raus. Deine private Adresse wird im Hintergrund fertig eingerichtet.';

  @override
  String get motionBuilding2 => 'im Aufbau';

  @override
  String get motionOpen => 'offen';

  @override
  String get motionLive => 'aktiv';

  @override
  String motionCircuit(Object circuit) {
    return 'Kanal · *$circuit*';
  }

  @override
  String get motionDelivered => 'Zugestellt';

  @override
  String get motionSent => 'Gesendet';

  @override
  String get motion1Hop => '1 Station';

  @override
  String get motion3Hops => '3 Stationen';

  @override
  String get movedStripThisKryfoHasMoved => 'Dieses Kryfo ist auf ein anderes Gerät umgezogen. Nichts, was von hier gesendet wird, erreicht jemanden.';

  @override
  String get navBarChats => 'Chats';

  @override
  String get navBarTools => 'Werkzeuge';

  @override
  String get navBarSupport => 'Unterstützen';

  @override
  String get navBarMe => 'Ich';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Deine Einladung wird bereitgelegt';

  @override
  String get pairCodePanelYourInviteIsNot => 'Deine Einladung ist noch nicht bereit';

  @override
  String get pairCodePanelWorking => 'Einen Moment';

  @override
  String get pairCodePanelBurned => 'Der Code ist verschwunden. Erstelle einen neuen, wenn die Person bereit ist.';

  @override
  String get pairCodePanelCodeCopied => 'Code kopiert';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Verschwindet in $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'Die Person tippt auf Hinzufügen, wählt Code und gibt diese ein.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Angeheftete Nachrichten · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Angeheftete Nachrichten';

  @override
  String get pinsPhoto => 'Foto';

  @override
  String get pinsVoiceMessage => 'Sprachnachricht';

  @override
  String get pinsMessage => 'Nachricht';

  @override
  String pinsToday(Object hm) {
    return 'Heute · $hm';
  }

  @override
  String get pinsPinned => 'Angeheftet';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength von $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Noch nichts angeheftet. Halte eine Nachricht gedrückt und wähle Anheften, dann wartet sie hier für alle im Chat.';

  @override
  String get pinsJump => 'Springen';

  @override
  String get pinsUnpin => 'Loslösen';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · über Tor abgerufen';
  }

  @override
  String get previewStripDropThePreview => 'Vorschau weglassen';

  @override
  String get previewStripAddPreview => 'Vorschau hinzufügen';

  @override
  String get previewStripFetchingOverTor => 'Rufe über Tor ab…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Keine Abkürzungen, keine Spuren';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'Das Netzwerk, das dich privat hält, wärmt sich auf';

  @override
  String get torBootSplashMadeOnThisPhone => 'Auf diesem Handy erstellt. Nichts wird irgendwohin gesendet.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Auf diesem Computer erstellt. Nichts wird irgendwohin gesendet.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'Der erste Start dauert einen Moment · nur beim Hochfahren';

  @override
  String get torBootSplashTakingLonger => 'Das dauert länger als sonst';

  @override
  String get torBootSplashHopEntry => 'Eingang';

  @override
  String get torBootSplashHopMiddle => 'Mitte';

  @override
  String get torBootSplashHopExit => 'Ausgang';

  @override
  String get videoBubbleNothingHereOpensThat => 'Hier kann das nichts öffnen · wird stattdessen geteilt';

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
  String get notificationsChannelName => 'Nachrichten';

  @override
  String get cameraClose => 'Schließen';

  @override
  String get cameraFlash => 'Blitz';

  @override
  String get cameraPhoto => 'Foto';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Neu aufnehmen';

  @override
  String get seenIntroductions => 'Vorstellungen';

  @override
  String get donateAddress => 'Adresse';

  @override
  String get donateCopy => 'Kopieren';

  @override
  String get donateDone => 'Fertig';

  @override
  String get donateTierSupporter => 'Unterstützer';

  @override
  String get donateTierPatron => 'Förderer';

  @override
  String get donateTierGuardian => 'Hüter';

  @override
  String get chatBlock => 'Blockieren';

  @override
  String get chatDecline => 'Ablehnen';

  @override
  String get chatAccept => 'Annehmen';

  @override
  String get bridgesConnecting => 'Verbinde';

  @override
  String get restoreMade => 'Erstellt';

  @override
  String get restoreContacts => 'Kontakte';

  @override
  String get restoreMessages => 'Nachrichten';

  @override
  String get restoreAttachments => 'Anhänge';

  @override
  String get restoreHiddenChats => 'Versteckte Chats';

  @override
  String get restoreHiddenFollow => 'Deine versteckten Chats, unter einer neuen PIN für versteckte Chats, die du am Ende wählst.';

  @override
  String get restoreChooseHiddenPin => 'Dieses Backup enthält versteckte Chats. Wähle eine PIN für versteckte Chats.';

  @override
  String get restoreHiddenLockFirst => 'Versteckte Chats brauchen die App-Sperre, deshalb bekommt Kryfo zuerst eine eigene PIN.';

  @override
  String get profileIdentity => 'Identität';

  @override
  String get avatarPickerShape => 'Form';

  @override
  String get avatarPickerColour => 'Farbe';

  @override
  String get avatarPickerTurn => 'Drehung';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString von $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Deine Initiale';

  @override
  String get transportStatus => 'Status';

  @override
  String get transportBootstrap => 'Start';

  @override
  String get transportNetwork => 'Netzwerk';

  @override
  String get transportConnectivity => 'Verbindung';

  @override
  String get transportRelays => 'Relais';

  @override
  String get transportTraffic => 'Datenverkehr';

  @override
  String get transportContacts => 'Kontakte';

  @override
  String get transportKnown => 'Bekannt';

  @override
  String get transportListening => 'Lauscht';

  @override
  String get transportMemory => 'Speicher';

  @override
  String get settingsConnected => 'Verbunden';

  @override
  String get settingsOn => 'An';

  @override
  String get settingsOff => 'Aus';

  @override
  String get settingsPaused => 'Pausiert';

  @override
  String get settingsCoverFast => 'Pausiert im Schnell-Modus';

  @override
  String get settingsCoverAlwaysOn => 'Braucht „Immer an“';

  @override
  String get settingsCoverSaver => 'Pausiert bei Datensparmodus';

  @override
  String get settingsCoverPush => 'Pausiert eine Weile nach Push';

  @override
  String get settingsCoverOffline => 'Pausiert, da offline';

  @override
  String get settingsCoverStarting => 'Startet…';

  @override
  String get settingsCoverStartingLine => 'Wartet, bis unsere Server bereit sind';

  @override
  String get coverInfoLabel => 'Über leichten Dummy-Verkehr';

  @override
  String get coverInfoBody => 'Sendet kleine Dummy-Nachrichten an dein eigenes Postfach, während Kryfo genutzt wird, damit deine echten Nachrichten schwerer zu erkennen sind.';

  @override
  String get coverInfoRunsWhen => 'Er läuft, wenn:';

  @override
  String get coverInfoPrivate => 'Privat-Modus an ist';

  @override
  String get coverInfoSaverOff => 'Datensparmodus aus ist';

  @override
  String get coverInfoOpen => 'Kryfo offen ist (oder am PC im Tray)';

  @override
  String get coverInfoGotIt => 'Verstanden';

  @override
  String get coverInfoMet => 'Ja';

  @override
  String get coverInfoNotMet => 'Gerade nicht';

  @override
  String get settingsNotifications => 'Benachrichtigungen';

  @override
  String get settingsPrivacy => 'Privatsphäre';

  @override
  String get settingsSecurity => 'Sicherheit';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsProtectBackup => 'Backup';

  @override
  String get settingsBackupNotYet => 'Noch nicht';

  @override
  String get settingsBackupToday => 'Heute';

  @override
  String get settingsBackupYesterday => 'Gestern';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $count Tagen',
      one: 'Vor $count Tag',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Stimme';

  @override
  String get settingsAbout => 'Über';

  @override
  String get wallpaperGradients => 'Verläufe';

  @override
  String get wallpaperPatterns => 'Muster';

  @override
  String get wallpaperMoods => 'Stimmungen';

  @override
  String get confirmSheetKeep => 'Behalten';

  @override
  String get confirmSheetSave => 'Speichern';

  @override
  String get confirmSheetCancel => 'Abbrechen';

  @override
  String get bridgesFoundAVolunteer => 'Freiwilligen gefunden, verbinde';

  @override
  String get bridgesScanABridgeCode => 'Brückencode scannen';

  @override
  String get settingsBridgesForNetworksThat => 'Brücken für Netzwerke, die Tor blockieren';

  @override
  String get bridgesCouldNotReachTheTor => 'Das Tor-Projekt war nicht erreichbar';

  @override
  String get torBootSplashConnect => 'Verbinden';

  @override
  String get bridgesOffline => 'Offline';

  @override
  String get bridgesNothingGotThrough => 'Nichts kam durch';

  @override
  String get bridgesPasteABridge => 'Brücke einfügen';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo kann das Tor-Projekt nach einer Brücke fragen, um die Sperre zu umgehen.';

  @override
  String get bridgesNotNeededRightNow => 'Gerade nicht nötig';

  @override
  String get bridgesBuiltInBridges => 'Eingebaute Brücken';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo kommt jetzt um Tor-Sperren herum';

  @override
  String get bridgesThatSNotABridge => 'Das ist keine Brückenzeile';

  @override
  String get transportBridgeError => 'Letzter Fehler';

  @override
  String get bridgesDirect => 'Direkt';

  @override
  String get bridgesAskingTheTorProject => 'Frage das Tor-Projekt, was hier funktioniert…';

  @override
  String get bridgesNoneOfTheseAre => 'Keine dieser Zeilen ist eine Brückenzeile, die Kryfo versteht.';

  @override
  String get bridgesAutomatic => 'Automatisch';

  @override
  String get bridgesStraightToTor => 'Direkt zu Tor, keine Brücke nötig';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo verbindet sich, sobald du wieder online bist.';

  @override
  String get bridgesMore => 'Mehr';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Versuche einen anderen Weg… ($attempt von $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Suche einen Freiwilligen';

  @override
  String get bridgesFastestWhereTorIsnt => 'Am schnellsten, wo Tor nicht blockiert ist. Kryfo verbindet sich nie außerhalb von Tor.';

  @override
  String get transportBridgePhase => 'Phase';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Schläft zwischen den Check-ins';

  @override
  String get bridgesThroughABridge => 'Über eine Brücke';

  @override
  String get bridgesAskingForAFreshBridge => 'Frage das Tor-Projekt nach einer neuen Brücke';

  @override
  String get bridgesBuiltIn => 'eingebaut';

  @override
  String get bridgesPasteOrScanALineDesk => 'Füge eine Zeile vom Tor-Projekt oder von jemandem ein, dem du vertraust.';

  @override
  String get bridgesDetails => 'Details';

  @override
  String get transportBridgeMode => 'Brücken';

  @override
  String get bridgesYourBridgeCouldNot => 'Deine Brücke konnte nicht starten';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo bleibt lieber offline, als ohne sie zu verbinden.';

  @override
  String get bridgesSignInToThisWifi => 'Melde dich in diesem Wi-Fi an';

  @override
  String get bridgesThisNetworkWantsA => 'Dieses Netzwerk will zuerst eine Anmeldung. Sobald du drin bist, verbindet sich Kryfo.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Dieses Netzwerk will zuerst eine Anmeldung. Melde dich im Browser an oder prüf die Netzwerkverbindung des Computers. Sobald du drin bist, verbindet sich Kryfo.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Warte auf Wi-Fi-Anmeldung';

  @override
  String get bridgesOpenWifiSettings => 'Wi-Fi-Einstellungen öffnen';

  @override
  String get bridgesUsingBuiltIn => 'Nutzt eingebaute Brücken';

  @override
  String get bridgesUsingSnowflake => 'Nutzt Snowflake';

  @override
  String get bridgesUsingTorProject => 'Nutzt Brücken vom Tor-Projekt';

  @override
  String get bridgesBridgeRemoved => 'Brücke entfernt';

  @override
  String get bridgesUndo => 'Rückgängig';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Brücke $n entfernen';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Automatisch einschalten';

  @override
  String get bridgesPasteABridgeLine => 'Brückenzeile einfügen';

  @override
  String get bridgesInUse => 'Aktiv';

  @override
  String get bridgesPasteTheLineThey => 'Füge eine Brückenzeile ein oder scanne ihren Code. Nimm Zeilen vom Tor-Projekt oder von Leuten, die du kennst.';

  @override
  String get bridgesYouReOnAMode => 'Dein Modus nutzt Tor nicht. Diese Einstellungen gelten, wenn du zurückwechselst.';

  @override
  String get bridgesPasteOrScanALine => 'Füge eine Zeile vom Tor-Projekt oder von jemandem ein, dem du vertraust, oder scanne sie.';

  @override
  String get bridgesNothingYet => 'Noch nichts';

  @override
  String get torBootSplashIfTorIsBlocked => 'Wenn Tor bei dir blockiert oder überwacht wird, kann Kryfo stattdessen über eine Brücke starten.';

  @override
  String get bridgesScanACode => 'Code scannen';

  @override
  String get bridgesSwitchToAutomatic => 'Auf Automatisch umstellen';

  @override
  String get bridgesClockWrong => 'Datum oder Uhrzeit deines Handys scheinen falsch zu sein';

  @override
  String get bridgesClockWrongDesk => 'Datum oder Uhrzeit deines Computers scheinen falsch zu sein';

  @override
  String get bridgesClockWrongFix => 'Stell sie in den Einstellungen deines Handys richtig.';

  @override
  String get bridgesClockWrongFixDesk => 'Stell sie in den Einstellungen deines Computers richtig.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Tor ist hier blockiert oder überwacht';

  @override
  String get torBootSplashStartThroughABridge => 'Über eine Brücke starten';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Kryfo versucht Tor hier nie direkt. Es findet selbst eine Brücke, die funktioniert, oder du wählst als Nächstes deine eigene.';

  @override
  String get bridgesTryingAnotherWay => 'Versuche einen anderen Weg…';

  @override
  String get bridgesFindingAWayIn => 'Suche einen Weg…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Läuft über den Computer eines Freiwilligen. Schwer zu blockieren, startet langsam.';

  @override
  String get bridgesTorSeemsBlocked => 'Tor scheint in diesem Netzwerk blockiert zu sein';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor ist in diesem Netzwerk blockiert';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo konnte $countString dieser Zeilen nicht lesen',
      one: 'Kryfo konnte $countString dieser Zeilen nicht lesen',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, ohne Brücke';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo findet einen Weg, der dort funktioniert, wo du bist.';

  @override
  String get bridgesTorVpnLine => 'In einem Tor-VPN wie Orbot startet Kryfo über eine Brücke.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Diese Brücke kommt nicht durch';

  @override
  String get bridgesBridgesTheTorProject => 'Brücken, die du früher vom Tor-Projekt bekommen hast.';

  @override
  String get bridgesConnectingDots => 'Verbinde…';

  @override
  String get bridgesNotNow => 'Nicht jetzt';

  @override
  String get bridgesObfs4BridgesThatCome => 'Brücken, die Kryfo mitbringt (obfs4). Schnell ausprobiert, oft blockiert.';

  @override
  String get bridgesYourNetworkMayBe => 'Dein Netzwerk ist vielleicht eingeschränkt';

  @override
  String get bridgesCheckingForMessages => 'Suche nach Nachrichten…';

  @override
  String get bridgesSavedLines => 'Gespeicherte Zeilen';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Füge eine Brückenzeile ein. Nimm Zeilen vom Tor-Projekt oder von Leuten, die du kennst.';

  @override
  String get bridgesPastedLower => 'eingefügt';

  @override
  String get bridgesAlmostThere => 'Gleich geschafft';

  @override
  String get bridgesUseThisBridge => 'Diese Brücke nutzen';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese $countString Brücken nutzen',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Methode';

  @override
  String get bridgesPointAtTheBridge => 'Richte die Kamera auf den QR-Code der Brücke';

  @override
  String get bridgesConnectingThroughYourBridge => 'Verbinde über deine Brücke…';

  @override
  String get bridgesThisLineIsTooLong => 'Diese Zeile ist zu lang für Tor.';

  @override
  String get bridgesAutomaticFindsAWay => '„Automatisch“ findet von selbst einen Weg, wenn Tor blockiert ist. Um eine Brücke zu finden, kann Kryfo das Tor-Projekt fragen, wenn du einverstanden bist.';

  @override
  String get bridgesFromTheTorProjectLower => 'vom Tor-Projekt';

  @override
  String get bridgesBridgesGoDeadWithout => 'Brücken können ohne Vorwarnung ausfallen. „Automatisch“ kann einen anderen Weg finden.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Wenn Tor blockiert ist, fragt „Automatisch“ das Tor-Projekt, was in deinem Land funktioniert.';

  @override
  String get bridgesPlainAdvice => 'Kryfo wählt Brücken automatisch. Snowflake und WebTunnel funktionieren fast überall. Wenn eine nicht verbindet, probier eine andere, hol dir eine private Brücke vom Tor-Projekt oder frag Freunde nach einer Brückenzeile.';

  @override
  String get bridgesPrivateHint => 'Keine automatische Verbindung? Hol dir eine private Brücke vom Tor-Projekt und füge sie unten ein.';

  @override
  String get bridgesPrivateWebsite => 'Website';

  @override
  String get bridgesPrivateEmail => 'E-Mail';

  @override
  String get bridgesPrivateEmailFrom => 'Schick sie von Gmail oder Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return '$what kopieren';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what kopiert';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return '$what öffnen';
  }

  @override
  String get bridgesWatchedTitle => 'Mein Netzwerk wird überwacht';

  @override
  String get bridgesWatchedLine => 'Kryfo versucht Tor nie ohne Brücke.';

  @override
  String get bridgesWatchedFastCost => 'Dein Netzwerk kann sehen, dass du Kryfo nutzt.';

  @override
  String get bridgesWatchedDirectCost => 'Dein Netzwerk kann sehen, dass du Tor nutzt.';

  @override
  String get bridgesWatchedNowAuto => 'Jetzt auf Automatisch, Tor startet also immer über eine Brücke';

  @override
  String get bridgesAskTorProject => 'Tor-Projekt fragen';

  @override
  String get bridgesTooLongForTor => 'Zu lang für Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo kann diese Zeile nicht nutzen';

  @override
  String get bridgesTryAutomatic => 'Automatisch ausprobieren';

  @override
  String get bridgesNoInternet => 'Kein Internet';

  @override
  String get bridgesConnection => 'Verbindung';

  @override
  String get bridgesGetABridge => 'Brücke holen';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageMatchPhone => 'Wie das Handy';

  @override
  String get languageMatchPhoneDesk => 'Wie das System';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Wie das Handy ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Wie das System ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo baut sich in der neuen Sprache neu auf und öffnet deine Chats.';

  @override
  String languageButton(Object language) {
    return 'Sprache: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo ist an';

  @override
  String get androidServiceText => 'Deine verschlüsselte Leitung bleibt offen, damit Nachrichten ankommen';

  @override
  String get androidChannelName => 'Verbunden bleiben';

  @override
  String get androidChannelDescription => 'Hält Kryfo verbunden, damit verschlüsselte Nachrichten ankommen, während es geschlossen ist. Wenn du das ausschaltest, stoppt die Zustellung.';

  @override
  String get videoViewerPlay => 'Abspielen';

  @override
  String get videoViewerPause => 'Pause';

  @override
  String get videoViewerPlayAgain => 'Nochmal abspielen';

  @override
  String get videoViewerCannotPlay => 'Dieses Handy kann das Video hier nicht abspielen.';

  @override
  String get videoViewerCannotPlayDesk => 'Dieser Computer kann das Video hier nicht abspielen.';

  @override
  String get videoViewerOpenElsewhere => 'In anderer App öffnen';

  @override
  String get photoKnowsLookedFor => 'Gesucht nach';

  @override
  String get photoKnowsNotInIt => 'Nicht drin';

  @override
  String get languageNameEn => 'Englisch';

  @override
  String get languageNameDe => 'Deutsch';

  @override
  String get languageNameFr => 'Französisch';

  @override
  String get languageNameEs => 'Spanisch';

  @override
  String get languageNamePt => 'Portugiesisch (Brasilien)';

  @override
  String get languageNameIt => 'Italienisch';

  @override
  String get languageNameRu => 'Russisch';

  @override
  String get languageNameUk => 'Ukrainisch';

  @override
  String get languageNameTr => 'Türkisch';

  @override
  String get languageNameZh => 'Chinesisch (vereinfacht)';

  @override
  String get languageNameZhHant => 'Chinesisch (traditionell)';

  @override
  String get languageNameVi => 'Vietnamesisch';

  @override
  String get languageNameId => 'Indonesisch';

  @override
  String get languageNameFa => 'Persisch';

  @override
  String get languageNameAr => 'Arabisch';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNamePl => 'Polnisch';

  @override
  String get languageNameJa => 'Japanisch';

  @override
  String get languageNameKo => 'Koreanisch';

  @override
  String get languageNameBn => 'Bengalisch';

  @override
  String get languageNameMy => 'Birmanisch';

  @override
  String get languageNameUr => 'Urdu';

  @override
  String get languageNameAm => 'Amharisch';

  @override
  String get languageLaterLine => 'Du kannst das jederzeit in den Einstellungen ändern.';

  @override
  String get plusAdd => 'Zum Chat hinzufügen';

  @override
  String get plusPhotos => 'Fotos & Videos';

  @override
  String get plusFile => 'Datei';

  @override
  String get plusIntroduce => 'Jemanden vorstellen';

  @override
  String get plusSendFile => 'Datei senden';

  @override
  String get pollAttach => 'Umfrage';

  @override
  String get pollNewTitle => 'Neue Umfrage';

  @override
  String get pollQuestionHint => 'Frag die Gruppe etwas';

  @override
  String get pollOptionsLabel => 'Optionen';

  @override
  String pollOptionHint(Object n) {
    return 'Option $n';
  }

  @override
  String get pollAddOption => 'Option hinzufügen';

  @override
  String get pollMaxLine => 'Höchstens zwölf Optionen.';

  @override
  String get pollMultiple => 'Mehrere Antworten';

  @override
  String get pollMultipleLine => 'Man kann mehr als eine wählen.';

  @override
  String get pollSend => 'Umfrage senden';

  @override
  String get pollKind => 'Umfrage';

  @override
  String get pollKindMulti => 'Umfrage · mehrere Antworten';

  @override
  String get pollKindClosed => 'Endergebnis';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stimmen',
      one: '$count Stimme',
      zero: 'Noch keine Stimmen',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Abstimmen';

  @override
  String get pollTakeBack => 'Meine Stimme zurückziehen';

  @override
  String get pollClose => 'Umfrage beenden';

  @override
  String get pollCloseTitle => 'Diese Umfrage beenden?';

  @override
  String get pollCloseLine => 'Alle sehen das Endergebnis, und danach kann niemand mehr abstimmen.';

  @override
  String get pollCloseYes => 'Beenden';

  @override
  String pollPreview(Object question) {
    return 'Umfrage: $question';
  }

  @override
  String get pollWhoVoted => 'Wer abgestimmt hat';

  @override
  String get pollNobody => 'Noch niemand';

  @override
  String get pollYou => 'Du';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Wähle eine';

  @override
  String get pollPickSeveral => 'Wähle eine oder mehrere';

  @override
  String get searchHint => 'Chats und Nachrichten durchsuchen';

  @override
  String get searchFilterAll => 'Alle';

  @override
  String get searchFilterPhotos => 'Fotos';

  @override
  String get searchFilterVideos => 'Videos';

  @override
  String get searchFilterFiles => 'Dateien';

  @override
  String get searchFilterLinks => 'Links';

  @override
  String get searchChats => 'Chats';

  @override
  String get searchMessages => 'Nachrichten';

  @override
  String get searchIntroTitle => 'Durchsuche deine Chats';

  @override
  String get searchIntroLine => 'Namen, Wörter, Fotos, Dateien und Links. Die Suche läuft auf diesem Handy und schickt nichts irgendwohin.';

  @override
  String get searchIntroLineDesk => 'Namen, Wörter, Fotos, Dateien und Links. Die Suche läuft auf diesem Computer und schickt nichts irgendwohin.';

  @override
  String get searchNothing => 'Nichts gefunden';

  @override
  String get searchNothingLine => 'Versuch ein anderes Wort oder einen anderen Filter.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Treffer',
      one: '$count Treffer',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere',
      one: '$count weiterer',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Ältere Nachrichten werden aufgenommen · $share';
  }

  @override
  String get searchClear => 'Leeren';

  @override
  String get handleShowInSearch => 'In der Suche zeigen';

  @override
  String handleShownAs(Object name) {
    return 'Angezeigt als $name';
  }

  @override
  String get handleNameInSearch => 'Name in der Suche';

  @override
  String get handleNameInSearchLine => 'Optional. Er steht neben deinem Benutzernamen, wenn jemand sucht. Jeder kann diesen Benutzernamen finden und dir schreiben.';

  @override
  String get handleNameHint => 'Dein Name, oder leer lassen';

  @override
  String get handleShowMe => 'Zeigen';

  @override
  String get handleSearchOff => 'Du bist nicht mehr in der Suche';

  @override
  String handleSearchOn(Object handle) {
    return 'Du bist in der Suche als @$handle';
  }

  @override
  String get handleRegistryFailed => 'Das Verzeichnis war nicht erreichbar.\nVersuch es in einer Minute noch mal.';

  @override
  String get handleStillReaching => 'Das Verzeichnis wird noch erreicht.\nÜber Tor kann das eine Weile dauern.';

  @override
  String get handleSearchNeedsTor => 'Die Suche nach Benutzernamen braucht Tor. Bis dahin klappt das Hinzufügen per QR oder Link.';

  @override
  String get handleNeedsTor => 'Benutzernamen laufen über Tor.\nSie klappen, sobald Tor verbunden ist.';

  @override
  String get handleRegistryBusy => 'Das Verzeichnis ist gerade ausgelastet.\nVersuch es in einer Minute noch mal.';

  @override
  String get handleRefusedFull => 'Das Verzeichnis sagt nein: Es ist gerade voll.';

  @override
  String get handleRefusedOlder => 'Das Verzeichnis sagt nein: Es hat schon eine neuere Änderung.\nPrüf die Uhrzeit und versuch es noch mal.';

  @override
  String get handleRefusedBadInvite => 'Das Verzeichnis sagt nein: Es konnte deine Einladung nicht lesen.';

  @override
  String get handleRefusedNotYourInvite => 'Das Verzeichnis sagt nein: Die Einladung stammt nicht von deinem Schlüssel.';

  @override
  String get handleRefusedUpdate => 'Das Verzeichnis sagt nein: Diese Kryfo-Version ist zu alt.\nAktualisiere Kryfo, um Benutzernamen zu nutzen.';

  @override
  String get handleRefused => 'Das Verzeichnis sagt nein.';

  @override
  String get handleGetABridge => 'Brücke holen';

  @override
  String get handleCheckClock => 'Prüf Datum und Uhrzeit des Handys und versuch es dann noch mal.';

  @override
  String get handleCheckClockDesk => 'Prüf Datum und Uhrzeit des Computers und versuch es dann noch mal.';

  @override
  String get searchPeople => 'Personen';

  @override
  String searchPeopleAsk(Object query) {
    return '„$query“ unter öffentlichen Benutzernamen suchen';
  }

  @override
  String get searchPeopleLine => 'Über Tor gefragt. Das Verzeichnis merkt sich nichts davon.';

  @override
  String get searchPeopleNone => 'Kein öffentlicher Benutzername passt';

  @override
  String get searchPeopleOffline => 'Tor ist noch nicht bereit';

  @override
  String get searchPeopleBusy => 'Gerade zu viele Suchen. Versuch es gleich noch mal.';

  @override
  String get searchPeopleUnreachable => 'Das Verzeichnis war nicht erreichbar';

  @override
  String get peopleVerified => 'Bestätigter Benutzername';

  @override
  String get peopleAdd => 'Hinzufügen';

  @override
  String peopleFingerprint(Object fp) {
    return 'Schlüssel-Fingerabdruck · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Prüf, ob er mit dem in ihrer App übereinstimmt.';

  @override
  String get peopleAdding => 'Wird hinzugefügt…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Niemand hat $handle gesichert';
  }

  @override
  String get handleThatHandleIsTaken => 'Dieser Benutzername ist schon vergeben';

  @override
  String get pinPickDifferent => 'Wähl eine andere PIN';

  @override
  String get lockFingerAfterPin => 'Gib einmal deine PIN ein, dann geht der Fingerabdruck wieder.';

  @override
  String get lockFingerLockedOut => 'Zu viele Versuche mit dem Fingerabdruck. Gib deine PIN ein oder entsperre dein Handy einmal mit seiner eigenen Displaysperre, dann geht der Fingerabdruck wieder.';

  @override
  String get lockFingerRefused => 'Dein Handy wollte das Entsperren per Fingerabdruck für Kryfo nicht behalten, deshalb ist es aus. Deine PIN funktioniert weiterhin.';

  @override
  String get lockFingerTryAgain => 'Dein Handy war gerade beschäftigt. Versuch es noch einmal mit deinem Fingerabdruck oder nimm deine PIN.';

  @override
  String get pinsFingerRefused => 'Dein Handy hat das Entsperren per Fingerabdruck für Kryfo nicht eingeschaltet. Deine PIN funktioniert weiterhin.';

  @override
  String get pinsAdvanced => 'Erweiterter Schutz';

  @override
  String get pinsAdvancedLine => 'Für den Fall, dass dich jemand zwingt, dein Handy zu entsperren.';

  @override
  String get pinsAdvancedLineDesk => 'Für den Fall, dass dich jemand zwingt, deinen Computer zu entsperren.';

  @override
  String get pinsWipeLine => 'Auf dem Sperrbildschirm eingegeben, löscht sie Kryfo von diesem Handy.';

  @override
  String get pinsWipeLineDesk => 'Auf dem Sperrbildschirm eingegeben, löscht sie Kryfo von diesem Computer.';

  @override
  String get pinsDecoyPin => 'Tarn-PIN';

  @override
  String get pinsDecoyLine => 'Öffnet ein leeres Kryfo, wie frisch installiert.';

  @override
  String get pinsChangeDecoyPin => 'Tarn-PIN ändern';

  @override
  String get pinsRemoveTheDecoyPin => 'Tarn-PIN entfernen?';

  @override
  String get pinsTheDecoyGoes => 'Das leere Kryfo, das sie öffnet, verschwindet mit ihr.';

  @override
  String get pinsTurnOffWithDecoy => 'Alle PINs werden entfernt, und mit ihnen die Tarn-PIN, ihr Kryfo und alle versteckten Chats. Wer dein Handy in der Hand hat, öffnet Kryfo als du.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Alle PINs werden entfernt, und mit ihnen die Tarn-PIN, ihr Kryfo und alle versteckten Chats. Wer an deinem Computer sitzt, öffnet Kryfo als du.';

  @override
  String get pinsHowThisWorks => 'So funktioniert es';

  @override
  String get flowEnterYourPin => 'Gib deine PIN ein';

  @override
  String get flowEnterYourPinLine => 'Die, mit der sich Kryfo öffnet.';

  @override
  String get flowWipeTitle => 'Eine Lösch-PIN';

  @override
  String get flowWipe1 => 'Statt deiner PIN auf dem Sperrbildschirm eingegeben, löscht sie Kryfo von diesem Handy und schließt es. Für alle, die zusehen, hat die App einfach aufgehört.';

  @override
  String get flowWipe1Desk => 'Statt deiner PIN auf dem Sperrbildschirm eingegeben, löscht sie Kryfo von diesem Computer und schließt es. Für alle, die zusehen, hat die App einfach aufgehört.';

  @override
  String get flowWipe2 => 'Sie nimmt jeden Chat und deine Identität mit, und die Tarnung, falls du eine hast.';

  @override
  String get flowWipeChoose => 'Wähle eine Lösch-PIN';

  @override
  String get flowWipeDone => 'Lösch-PIN festgelegt';

  @override
  String get flowWipeDoneLine => 'Auf dem Sperrbildschirm deutet nichts auf sie hin.';

  @override
  String get flowDecoyTitle => 'Eine Tarn-PIN';

  @override
  String get flowDecoy1 => 'Öffnet ein leeres Kryfo, wie frisch installiert.';

  @override
  String get flowDecoyFinger => 'Solange eine Tarn-PIN gesetzt ist, öffnet sich diese App nur mit deiner PIN. Ist in der Tarnung der Fingerabdruck an, öffnet ein Finger die Tarnung, nie diese App.';

  @override
  String get flowDecoyDigits => 'Nimm genauso viele Ziffern wie bei deiner PIN, denn wer zusieht, kann die Punkte zählen.';

  @override
  String get flowDecoyShade => 'Benachrichtigungen, die schon in der Leiste sind, wurden schon gesehen. Solange die Tarnung offen ist, kommen keine neuen.';

  @override
  String get flowDecoyShadeDesk => 'Benachrichtigungen, die schon auf dem Bildschirm sind, wurden schon gesehen. Solange die Tarnung offen ist, kommen keine neuen.';

  @override
  String get flowDecoyChoose => 'Wähle eine Tarn-PIN';

  @override
  String get flowDecoyDone => 'Tarn-PIN festgelegt';

  @override
  String get flowDecoyDoneLine => 'Gib sie auf dem Sperrbildschirm ein, um das leere Kryfo zu öffnen. Zum Verlassen wechsle weg und gib deine PIN ein.';

  @override
  String get flowLaw => 'In manchen Ländern ist es schon eine Straftat, ein Handy nicht zu entsperren oder Daten vor Behörden zu verbergen. Kenne das Recht dort, wo du hinreist.';

  @override
  String get flowLawDesk => 'In manchen Ländern ist es schon eine Straftat, ein Gerät nicht zu entsperren oder Daten vor Behörden zu verbergen. Kenne das Recht dort, wo du hinreist.';

  @override
  String get howWipe => 'Auf dem Sperrbildschirm eingegeben, löscht die Lösch-PIN jeden Chat, deine Identität und jede Tarnung und schließt dann Kryfo. Sie wirkt auch, während das Tastenfeld nach falschen Versuchen gesperrt ist.';

  @override
  String get howDecoy => 'Die Tarn-PIN öffnet ein zweites, leeres Kryfo mit eigenen drei Wörtern. Nachrichten an dein echtes Kryfo kommen darunter weiter an, lautlos. Zum Verlassen der Tarnung wechsle weg und gib deine PIN ein.';

  @override
  String get flowNotSet => 'Konnte nicht festgelegt werden. Versuch es noch einmal.';

  @override
  String get pinsHiddenChats => 'Versteckte Chats';

  @override
  String get pinsHiddenLine => 'Ausgewählte Chats bleiben außer Sicht, bis du deine PIN für versteckte Chats eingibst: nicht in der Liste, nicht in der Suche, keine Benachrichtigungen.';

  @override
  String get pinsSetUp => 'Einrichten';

  @override
  String get pinsChangeHiddenPin => 'PIN für versteckte Chats ändern';

  @override
  String get pinsHideMoreChats => 'Weitere Chats verstecken';

  @override
  String get pinsRemoveHiddenChats => 'Versteckte Chats entfernen';

  @override
  String get pinsRemoveHiddenTitle => 'Versteckte Chats entfernen?';

  @override
  String get pinsRemoveHiddenLine => 'Sie kommen zurück in deine Chatliste, und die PIN für versteckte Chats öffnet nichts mehr.';

  @override
  String get pinsTurnOffHiddenFirst => 'Versteckte Chats brauchen die App-Sperre. Entferne sie zuerst, dann kommen sie zurück in deine Chatliste.';

  @override
  String get flowVaultTitle => 'Versteckte Chats';

  @override
  String get flowVault1 => 'Wähle Chats und Gruppen zum Verstecken. Deine PIN öffnet Kryfo ohne sie. Eine PIN für versteckte Chats öffnet alles, auch die versteckten Chats.';

  @override
  String get flowVault2 => 'Solange sie außer Sicht sind, melden sie sich nie und zeigen keinen Zähler. Ihre Nachrichten kommen weiter an und warten versiegelt auf deine PIN für versteckte Chats.';

  @override
  String get flowVaultFinger => 'Dein Fingerabdruck öffnet Kryfo ohne versteckte Chats.';

  @override
  String get flowVaultDigits => 'Gib auch deiner PIN sechs Ziffern oder mehr, denn wer zusieht, kann die Punkte zählen.';

  @override
  String get flowVaultReplace => 'Schon eingerichtet? Öffne Kryfo mit deiner PIN für versteckte Chats und wähle Chat verstecken im Menü eines Chats. Das ersetzt alle versteckten Chats, die dieses Handy schon hat.';

  @override
  String get flowVaultReplaceDesk => 'Schon eingerichtet? Öffne Kryfo mit deiner PIN für versteckte Chats und wähle Chat verstecken im Menü eines Chats. Das ersetzt alle versteckten Chats, die dieser Computer schon hat.';

  @override
  String get flowVaultChoose => 'Wähle eine PIN für versteckte Chats';

  @override
  String get flowVaultChooseLine => 'Sechs Ziffern oder mehr.';

  @override
  String get flowEnterHiddenPinLine => 'Die, mit der sich deine versteckten Chats öffnen.';

  @override
  String get flowVaultForgetTitle => 'Merk dir diese PIN';

  @override
  String get flowVaultForget => 'Wenn du diese PIN vergisst, sind deine versteckten Chats für immer weg. Niemand kann sie zurückholen.';

  @override
  String get flowVaultForgetOk => 'Verstanden';

  @override
  String get flowVaultPickTitle => 'Chats zum Verstecken wählen';

  @override
  String get flowVaultPickLine => 'Sie verlassen jetzt deine Chatliste. Deine PIN für versteckte Chats zeigt sie wieder.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Chats verstecken',
      one: '$countString Chat verstecken',
      zero: 'Noch nichts verstecken',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Noch keine Chats zum Verstecken.';

  @override
  String get flowVaultBackupTitle => 'Jetzt ein Backup machen?';

  @override
  String get flowBackupFirst => 'Zuerst ein Backup machen?';

  @override
  String get flowVaultBackupLine => 'Ein Backup, das du jetzt machst, enthält auch deine versteckten Chats, unter einer eigenen Passphrase. Wenn du die PIN für versteckte Chats vergisst, ist es der einzige Weg zurück zu ihnen.';

  @override
  String get flowVaultBackupNow => 'Backup machen';

  @override
  String get flowVaultNotNow => 'Nicht jetzt';

  @override
  String get flowVaultDone => 'Versteckte Chats eingerichtet';

  @override
  String get flowVaultDoneLine => 'Gib deine PIN für versteckte Chats auf dem Sperrbildschirm ein, um sie zu sehen. Wechsle weg, und sie sind wieder außer Sicht. Um später einen weiteren Chat zu verstecken, öffne Kryfo mit dieser PIN und wähle Chat verstecken in seinem Menü.';

  @override
  String get flowVaultChanged => 'PIN für versteckte Chats geändert';

  @override
  String get flowVaultChangedLine => 'Deine versteckten Chats öffnen sich mit der neuen. Die alte öffnet jetzt nichts mehr.';

  @override
  String get howVault => 'Deine PIN für versteckte Chats öffnet Kryfo mit deinen versteckten Chats, deine PIN und dein Fingerabdruck ohne sie. Um weitere Chats zu verstecken, öffne Kryfo mit ihr und wähle Chat verstecken. Richtest du versteckte Chats neu ein, ersetzt das die, die dieses Handy hat. Vergisst du die PIN für versteckte Chats, sind sie für immer weg.';

  @override
  String get howVaultDesk => 'Deine PIN für versteckte Chats öffnet Kryfo mit deinen versteckten Chats, deine PIN ohne sie. Um weitere Chats zu verstecken, öffne Kryfo mit ihr und wähle Chat verstecken. Richtest du versteckte Chats neu ein, ersetzt das die, die dieser Computer hat. Vergisst du die PIN für versteckte Chats, sind sie für immer weg.';

  @override
  String get chatHide => 'Chat verstecken';

  @override
  String get groupHide => 'Gruppe verstecken';

  @override
  String get chatHidden => 'Versteckt';

  @override
  String get chatHiddenToast => 'Aus deiner Chatliste versteckt';

  @override
  String get chatShowInList => 'In der Chatliste zeigen';

  @override
  String get stickerOpen => 'Sticker';

  @override
  String get stickerRecent => 'Zuletzt';

  @override
  String stickerA11y(String emoji) {
    return 'Sticker $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Aus „Zuletzt“ entfernen';

  @override
  String get stickerCouldNotLoad => 'Sticker konnten nicht geladen werden';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get timedMessageLabel => 'Befristete Nachricht';

  @override
  String get stickerNewer => 'Aus einem neueren Kryfo';

  @override
  String get devLinkMismatch => 'Dieser Link sagt, er sei Marios, aber sein Schlüssel passt nicht. Er wurde nicht hinzugefügt.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · hat Kryfo gebaut';

  @override
  String get devWelcome => 'Hi, ich bin Marios, ich baue Kryfo. Schreib mir, was du willst: Fehler, Ideen, Fragen. Ich lese alles.';

  @override
  String get devPinned => 'Fest in Kryfo eingebaut';

  @override
  String get devAnonymous => 'Anonym';

  @override
  String get devAboutLine => 'Der Schlüssel von Marios ist fest in Kryfo eingebaut. Jede Nachricht von ihm wird damit geprüft, so kann niemand sonst in seinem Namen schreiben.';

  @override
  String get devKeyLabel => 'Sein Schlüssel';

  @override
  String get devDeleteLine => 'Jede Nachricht wird gelöscht, und der Chat kommt nicht wieder.';

  @override
  String get devDeleteLineAnon => 'Jede Nachricht und der Name, der nur für diesen Chat gemacht wurde, werden gelöscht, und der Chat kommt nicht wieder.';

  @override
  String get devDeleteLineBack => 'Jede Nachricht wird gelöscht, und der Chat kommt nicht wieder. Was du geschickt hast, wird auch vom Handy von Marios zurückgeholt.';

  @override
  String get devDeleteLineAnonBack => 'Jede Nachricht und der Name, der nur für diesen Chat gemacht wurde, werden gelöscht, und der Chat kommt nicht wieder. Was du geschickt hast, wird auch vom Handy von Marios zurückgeholt.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten konnten nicht vom Handy von Marios zurückgeholt werden',
      one: '$count Nachricht konnte nicht vom Handy von Marios zurückgeholt werden',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Der Chat konnte nicht gelöscht werden. Versuch es noch mal.';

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
  String get settingsWriteToMarios => 'Marios schreiben';

  @override
  String get settingsWriteToMariosHint => 'Fehler, Ideen, Fragen';

  @override
  String get seenDevChat => 'Der Chat mit Marios';

  @override
  String get seenDevChatCell => 'Wenn du schreibst';

  @override
  String get seenDevChatLine => 'Nichts, bis du schreibst. Dann das, was du sendest, und deine drei Wörter, außer du schreibst anonym.';

  @override
  String get devWriteAnonymously => 'Anonym schreiben';

  @override
  String get devUseMyWords => 'Meine drei Wörter nutzen';

  @override
  String get devWhoSeesWhat => 'So funktioniert es';

  @override
  String get devWhoWords => 'Mit deinen drei Wörtern ist es ein Chat wie jeder andere: Marios kann dir antworten, und dein Gesicht und dein Unterstützer-Abzeichen bleiben bei dir.';

  @override
  String get devWhoAnon => 'Wenn du anonym schreibst, macht Kryfo einen neuen Namen und neue Schlüssel nur für diesen Chat. Sie bleiben auf diesem Handy und werden nirgends sonst benutzt.';

  @override
  String get devWhoAnonDesk => 'Wenn du anonym schreibst, macht Kryfo einen neuen Namen und neue Schlüssel nur für diesen Chat. Sie bleiben auf diesem Computer und werden nirgends sonst benutzt.';

  @override
  String get devWhoNothingYet => 'Nichts verlässt dein Handy, bevor du deine erste Nachricht sendest.';

  @override
  String get devWhoNothingYetDesk => 'Nichts verlässt deinen Computer, bevor du deine erste Nachricht sendest.';

  @override
  String get devWhoChoiceStays => 'Deine Wahl bleibt für diesen Chat bestehen.';

  @override
  String get devUpdateToWrite => 'Aktualisiere Kryfo, um Marios zu schreiben.';

  @override
  String get devKeyCheckFailed => 'Der Schlüssel von Marios konnte nicht geprüft werden. Nichts wurde gesendet.';

  @override
  String get devLockLine => 'Marios wird sie lesen. Du kannst mehr schreiben, sobald er antwortet.';

  @override
  String get devNewKey => 'Marios hat einen neuen Schlüssel';

  @override
  String get devStartNewChat => 'Neuen Chat beginnen';

  @override
  String get devKeyRetired => 'Dieser Schlüssel wurde stillgelegt. Hier kann nichts mehr gesendet oder empfangen werden.';

  @override
  String get devNamelessLine => 'Der Name, der für diesen Chat gemacht wurde, bleibt auf dem Handy, auf dem er entstand. Hier kann der Chat nur gelesen werden.';

  @override
  String get devNamelessLineDesk => 'Der Name, der für diesen Chat gemacht wurde, bleibt auf dem Gerät, auf dem er entstand. Hier kann der Chat nur gelesen werden.';

  @override
  String get devStartNewLine => 'Jede Nachricht hier wird gelöscht, und ein neuer Chat öffnet sich.';

  @override
  String get devVoiceDisguised => 'Deine Stimme wird in diesem Chat verfremdet';

  @override
  String get devChatOptions => 'Chat-Optionen';

  @override
  String get requestsSomeoneNew => 'Jemand Neues';

  @override
  String get nameTakenTitle => 'Jemand anderes nutzt diese Wörter';

  @override
  String get nameTakenLine => 'Jemand hier hat diese Wörter über eine Anfrage, eine Vorstellung oder eine Gruppe bekommen, mit einem anderen Schlüssel, und niemand hat sie geprüft. Wörter kann man kopieren. Wenn dieser Link von der Person kommt, die du kennst, nutz ihn und vergleich dann die Sicherheitsnummer mit ihr.';

  @override
  String get nameTakenChatLine => 'Dein Chat unter diesen Wörtern kam über eine Anfrage, eine Vorstellung oder eine Gruppe, mit einem anderen Schlüssel, und niemand hat ihn geprüft. Wörter kann man kopieren. Wenn dieser Link von der Person kommt, die du kennst, nutz ihn: Der alte Chat wird gelöscht, und im neuen vergleichst du die Sicherheitsnummer. Nicht sicher, woher der Link kommt? Behalte den bisherigen.';

  @override
  String get nameTakenDeletedLine => 'Du hast einen Chat unter diesen Wörtern gelöscht, der mit einem anderen Schlüssel lief. Wenn dieser Link von der Person kommt, die du kennst, nutz ihn und vergleich dann die Sicherheitsnummer mit ihr.';

  @override
  String get nameTakenTombLine => 'Du hast jemanden unter diesen Wörtern von diesem Handy entfernt, weil er nicht der war, der er zu sein vorgab. Wenn dieser Link von der Person kommt, die du kennst, nutz ihn und vergleich dann die Sicherheitsnummer mit ihr.';

  @override
  String get nameTakenTombLineDesk => 'Du hast jemanden unter diesen Wörtern von diesem Computer entfernt, weil er nicht der war, der er zu sein vorgab. Wenn dieser Link von der Person kommt, die du kennst, nutz ihn und vergleich dann die Sicherheitsnummer mit ihr.';

  @override
  String get nameTakenUse => 'Diesen Link nutzen';

  @override
  String get nameTakenKeep => 'Den bisherigen behalten';

  @override
  String get appYourOwnInvite => 'Das ist deine eigene Einladung. Teile sie mit jemand anderem, um euch zu verbinden.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id muss Kryfo aktualisieren, bevor ihr euch gegenseitig hinzufügen könnt.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Hier gibt es schon jemanden als $id, mit einem anderen Schlüssel. Vergleich die Sicherheitsnummer mit der Person, um zu wissen, wer wer ist. Nichts wurde hinzugefügt.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Du hast $id mit einem anderen Schlüssel verifiziert. Nichts wurde hinzugefügt.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'Du hast $id blockiert. Gib die Person unter „Blockiert“ in den Einstellungen frei, um sie wieder hinzuzufügen.';
  }

  @override
  String get notThemNumbersDiffer => 'Die Nummern sind verschieden';

  @override
  String get notThemLine => 'Wenn die Nummern wirklich verschieden sind, nutzt vielleicht jemand anderes den Namen oder sitzt zwischen euch.';

  @override
  String get notThemButton => 'Das ist jemand anderes';

  @override
  String get notThemSheetTitle => 'Diesen Kontakt entfernen und seinen Schlüssel blockieren?';

  @override
  String get notThemSheetLine => 'Der Chat, seine Nachrichten und Dateien verschwinden von diesem Handy. Nur ein Link oder Code, den du hinzufügst, bekommt die drei Wörter wieder. Vergleich die Sicherheitsnummer mit der Person, die du hinzufügst.';

  @override
  String get notThemSheetLineDesk => 'Der Chat, seine Nachrichten und Dateien verschwinden von diesem Computer. Nur ein Link oder Code, den du hinzufügst, bekommt die drei Wörter wieder. Vergleich die Sicherheitsnummer mit der Person, die du hinzufügst.';

  @override
  String get notThemRemove => 'Entfernen und blockieren';

  @override
  String get notThemDone => 'Entfernt, der Schlüssel ist blockiert';

  @override
  String get groupAdminGoneLine => 'Der Admin wurde von diesem Handy entfernt. Änderungen an der Gruppe kommen nicht mehr bei dir an.';

  @override
  String get groupAdminGoneLineDesk => 'Der Admin wurde von diesem Computer entfernt. Änderungen an der Gruppe kommen nicht mehr bei dir an.';

  @override
  String get blockedKey => 'Blockierter Schlüssel';

  @override
  String get appKeyBlocked => 'Du hast diesen Schlüssel blockiert. Gib ihn unter „Blockiert“ in den Einstellungen frei, um ihn hinzuzufügen.';

  @override
  String get devLinkGone => 'Du hast den Chat mit Marios gelöscht. Für einen neuen tippe in den Einstellungen auf „Marios schreiben“.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Zu viele Versuche · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'GIF abspielen';

  @override
  String get gifSentInside => 'In deiner Nachricht gesendet';

  @override
  String get gifOptInTitle => 'GIFs suchen, privat';

  @override
  String get gifOptInLead => 'Die GIF-Suche braucht das Internet, darum bleibt sie aus, bis du sie willst.';

  @override
  String get gifOptInOverTor => 'Über Tor gesucht';

  @override
  String get gifOptInThroughKryfo => 'Über Kryfo gesucht';

  @override
  String get gifOptInAsksForYou => 'Der Server von Kryfo fragt den GIF-Dienst für dich. Der Dienst sieht dich nie, und der Server speichert nicht, was du gesucht hast.';

  @override
  String get gifOptInAsksForYouFast => 'Der Server von Kryfo fragt den GIF-Dienst für dich, so sieht dich der Dienst nie. Auf Schnell sieht unser Server beim Suchen deine IP-Adresse und speichert weder sie noch, was du gesucht hast.';

  @override
  String get gifOptInLikeAPhoto => 'Das GIF reist verschlüsselt, wie ein Foto. Das andere Handy lädt nichts nach.';

  @override
  String get gifOptInOffWhenever => 'Jederzeit ausschaltbar';

  @override
  String get gifOptInWhereToTurnOff => 'Einstellungen, Privatsphäre, GIF-Suche. GIFs auf deinem Handy gehen immer auch ohne.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Einstellungen, Privatsphäre, GIF-Suche. GIFs auf deinem Computer gehen immer auch ohne.';

  @override
  String get gifTurnOn => 'GIF-Suche einschalten';

  @override
  String get gifNotNow => 'Nicht jetzt';

  @override
  String gifAskOverTor(String brand) {
    return 'Die GIF-Suche läuft über Tor zum Server von Kryfo. $brand sieht dich nie. Einschalten?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'Die GIF-Suche geht direkt an den Server von Kryfo, der auf Schnell deine IP-Adresse sieht. $brand sieht dich nie. Einschalten?';
  }

  @override
  String get gifAskTurnOn => 'Einschalten';

  @override
  String get gifSearchOff => 'GIF-Suche ist aus';

  @override
  String get gifSavedOnPhone => 'GIFs auf deinem Handy findest du unter *Auf diesem Handy*.';

  @override
  String get gifSavedOnPhoneDesk => 'GIFs auf deinem Computer findest du unter *Auf diesem Computer*.';

  @override
  String get gifTab => 'GIFs';

  @override
  String get gifPhoneTab => 'Auf diesem Handy';

  @override
  String get gifPhoneTabDesk => 'Auf diesem Computer';

  @override
  String get gifSearchHint => 'GIFs suchen';

  @override
  String get gifClear => 'Suche löschen';

  @override
  String get gifServiceNeverSeesYou => 'Der GIF-Dienst sieht dich nie';

  @override
  String get gifTrending => 'Angesagt';

  @override
  String get gifOffline => 'Tor verbindet sich noch. Die GIFs kommen, sobald es läuft.';

  @override
  String get gifBusy => 'Gerade suchen sehr viele. Versuch es gleich noch mal.';

  @override
  String get gifUnreachable => 'Der GIF-Dienst von Kryfo war nicht erreichbar.';

  @override
  String get gifNothingFound => 'Keine GIFs gefunden. Versuch andere Wörter.';

  @override
  String get gifCouldNotLoadMore => 'Mehr ließ sich nicht laden';

  @override
  String get gifLoading => 'GIFs werden geladen';

  @override
  String get gifCouldNotGet => 'Dieses GIF kam nicht an. Versuch es noch mal.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Über Kryfo gesucht, $brand sieht dich nie.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIFs, die auf diesem Handy gespeichert sind. Nichts geht online.';

  @override
  String get gifPhoneLineDesk => 'GIFs, die auf diesem Computer gespeichert sind. Nichts geht online.';

  @override
  String get gifPhoneChoose => 'GIF auswählen';

  @override
  String get settingsGifSearch => 'GIF-Suche';

  @override
  String get settingsGifSearchHint => 'Aus, bis du sie einschaltest. Der Server von Kryfo sucht für dich, so sieht dich der GIF-Dienst nie.';

  @override
  String get shareChooseChat => 'Chat auswählen';

  @override
  String get shareNoChats => 'Noch keine Chats';

  @override
  String get shareNoOne => 'Niemand zum Teilen';

  @override
  String get shareCheckPhoto => 'Dieses Foto prüfen';

  @override
  String get shareCheckVideo => 'Dieses Video prüfen';

  @override
  String get shareSendCleanLine => 'Versteckte Angaben werden vorher entfernt';

  @override
  String get shareCheckLine => 'Sieh, was darin steckt, direkt auf diesem Telefon';

  @override
  String shareFileOverLimit(String max) {
    return 'Dateien können bis zu $max groß sein. Diese ist größer.';
  }

  @override
  String get shareSendFile => 'Diese Datei senden?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese $count Dateien senden?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Dieses Foto hat $size. Kryfo bereitet Fotos bis $max vor.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Dieses Foto hat verkleinert noch $size. Dateien in diesem Chat können bis zu $max groß sein.';
  }

  @override
  String get valveStillConnecting => 'Verbindung wird noch aufgebaut… Deine Nachrichten gehen raus, sobald die Verbindung wieder da ist.';

  @override
  String get valveCouldNotReconnect => 'Kryfo konnte sich nicht neu verbinden. Ein Neustart behebt das, deine Nachrichten bleiben erhalten.';

  @override
  String get valveRestartKryfo => 'Kryfo neu starten';

  @override
  String get updateAvailable => 'Update verfügbar';

  @override
  String updateReady(String version) {
    return 'Kryfo $version steht zum Download bereit';
  }

  @override
  String get settingsCheckForUpdates => 'Nach Updates suchen';

  @override
  String get settingsCheckForUpdatesHint => 'Einmal am Tag über Tor. Fragt kryfo.app nach der neuesten Version und sendet nichts über dich.';

  @override
  String get settingsCheckNow => 'Jetzt prüfen';

  @override
  String get settingsCheckNowBusy => 'Prüfe…';

  @override
  String get updateOpenPage => 'Download-Seite öffnen';

  @override
  String get updateNewest => 'Du hast das neueste Kryfo';

  @override
  String get updateCouldNotCheck => 'Prüfen nicht möglich. Versuche es später erneut.';

  @override
  String get voiceDisguiseHere => 'Meine Stimme hier verfremden';

  @override
  String get chatBlockScreenshots => 'Screenshots blockieren';

  @override
  String get chatShotsWhenTheyUpdate => 'Verfügbar, sobald die andere Person das neueste Kryfo auf einem Handy nutzt';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Verfügbar in Kryfo für Android';

  @override
  String get chatShotsBothPhones => 'Kryfo blockiert Screenshots und Bildschirmaufnahmen dieses Chats auf beiden Handys und das Kopieren, Weiterleiten oder Speichern der Nachrichten des anderen.';

  @override
  String get chatShotsBlocksBoth => 'Blockiert Screenshots und Bildschirmaufnahmen auf beiden Handys und das Kopieren, Weiterleiten oder Speichern der Nachrichten des anderen.';

  @override
  String get chatShotsBlockedHere => 'Kryfo blockiert Screenshots in diesem Chat';

  @override
  String get chatShotsMenuNote => 'Kopieren, Weiterleiten und Speichern dieser Nachrichten ist in diesem Chat aus';

  @override
  String get chatShotsKeptOpen => 'Diese Dateien in anderen Apps zu öffnen ist in diesem Chat aus';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Treffer · öffne den Chat, um sie zu sehen',
      one: '$countString Treffer · öffne den Chat, um ihn zu sehen',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Aus einem Chat, der Screenshots blockiert · öffne den Chat, um sie zu sehen';

  @override
  String get roomShotsMenuNote => 'Kopieren, Weiterleiten und Speichern der Nachrichten anderer ist in diesem Raum aus';

  @override
  String get roomShotsKeptOpen => 'Dateien anderer in anderen Apps zu öffnen ist in diesem Raum aus';

  @override
  String get chatShotsYouTurnedOn => 'Du hast das Blockieren von Screenshots eingeschaltet. Kopieren, Weiterleiten und Speichern der Nachrichten des anderen ist ebenfalls aus.';

  @override
  String get chatShotsYouTurnedOff => 'Du hast das Blockieren von Screenshots ausgeschaltet';

  @override
  String get chatNowPostQuantum => 'Nachrichten in diesem Chat nutzen jetzt Post-Quanten-Verschlüsselung';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name hat das Blockieren von Screenshots eingeschaltet. Kopieren, Weiterleiten und Speichern der Nachrichten des anderen ist ebenfalls aus.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name hat das Blockieren von Screenshots ausgeschaltet';
  }

  @override
  String get roomShotsBlocked => 'Kryfo blockiert Screenshots und Bildschirmaufnahmen dieses Raums auf jedem Handy darin und das Kopieren, Weiterleiten oder Speichern der Nachrichten der anderen.';

  @override
  String get roomShotsBlockedDesk => 'Kopieren, Weiterleiten und Speichern der Nachrichten der anderen ist in diesem Raum aus. Kryfo für Android blockiert dort auch Screenshots und Bildschirmaufnahmen.';

  @override
  String get roomShotsAlwaysOn => 'In einem Raum immer an, auf jedem Handy darin';

  @override
  String get roomShotsAlwaysOnDesk => 'In einem Raum immer an, in Kryfo für Android';

  @override
  String get homeShotsPerChat => 'Screenshots blockierst du jetzt pro Chat.';

  @override
  String get homeShotsTurnOnForAll => 'Für alle deine Chats einschalten?';

  @override
  String get homeShotsTurnOn => 'Für alle einschalten';

  @override
  String get homeShotsLeaveOff => 'Ausgeschaltet lassen';

  @override
  String get homeShotsTheySeeIt => 'Kryfo blockiert sie auch auf dem anderen Handy, und Kopieren, Weiterleiten und Speichern der Nachrichten des anderen ist aus. Die andere Person sieht, dass du es eingeschaltet hast.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo blockiert jetzt Screenshots in $countString Chats',
      one: 'Kryfo blockiert jetzt Screenshots in $countString Chat',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Deine Stimme wird in diesem Chat verfremdet';

  @override
  String get voiceSlideUpToLock => 'Zum Sperren nach oben wischen';

  @override
  String get voiceStopRecording => 'Aufnahme beenden';

  @override
  String get voiceDeleteNote => 'Sprachnachricht löschen';

  @override
  String get voiceDisguised => 'Verfremdet';

  @override
  String get voiceYourVoice => 'Deine Stimme';

  @override
  String get voiceDisguiseThisNote => 'Diese Nachricht verfremden';

  @override
  String get voiceNotDisguised => 'Diese Nachricht ließ sich nicht verfremden und wurde nicht gesendet';

  @override
  String get voiceNoRoom => 'Auf diesem Telefon ist nicht genug Speicher frei. Gib etwas Speicher frei und versuch es noch einmal.';

  @override
  String get voiceNoRoomDesk => 'Auf diesem Computer ist nicht genug Speicher frei. Gib etwas Speicher frei und versuch es noch einmal.';

  @override
  String get voiceNoRoomNotSent => 'Zum Verfremden war nicht genug Speicher frei, daher wurde die Nachricht nicht gesendet';

  @override
  String get voiceDisguising => 'Wird verfremdet';

  @override
  String get voiceLockedNotSent => 'Kryfo wurde gesperrt, bevor deine Sprachnachricht gesendet werden konnte';

  @override
  String get voiceNotSent => 'Deine Sprachnachricht wurde nicht gesendet';

  @override
  String get settingsDisguiseByDefault => 'Meine Stimme standardmäßig verfremden';

  @override
  String get settingsDisguiseByDefaultHint => 'Jeder Chat kann das in seinem Menü ändern';

  @override
  String get fileInstallerLine => 'Das ist eine Installationsdatei für eine App. Installiere Apps nur von Menschen, denen du vertraust.';

  @override
  String get fileAppInstaller => 'Installationsdatei für eine App';

  @override
  String get fileSaveToDevice => 'Auf dem Gerät speichern';

  @override
  String get fileOpenHint => 'Öffnet in einer anderen App';

  @override
  String get fileSaved => 'Gespeichert';

  @override
  String fileSavedIn(String place) {
    return 'Gespeichert in $place';
  }

  @override
  String get fileSavedUnchecked => 'Gespeichert, aber Kryfo konnte die Kopie nicht prüfen';

  @override
  String get fileNotSaved => 'Konnte die Datei nicht speichern';

  @override
  String get fileNotSavedNoSpace => 'Nicht gespeichert: Dort ist nicht genug Platz';

  @override
  String fileTooBig(String size, String max) {
    return 'Diese Datei hat $size. Dateien dürfen bis zu $max groß sein.';
  }

  @override
  String get fileGoesAsItIs => 'Diese Datei geht genau so raus, wie sie ist. Kryfo bereinigt Fotos, Videos, PDF-, Office- und OpenDocument-Dateien sowie Audio.';

  @override
  String get fileSomeGoAsTheyAre => 'Fotos, Videos, Dokumente und Audio werden bereinigt. Andere Dateien gehen unverändert raus.';

  @override
  String get voiceStoppedAtLimit => 'Sprachnachrichten enden nach 30 Minuten. Hör sie dir an und sende sie dann.';

  @override
  String get gettingMessagesHelperBody => 'Sein Server sieht deine IP-Adresse und wann Nachrichten kommen.\nNie, was darin steht. Sofort und sparsam.';

  @override
  String get gettingMessagesHelperUseOnion => 'Zu Privat wechseln';

  @override
  String get gettingMessagesHelperSetUp => 'Einrichten';

  @override
  String get gettingMessagesHelperNote => 'Dazwischen kommen falsche Weckrufe. So kann der Server der Hilfs-App schwerer erkennen, wann echte Nachrichten ankommen. Ein eigener Server für die Hilfs-App verrät unserem Relais seine Adresse. Versteckte Chats, Räume nach den ersten paar und hin und wieder ein gewöhnlicher Kontakt, etwa einen von fünf Monaten, warten auf den Check-in, den Kryfo weiterhin alle 15 Minuten macht.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Braucht Privat';

  @override
  String get gettingMessagesHelperChecking => 'Prüfe…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Unser Relais bietet das noch nicht an';

  @override
  String get helperSheetNeedTitle => 'Du brauchst eine Hilfs-App';

  @override
  String get helperSheetNeedLine => 'Eine Hilfs-App hält eine sparsame Verbindung für alle deine Apps und weckt Kryfo, wenn etwas ankommt. Jede UnifiedPush-App funktioniert, ntfy ist ein guter Anfang.';

  @override
  String get helperSheetGetNtfy => 'ntfy holen';

  @override
  String get helperSheetOtherApps => 'Andere Hilfs-Apps';

  @override
  String get helperSheetPickTitle => 'Wähle eine Hilfs-App';

  @override
  String get helperSheetPickLine => 'Kryfo bittet sie nur, die App zu wecken. Deine Nachrichten laufen nie über sie.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name ist eingerichtet';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name hat nicht geantwortet. Versuch es noch einmal.';
  }

  @override
  String get homeHelperGoneTitle => 'Deine Hilfs-App ist weg';

  @override
  String get homeHelperGoneLine => 'Kryfo schaut alle 15 Minuten nach, bis du einen anderen Weg wählst.';

  @override
  String get homeHelperGoneChoose => 'Anderen Weg wählen';

  @override
  String get homeHelperRelayTitle => 'Das Relais weckt Kryfo nicht mehr';

  @override
  String get gettingMessagesHelperRefused => 'Unser Relais nimmt gerade einige Anmeldungen dieses Handys nicht an. Diese Chats kommen mit dem Check-in alle 15 Minuten, und Kryfo versucht es weiter. Eine andere Hilfs-App oder ein anderer Server kann auch helfen.';

  @override
  String albumLabel(Object count) {
    return 'Album, $count Elemente';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at von $total';
  }

  @override
  String albumMore(Object count) {
    return '$count weitere';
  }

  @override
  String get albumOnItsWay => 'Unterwegs';

  @override
  String get albumQuoted => 'Album';

  @override
  String get albumUnsendTitle => 'Dieses Album zurückholen?';

  @override
  String get mediaSendAddMore => 'Mehr hinzufügen';

  @override
  String get mediaSendRemove => 'Entfernen';

  @override
  String get mediaSendProtect => 'Vor Screenshots schützen';

  @override
  String get mediaSendProtectedOn => 'Geschützt · Screenshots sind gesperrt';

  @override
  String mediaSendUpTo(Object count) {
    return 'Bis zu $count auf einmal';
  }

  @override
  String get mediaSendVideo => 'Video senden';

  @override
  String get requestSenderMediaLater => 'Fotos und Dateien gehen, sobald die Person dich annimmt. So seid ihr beide sicher.';

  @override
  String get requestReceiverMediaLater => 'Fotos und Dateien gehen, sobald du die Person annimmst. So bleibst du sicher.';

  @override
  String get groupEndedYou => 'Du hast diese Gruppe beendet';

  @override
  String groupEndedBy(Object name) {
    return '$name hat diese Gruppe beendet';
  }

  @override
  String get groupEndedBar => 'Diese Gruppe wurde beendet';

  @override
  String get groupInfoEndGroup => 'Gruppe beenden';

  @override
  String get groupInfoEndThisGroup => 'Diese Gruppe für alle beenden?';

  @override
  String get groupInfoEndGroupLine => 'Sie wird für alle gelöscht: Ihre Nachrichten und Medien werden vom Handy jedes Mitglieds mit dem Update entfernt.';

  @override
  String get groupInfoEndGroupLineDesk => 'Sie wird für alle gelöscht: Ihre Nachrichten und Medien werden vom Gerät jedes Mitglieds mit dem Update entfernt.';

  @override
  String get groupInfoDeleteGroup => 'Gruppe löschen';

  @override
  String get groupInfoDeleteThisGroup => 'Diese Gruppe löschen?';

  @override
  String get groupInfoDeleteGroupLine => 'Die beendete Gruppe verschwindet aus deiner Chatliste.';

  @override
  String get groupEndedOldNotice => 'Ich habe diese Gruppe beendet, niemand kann mehr darin schreiben. Aktualisiere Kryfo, um sie als beendet zu sehen.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo entfernt sie vom Handy jedes Mitglieds, das das Update hat.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo entfernt sie vom Gerät jedes Mitglieds, das das Update hat.';

  @override
  String get translateAction => 'Übersetzen';

  @override
  String get translateShowOriginal => 'Original anzeigen';

  @override
  String translateBarTo(Object language) {
    return 'Auf $language übersetzen';
  }

  @override
  String get translateBarMore => 'Übersetzungsoptionen';

  @override
  String translateBarNever(Object language) {
    return 'Für $language nie anbieten';
  }

  @override
  String get translateBarHide => 'In diesem Chat ausblenden';

  @override
  String get translateWorking => 'Wird übersetzt…';

  @override
  String get translateFailed => 'Konnte nicht übersetzt werden';

  @override
  String translateNotAvailable(String language) {
    return 'Übersetzung für $language noch nicht verfügbar';
  }

  @override
  String translateFrom(Object language) {
    return 'Übersetzt aus $language';
  }

  @override
  String get translateViaEnglish => 'Übersetzt über Englisch';

  @override
  String get translateLangZh => 'Chinesisch';

  @override
  String translatePackTitle(Object language) {
    return '$language auf diesem Handy übersetzen';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return '$language auf diesem Computer übersetzen';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Nachrichten werden auf diesem Handy übersetzt und verlassen es nie. Dafür braucht es das Sprachpaket $language, etwa $size, einmal über Tor geladen.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Nachrichten werden auf diesem Computer übersetzt und verlassen ihn nie. Dafür braucht es das Sprachpaket $language, etwa $size, einmal über Tor geladen.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Nachrichten werden auf diesem Handy übersetzt und verlassen es nie. Dafür braucht es das Sprachpaket $language, etwa $size, einmal von unserem Server geladen.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Nachrichten werden auf diesem Computer übersetzt und verlassen ihn nie. Dafür braucht es das Sprachpaket $language, etwa $size, einmal von unserem Server geladen.';
  }

  @override
  String get translatePackNoLib => 'Übersetzen funktioniert auf diesem Handy nicht.';

  @override
  String get translatePackNoLibDesk => 'Übersetzen funktioniert auf diesem Computer nicht.';

  @override
  String translateDownload(Object size) {
    return 'Laden · etwa $size';
  }

  @override
  String get translateDownloadAnyway => 'Trotzdem jetzt laden';

  @override
  String get translateResume => 'Download fortsetzen';

  @override
  String translateProgress(Object done, Object total) {
    return '$done von $total';
  }

  @override
  String get translateFinishing => 'Dateien werden geprüft…';

  @override
  String translateInstalled(Object size) {
    return 'Auf diesem Handy · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'Auf diesem Computer · $size';
  }

  @override
  String get translateNeedsWifi => '„Nur über WLAN“ ist an, und dieses Handy ist nicht im WLAN.';

  @override
  String get translateNeedsWifiDesk => '„Nur über WLAN“ ist an, und dieser Computer ist nicht im WLAN.';

  @override
  String get translateFailNoTor => 'Tor ist noch nicht verbunden. Versuch es noch mal, sobald es verbunden ist.';

  @override
  String get translateFailNetwork => 'Der Download wurde unterbrochen. Versuch es noch mal, er macht dort weiter, wo er aufgehört hat.';

  @override
  String get translateFailBadFile => 'Eine Datei passte nicht zu dem, was Kryfo erwartet, und wurde verworfen. Versuch es noch mal.';

  @override
  String get translateFailNoEngine => 'Auf diesem Handy lassen sich keine Sprachpakete laden.';

  @override
  String get translateFailNoEngineDesk => 'Auf diesem Computer lassen sich keine Sprachpakete laden.';

  @override
  String translatePaused(Object size) {
    return 'Pausiert · bisher $size';
  }

  @override
  String get translateSettingsTitle => 'Übersetzung';

  @override
  String get translateSettingsRow => 'Nachrichten übersetzen';

  @override
  String get translateSettingsHint => 'Auf diesem Handy, nie auf einem Server';

  @override
  String get translateSettingsHintDesk => 'Auf diesem Computer, nie auf einem Server';

  @override
  String get translatePacksSection => 'Sprachpakete';

  @override
  String translateNotDownloaded(Object size) {
    return 'Nicht geladen · etwa $size';
  }

  @override
  String get translateDownloading => 'Wird über Tor geladen';

  @override
  String get translateDownloadingFast => 'Wird geladen...';

  @override
  String get translateLanguagesSection => 'Sprachen';

  @override
  String get translateMyLanguages => 'Sprachen, die ich lese';

  @override
  String get translateMyLanguagesHint => 'Nachrichten in diesen Sprachen werden nicht zum Übersetzen angeboten.';

  @override
  String get translateInto => 'Übersetzen in';

  @override
  String get translateAppLanguage => 'Sprache der App';

  @override
  String get translateBehaviourSection => 'Downloads und Chats';

  @override
  String get translateAutoDefault => 'Chats automatisch übersetzen';

  @override
  String get translateAutoDefaultHint => 'Für Chats, die du nicht selbst eingestellt hast. Jeder Chat kann es ein- oder ausschalten.';

  @override
  String get translateWifiOnly => 'Pakete nur über WLAN laden';

  @override
  String get translatePrivacyTitle => 'Was privat bleibt';

  @override
  String get translatePrivacyNote => 'Übersetzt wird auf diesem Handy. Keine Nachricht wird zum Übersetzen irgendwohin geschickt. Wer ein Paket lädt, verrät dem Server, welches Paket es ist. Es kommt über Tor, also erfährt der Server nicht, wer gefragt hat.';

  @override
  String get translatePrivacyNoteDesk => 'Übersetzt wird auf diesem Computer. Keine Nachricht wird zum Übersetzen irgendwohin geschickt. Wer ein Paket lädt, verrät dem Server, welches Paket es ist. Es kommt über Tor, also erfährt der Server nicht, wer gefragt hat.';

  @override
  String get translatePrivacyNoteFast => 'Übersetzt wird auf diesem Handy. Keine Nachricht wird zum Übersetzen irgendwohin geschickt. Wer ein Paket lädt, verrät dem Server, welches Paket es ist. Auf Schnell kommt es direkt von unserem Server. Wir sehen, welches Paket, und speichern nichts davon.';

  @override
  String get translatePrivacyNoteFastDesk => 'Übersetzt wird auf diesem Computer. Keine Nachricht wird zum Übersetzen irgendwohin geschickt. Wer ein Paket lädt, verrät dem Server, welches Paket es ist. Auf Schnell kommt es direkt von unserem Server. Wir sehen, welches Paket, und speichern nichts davon.';

  @override
  String get translateAutoInChat => 'Automatisch übersetzen';

  @override
  String get translateAutoInChatHint => 'Nachrichten in anderen Sprachen erscheinen übersetzt. Das Original ist einen Tipp entfernt.';

  @override
  String get translateAlwaysChat => 'Diesen Chat immer übersetzen';

  @override
  String translateNeverDone(Object language) {
    return 'Nachrichten auf $language bleiben, wie sie sind';
  }

  @override
  String get translateUndo => 'Rückgängig';

  @override
  String get translateNeverSection => 'Nie angeboten';

  @override
  String get translateOfferAllAgain => 'Alle wieder anbieten';

  @override
  String get translateOfferAgain => 'Wieder anbieten';

  @override
  String get translateOnHint => 'Unter Nachrichten in anderen Sprachen angeboten';

  @override
  String get translatePrivacyKept => 'Übersetzungen bleiben verschlüsselt bei ihrem Chat auf diesem Handy und werden mit ihm gelöscht.';

  @override
  String get translatePrivacyKeptDesk => 'Übersetzungen bleiben verschlüsselt bei ihrem Chat auf diesem Computer und werden mit ihm gelöscht.';

  @override
  String get translateOffDeletes => 'Ausschalten löscht gespeicherte Übersetzungen.';

  @override
  String get bridgesNoneUntilOnion => 'Nichts, bis Onion an ist';

  @override
  String get bridgesRelayThisNetworkSees => 'Schnell kommt durch, wo Tor gesperrt ist, aber dieses Netz kann sehen, dass du dich mit Kryfo verbindest.';

  @override
  String get settingsLicences => 'Lizenzen';

  @override
  String get settingsLicencesValue => 'Woraus Kryfo besteht';

  @override
  String get licencesKryfoLine => 'Kryfo ist freie Software unter der GNU General Public License, Version 3 oder später. Alle können den Code lesen, ändern und weitergeben.';

  @override
  String get licencesSourceCode => 'Quellcode';

  @override
  String get licencesSignalTitle => 'Signal-Protokoll';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo enthält libsignal $version von Signal, unter der GNU Affero General Public License, Version 3. Der Quellcode liegt auf github.com/signalapp/libsignal und neben jeder Kryfo-Version.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, voller Text';

  @override
  String get licencesSignalSource => 'Quellcode von libsignal';

  @override
  String get licencesParts => 'Open-Source-Bestandteile';

  @override
  String get licencesInSignal => 'In der Signal-Bibliothek';

  @override
  String get licencesInApp => 'In der App';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Bestandteile',
      one: '$countString Bestandteil',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, voller Text';

  @override
  String get licencesInEngine => 'In der Netzwerk-Engine';

  @override
  String get licencesLoadFailed => 'Konnte nicht geladen werden';

  @override
  String get licencesInVoice => 'In der Sprachtranskription';

  @override
  String get licencesInTranslation => 'In der Nachrichtenübersetzung';

  @override
  String get settingsCopyLinkHint => 'Link kopieren';

  @override
  String get motionNoRelayYet => 'NOCH KEIN RELAIS';

  @override
  String get motionTheRouteIsUp => 'Die Route steht';

  @override
  String get motionMessagesGoOnceARelay => 'Nachrichten gehen raus, sobald ein Relais über diese Route antwortet.';

  @override
  String get motionOffline => 'OFFLINE';

  @override
  String get motionNoNetwork => 'Kein Netz';

  @override
  String get motionTorPicksUpAgain => 'Ohne Netz geht nichts raus. Tor macht weiter, sobald wieder eins da ist.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count warten · $state',
      one: '$count wartet · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Symbol und Benachrichtigungen';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, schlichte Benachrichtigungen';
  }

  @override
  String get iconSectionTitle => 'App-Symbol';

  @override
  String get iconHint => 'Startbildschirm und App-Liste zeigen dieses Symbol und diesen Namen statt Kryfo.';

  @override
  String get iconHintKryfo => 'Wähle ein alltägliches Symbol und einen Namen für Startbildschirm und App-Liste.';

  @override
  String get iconWhatChanges => 'Was das ändert';

  @override
  String iconConfirmTitle(String name) {
    return 'Symbol zu $name ändern?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo schließt sich und öffnet sich wieder. Ist das Symbol danach nicht mehr auf dem Startbildschirm, such $name in deinen Apps und leg es wieder dort ab.';
  }

  @override
  String get iconConfirmButton => 'Symbol ändern';

  @override
  String get iconNoPinLine => 'Wer darauf tippt, sieht Kryfo. Mit einer App-PIN sieht man stattdessen ein PIN-Feld.';

  @override
  String get iconSetPin => 'PIN festlegen';

  @override
  String iconChanged(String name) {
    return 'Symbol zu $name geändert';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Dein Startbildschirm zeigt $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, App-Symbol';
  }

  @override
  String get notifShowAll => 'Name und Nachricht';

  @override
  String get notifShowNew => 'Nur „Neue Nachricht“';

  @override
  String get notifShowPlain => 'Schlicht';

  @override
  String get notifPlainHint => 'Kein Name, keine Nachricht, keine Kryfo-Farben. Ein neutrales Symbol und eine Zeile.';

  @override
  String get notifPlainLine => 'Etwas Neues';

  @override
  String get notifPlainChannel => 'Hinweise';

  @override
  String get notifHeaderLimit => 'Oben in jeder Benachrichtigung steht weiterhin Kryfo. Android lässt Apps das nicht ändern.';

  @override
  String get gettingMessagesWhatShows => 'Was Benachrichtigungen zeigen';

  @override
  String get iconSheetChangesTitle => 'Was sich ändert';

  @override
  String get iconSheetChanges => 'Symbol und Name auf dem Startbildschirm und in der App-Liste, das Teilen-Menü und die Übersicht der offenen Apps. Mit Schlicht auch, was Benachrichtigungen zeigen.';

  @override
  String get iconSheetStaysTitle => 'Was Kryfo bleibt';

  @override
  String get iconSheetStays => 'Die oberste Zeile jeder Benachrichtigung, die Einstellungs- und Akkuseiten deines Handys, der App-Store und Kryfo selbst, wenn jemand es öffnet.';

  @override
  String get iconSheetGlance => 'Das hält einem Blick auf den Startbildschirm stand. Vor jemandem, der die Einstellungen deines Handys durchsieht, verbirgt es Kryfo nicht.';

  @override
  String get iconSheetPrivateSpace => 'Dein Handy hat vielleicht eine eigene Art, Apps zu verbergen: den privaten Bereich, in seinen Einstellungen.';

  @override
  String get iconSheetSecureFolder => 'Dein Handy hat vielleicht eine eigene Art, Apps zu verbergen: den sicheren Ordner, in seinen Einstellungen.';

  @override
  String get iconSheetXiaomi => 'Dein Handy hat vielleicht eine eigene Art, Apps zu verbergen: Apps ausblenden, in seinen Einstellungen.';

  @override
  String get androidIconNotes => 'Notizen';

  @override
  String get androidIconWeather => 'Wetter';

  @override
  String get androidIconTasks => 'Aufgaben';

  @override
  String get androidIconNews => 'Neuigkeiten';

  @override
  String get androidServiceTitlePlain => 'Aktiv';

  @override
  String get lockStateUnlockPlain => 'Entsperren';

  @override
  String get iconSheetSaves => 'Solange ein schlichtes Symbol an ist, werden neue Fotos, Videos und Dateien mit gewöhnlichen Namen in den üblichen Ordnern deines Handys gespeichert. Was schon gespeichert ist, bleibt, wo es ist.';

  @override
  String get deliveryModeGooglePush => 'Google-Push';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Wie neue Nachrichten auf dieses Handy kommen, wie sie klingen und was sie zeigen. Du kannst es jederzeit ändern.';

  @override
  String get notificationsLeadDesk => 'Wie neue Nachrichten auf diesen Computer kommen, wie sie klingen und was sie zeigen. Du kannst es jederzeit ändern.';

  @override
  String get notificationsHowTheyReachYou => 'Wie Nachrichten dich erreichen';

  @override
  String get notificationsRecommended => 'Empfohlen';

  @override
  String get notificationsGoogleBody => 'Google sieht, wann dein Handy aufwacht.\nNie, wer geschrieben hat oder was darin steht.\nSofort und sparsam beim Akku.';

  @override
  String get notificationsGoogleOnFast => 'Auf Schnell sehen unsere Server deine IP, während sie dein Handy wecken, aber wir speichern sie nie.';

  @override
  String get notificationsGoogleStarting => 'Wird eingeschaltet…';

  @override
  String get notificationsGoogleNoStart => 'Google-Push ließ sich nicht starten. Prüf die Verbindung und versuch es noch einmal.';

  @override
  String get notificationsGoogleNote => 'Dazwischen kommen falsche Weckrufe. So kann Google schwerer erkennen, wann echte Nachrichten ankommen. Unser Relais speichert nur Adressen, die es nicht miteinander verbinden kann. Der Push-Dienst läuft auf unserem zweiten Server. Beide Server zusammen könnten sie verbinden, mit Googles Hilfe sogar mit deinem Google-Konto. Wer nur einen beschlagnahmt, kann das nicht, aber wir betreiben beide, also könnten wir es. Wenn dir das wichtig ist, wähl einen anderen Weg. Versteckte Chats, Räume nach den ersten paar und hin und wieder ein gewöhnlicher Kontakt, etwa einen von fünf Monaten, warten auf den Check-in, den Kryfo weiterhin alle 15 Minuten macht.';

  @override
  String get notificationsGoogleRefused => 'Unser Relais nimmt gerade einige Anmeldungen dieses Handys nicht an. Diese Chats kommen mit dem Check-in alle 15 Minuten, und Kryfo versucht es weiter.';

  @override
  String get notificationsSoundAndVibration => 'Ton und Vibration';

  @override
  String get notificationsSoundHint => 'In Androids eigenen Einstellungen';

  @override
  String get notificationsEachShows => 'Jede Benachrichtigung zeigt';

  @override
  String get notificationsBatteryTips => 'Akku-Tipps';

  @override
  String get notificationsBatteryAllowed => 'Erlaubt';

  @override
  String get notificationsBatteryNotYet => 'Nicht erlaubt';

  @override
  String get notificationsMakerSwitch => 'Der Schalter deines Herstellers';

  @override
  String get onboardingHowYourMessages => 'Wie deine Nachrichten *reisen*.';

  @override
  String get onboardingRouteLead => 'Du kannst das jederzeit in den Einstellungen ändern.';

  @override
  String get onboardingRoutePrivateCost => 'Über Tor. Eine Nachricht braucht ein paar Sekunden.';

  @override
  String get onboardingRoutePrivateGain => 'Niemand erfährt deine IP-Adresse, nicht einmal unsere Server.';

  @override
  String get onboardingRouteFastCost => 'Unsere Server sehen deine IP-Adresse, solange du verbunden bist.\nDein Netz kann sehen, dass du Kryfo nutzt.';

  @override
  String get onboardingRouteFastGain => 'Ohne Tor: schneller und sparsamer beim Akku.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo bleibt auf Tor, wenn nötig über eine Brücke.\nSchnell findest du in den Einstellungen, falls du es brauchst.';

  @override
  String get onboardingRouteBlockedGain => 'Findet selbst einen Weg um Sperren herum.';

  @override
  String get onboardingDeliveryHeadline => 'Wann Nachrichten *ankommen*.';

  @override
  String get onboardingDeliveryLead => 'Du kannst das jederzeit unter Benachrichtigungen ändern.';

  @override
  String get homeGoogleTitle => 'Google-Push ist da';

  @override
  String get homeGoogleLine => 'Sofort und schont den Akku. Google sieht, wann dein Handy geweckt wird, nie, wer geschrieben hat oder was darin steht.';

  @override
  String get homeGoogleUse => 'Nutzen';

  @override
  String get homeGoogleOn => 'Google-Push ist an';

  @override
  String get homeGoogleGoneTitle => 'Google-Push ist nicht verfügbar';

  @override
  String get appNotificationsLink => 'Benachrichtigungen →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Google-Pushes $got · herabgestuft $low';
  }

  @override
  String get passFieldLabel => 'Passphrase';

  @override
  String get padUseLetters => 'Buchstaben verwenden';

  @override
  String get padUseDigits => 'Ziffern verwenden';

  @override
  String get passWeak => 'Schwach';

  @override
  String get passFair => 'Mittel';

  @override
  String get passStrong => 'Stark';

  @override
  String passStrengthIs(Object level) {
    return 'Stärke: $level';
  }

  @override
  String get lockKeyBusy => 'Der Sicherheitschip deines Handys ist gerade beschäftigt. Versuch es gleich noch einmal.';

  @override
  String get lockKeyLocked => 'Entsperr dein Handy einmal mit seiner eigenen PIN und versuch es dann noch einmal.';

  @override
  String get lockKeyWaiting => 'Der Sicherheitschip des Handys prüft noch';

  @override
  String get lockKeyLost => 'Dieses Handy hat den Schlüssel verloren, der deine PINs prüft. Manche PINs öffnen daher vielleicht nicht. Kryfo lässt sich zurücksetzen und ein Backup wiederherstellen.';

  @override
  String get lockKeyReset => 'Kryfo zurücksetzen';

  @override
  String get lockKeyResetTitle => 'Kryfo zurücksetzen?';

  @override
  String get lockKeyResetLine => 'Alles in Kryfo auf diesem Handy wird gelöscht und Kryfo schließt sich. Danach kannst du ein Backup wiederherstellen. Versteckte Chats kommen nur aus einem Backup zurück, das gemacht wurde, während sie offen waren.';

  @override
  String get lockKeyResetSureTitle => 'Das lässt sich nicht rückgängig machen';

  @override
  String get lockKeyResetSureLine => 'Alle Chats, Schlüssel und Einstellungen in Kryfo auf diesem Handy werden jetzt gelöscht.';

  @override
  String get lockKeyResetSure => 'Alles löschen';

  @override
  String get flowVaultPassLine => 'Mindestens 12 Zeichen. Die Tastatur deines Handys sieht, was du tippst. Nimm also eine, die keine Wörter lernt oder synchronisiert.';

  @override
  String get flowVaultPassLineDesk => 'Mindestens 12 Zeichen. Nimm eine, die du nirgends sonst benutzt.';

  @override
  String get flowVaultPassAgain => 'Die gleiche Passphrase noch einmal';

  @override
  String get cardTitle => 'Sicherheitsupdate abschließen';

  @override
  String get cardLine => 'Wenn du weitere PINs nutzt, gib sie hier einmal ein.';

  @override
  String get cardType => 'PIN eingeben';

  @override
  String get cardAnswer => 'Erledigt. Gib eine weitere ein oder tippe auf Fertig, wenn du fertig bist.';

  @override
  String get keyLine => 'Deine PINs funktionieren nur auf diesem Handy. Falls das Handy den Schlüssel verliert, der sie prüft, musst du Kryfo zurücksetzen und ein Backup wiederherstellen. Versteckte Chats kommen nur aus einem Backup zurück, das gemacht wurde, während sie offen waren.';

  @override
  String get keyLineUnlocked => 'Deine PINs funktionieren nur auf diesem Handy und nur, solange es entsperrt ist. Falls das Handy den Schlüssel verliert, der sie prüft, musst du Kryfo zurücksetzen und ein Backup wiederherstellen. Versteckte Chats kommen nur aus einem Backup zurück, das gemacht wurde, während sie offen waren.';

  @override
  String get keyLineScreenLock => 'Richte eine Displaysperre auf deinem Handy ein, damit dieser Schutz auch hält, wenn es gesperrt ist.';

  @override
  String get fileServerTryLater => 'Der Dateiserver ist gerade voll. Versuch es etwas später noch einmal.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Diese Datei hat $size. In diesem Chat gehen Dateien bis $max, bis alle hier Kryfo aktualisiert haben.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'In diesem Chat gehen Dateien bis $max, bis alle hier Kryfo aktualisiert haben. Diese ist größer.';
  }

  @override
  String get fileDayLimit => 'Du hast heute schon viele große Dateien gesendet. Versuch es morgen wieder.';

  @override
  String get groupShotsBlocksAll => 'Blockiert Screenshots und Bildschirmaufnahmen auf jedem Handy in dieser Gruppe und das Kopieren, Weiterleiten oder Speichern der Nachrichten der anderen.';

  @override
  String get groupShotsBlocksAllDesk => 'Schaltet hier das Kopieren, Weiterleiten und Speichern der Nachrichten der anderen aus. Kryfo für Android blockiert auch Screenshots und Bildschirmaufnahmen.';

  @override
  String get groupShotsStartsWhenAll => 'Wartet, bis alle hier auf ihrem Gerät Screenshots blockieren können';

  @override
  String get groupShotsOnForAll => 'An für alle hier';

  @override
  String get groupShotsOnForAllDesk => 'An in Kryfo für Android';

  @override
  String get groupShotsOffAdminOnly => 'Aus. Nur der Admin kann das ändern';

  @override
  String get groupShotsWaitAdminOnly => 'Wartet, bis alle hier auf ihrem Gerät Screenshots blockieren können. Nur der Admin kann das ändern';

  @override
  String get groupShotsOnAdminOnly => 'An für alle hier. Nur der Admin kann das ändern';

  @override
  String get groupShotsOnAdminOnlyDesk => 'An in Kryfo für Android. Nur der Admin kann das ändern';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wartet auf $countString Personen',
      one: 'Wartet auf $countString Person',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Noch nicht dabei';

  @override
  String get groupShotsWaitingHint => 'Das Blockieren von Screenshots gilt für alle, sobald die Geräte dieser Personen Screenshots blockieren können. Tippe auf jemanden, um die Person aus der Gruppe zu entfernen.';

  @override
  String get groupShotsNeedsUpdate => 'Kann auf dem eigenen Gerät noch keine Screenshots blockieren oder war seitdem nicht online';

  @override
  String get groupShotsBlockedByYou => 'Von dir blockiert';

  @override
  String get groupShotsYouTurnedOnWait => 'Du hast das Blockieren von Screenshots eingeschaltet. Es gilt für alle, sobald alle hier auf ihrem Gerät Screenshots blockieren können.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name hat das Blockieren von Screenshots eingeschaltet. Es gilt für alle, sobald alle hier auf ihrem Gerät Screenshots blockieren können.';
  }

  @override
  String get groupShotsStarted => 'Das Blockieren von Screenshots ist für alle hier an. Kopieren, Weiterleiten und Speichern der Nachrichten der anderen ist ebenfalls aus.';

  @override
  String get groupShotsStartedDesk => 'Das Blockieren von Screenshots ist in Kryfo für Android an. Kopieren, Weiterleiten und Speichern der Nachrichten der anderen ist ebenfalls aus.';

  @override
  String get groupShotsPaused => 'Jemand hier kann auf dem eigenen Gerät noch keine Screenshots blockieren. Es gilt wieder für alle, sobald das geht.';

  @override
  String get groupShotsCantYet => 'Kann Screenshots noch nicht blockieren';

  @override
  String get groupShotsAddTitle => 'Trotzdem hinzufügen?';

  @override
  String get groupShotsAddPauses => 'Das Blockieren von Screenshots gilt nicht für alle hier, bis sie auf ihrem Gerät Screenshots blockieren können.';

  @override
  String get groupShotsLeaveStays => 'Das Blockieren von Screenshots bleibt, wie es ist.';

  @override
  String get groupShotsBlockedHere => 'Kryfo blockiert Screenshots in dieser Gruppe';

  @override
  String get groupShotsBlockedHereDesk => 'Kopieren, Weiterleiten und Speichern ist in dieser Gruppe aus';

  @override
  String get groupShotsMenuNote => 'Kopieren, Weiterleiten und Speichern der Nachrichten anderer ist in dieser Gruppe aus';

  @override
  String get groupShotsKeptOpen => 'Dateien anderer in anderen Apps zu öffnen ist in dieser Gruppe aus';

  @override
  String get groupShotsOldNotice => 'Ich habe das Blockieren von Screenshots in dieser Gruppe eingeschaltet. Dein Kryfo kann das noch nicht, bitte aktualisiere es.';

  @override
  String get captureShotTaken => 'Screenshot erstellt. Sonst wurde niemand benachrichtigt.';

  @override
  String get captureRecording => 'Dieser Bildschirm wird aufgenommen. Sonst wurde niemand benachrichtigt.';

  @override
  String get settingsDevices => 'Geräte';

  @override
  String get devicesLinkedDevices => 'Verknüpfte Geräte';

  @override
  String get devicesThisPhoneOnly => 'Nur dieses Handy';

  @override
  String get devicesThisPhoneOnlyDesk => 'Nur dieser Computer';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Dieses Handy';

  @override
  String get devicesThisPhoneDesk => 'Dieser Computer';

  @override
  String get devicesOnlyThisPhone => 'Nur dieses Handy kann Geräte verknüpfen oder entfernen';

  @override
  String get devicesOnlyThisPhoneDesk => 'Nur dieser Computer kann Geräte verknüpfen oder entfernen';

  @override
  String devicesLinkedOn(Object date) {
    return 'Verknüpft am $date';
  }

  @override
  String get devicesUsedToday => 'Heute benutzt';

  @override
  String get devicesUsedThisWeek => 'Diese Woche benutzt';

  @override
  String get devicesUsedThisMonth => 'Diesen Monat benutzt';

  @override
  String get devicesNotUsedYet => 'Noch nicht benutzt';

  @override
  String get devicesUnlinksToday => 'Wird heute getrennt, wenn du es nicht öffnest';

  @override
  String get devicesUnlinksTomorrow => 'Wird morgen getrennt, wenn du es nicht öffnest';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Wird in $daysString Tagen getrennt, wenn du es nicht öffnest',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo auf deinem Computer';

  @override
  String get devicesEmptyLine => 'Verknüpfe einen Computer, um dort deine Nachrichten zu lesen und zu senden.';

  @override
  String get devicesContactsSeeNothing => 'Die Apps deiner Kontakte zeigen deine Geräte nicht an.';

  @override
  String get devicesUnusedRule => 'Ein Gerät, das du 30 Tage nicht öffnest, trennt sich selbst und löscht deine Chats darauf.';

  @override
  String get devicesFull => 'Alle Plätze für deine Geräte sind belegt. Entferne eins, um ein weiteres zu verknüpfen.';

  @override
  String get devicesLinkADevice => 'Gerät verknüpfen';

  @override
  String get devicesRemoveAll => 'Alle anderen Geräte entfernen';

  @override
  String get devicesRemoveAllTitle => 'Alle anderen Geräte entfernen?';

  @override
  String get devicesRemoveAllLine => 'Sobald die Apps deiner Kontakte die Änderung haben, bekommen sie keine neuen Nachrichten mehr und können nicht als du senden. Dieses Handy behält alles.';

  @override
  String get devicesRemoveAllYes => 'Alle entfernen';

  @override
  String get devicesRemovedAll => 'Jetzt nur noch dieses Handy';

  @override
  String devicesRemoveTitle(Object name) {
    return '$name entfernen?';
  }

  @override
  String get devicesRemoveLine => 'Sobald die Apps deiner Kontakte die Änderung haben, bekommt es keine neuen Nachrichten mehr und kann nicht als du senden. Es löscht deine Chats, sobald es das nächste Mal online ist.';

  @override
  String get devicesRemove => 'Entfernen';

  @override
  String devicesRemoved(Object name) {
    return '$name entfernt';
  }

  @override
  String get devicesRename => 'Umbenennen';

  @override
  String devicesRenameTitle(Object name) {
    return '$name umbenennen';
  }

  @override
  String get devicesRenameLine => 'Nur du siehst diesen Namen. Deine Kontakte nie.';

  @override
  String get devicesNameComputer => 'Computer';

  @override
  String get devicesDeviceCode => 'Gerätecode';

  @override
  String get devicesDeviceCodeLine => 'Derselbe Code steht auf dem Gerät selbst, in den Einstellungen.';

  @override
  String get devicesLinkStep1 => 'Öffne Kryfo auf deinem Computer. Es zeigt einen Code.';

  @override
  String get devicesLinkStep2 => 'Scanne den Code mit diesem Handy.';

  @override
  String get devicesLinkStep3 => 'Prüfe, ob beide Bildschirme dieselben sechs Ziffern zeigen.';

  @override
  String get devicesHistory => 'Verlauf';

  @override
  String get devicesHistoryCopy => 'Meine Chats übertragen';

  @override
  String get devicesHistoryCopyHint => 'Deine Nachrichten, mit Fotos, Videos und Sprachnachrichten der letzten 30 Tage.';

  @override
  String get devicesHistoryNone => 'Nur Kontakte und Gruppen';

  @override
  String get devicesHistoryNoneHint => 'Sie kommen ohne Nachrichten mit.';

  @override
  String get devicesSkipMedia => 'Fotos und Videos auslassen';

  @override
  String get devicesSkipMediaHint => 'Nur der Text kommt rüber. Schneller, und weniger auf dem Gerät.';

  @override
  String get devicesHiddenStay => 'Versteckte Chats und die Tarnung bleiben auf diesem Handy.';

  @override
  String get devicesHiddenStayDesk => 'Versteckte Chats und die Tarnung bleiben auf diesem Computer.';

  @override
  String get devicesScanCode => 'Code scannen';

  @override
  String get devicesLinkReaching => 'Gerät wird erreicht';

  @override
  String get devicesLinkReachingLine => 'Lass Kryfo auf beiden offen. Über Tor kann das eine Minute dauern.';

  @override
  String get devicesLinkCompare => 'Stimmen die Ziffern überein?';

  @override
  String get devicesLinkCompareLine => 'Das neue Gerät zeigt auch sechs Ziffern. Verknüpfe es nur, wenn sie gleich sind.';

  @override
  String get devicesLinkMatch => 'Sie stimmen überein';

  @override
  String get devicesLinkNoMatch => 'Sie stimmen nicht überein';

  @override
  String get devicesLinkLinking => 'Wird verknüpft';

  @override
  String get devicesLinkLinkingLine => 'Das neue Gerät wird eingerichtet. Lass beide offen.';

  @override
  String get devicesLinkDone => 'Gerät verknüpft';

  @override
  String get devicesLinkDoneLine => 'Es steht unter Verknüpfte Geräte. Dort kannst du es umbenennen oder entfernen.';

  @override
  String get devicesLinkUnreached => 'Gerät nicht erreichbar';

  @override
  String get devicesLinkUnreachedLine => 'Prüfe, ob Kryfo auf dem neuen Gerät offen ist und seinen Code zeigt, und versuche es dann erneut.';

  @override
  String get devicesLinkStopped => 'Nichts wurde verknüpft';

  @override
  String get devicesLinkStoppedLine => 'Die Ziffern müssen übereinstimmen. Fang mit einem neuen Code noch einmal an.';

  @override
  String get devicesLinkInterruptedLine => 'Etwas hat die Verknüpfung unterbrochen. Fang mit einem neuen Code noch einmal an.';

  @override
  String get devicesLinkAlreadyLine => 'Dieser Computer ist schon verknüpft. Entferne ihn unter Verknüpfte Geräte und verknüpfe ihn dann neu.';

  @override
  String get scanLinkTitle => 'Code des Geräts scannen';

  @override
  String get scanLinkPoint => 'Richte die Kamera auf den Code am neuen Gerät';

  @override
  String get scanLinkNotOne => 'Das ist kein Verknüpfungscode';

  @override
  String get onboardingLinkToMyPhone => 'Mit meinem Handy verknüpfen';

  @override
  String get joinTitle => 'Mit deinem Handy verknüpfen';

  @override
  String get joinStep1 => 'Öffne Kryfo auf deinem Handy.';

  @override
  String get joinStep2 => 'Geh zu Einstellungen, dann Verknüpfte Geräte, dann Gerät verknüpfen.';

  @override
  String get joinStep3 => 'Scanne diesen Code mit deinem Handy.';

  @override
  String get joinWaiting => 'Warte auf dein Handy';

  @override
  String get joinPreparing => 'Dein Code wird vorbereitet';

  @override
  String get joinPreparingLine => 'Kryfo verbindet sich. Dein Code erscheint, sobald dieser Computer online ist.';

  @override
  String get joinPreparingSlow => 'Der erste Start kann ein bis zwei Minuten dauern, während sich Tor verbindet.';

  @override
  String get homeLinkedChatsComing => 'Deine Chats kommen noch von deinem Handy.';

  @override
  String get joinCodeLife => 'Der Code gilt zehn Minuten.';

  @override
  String get joinCompareLine => 'Dein Handy zeigt auch sechs Ziffern. Mach nur weiter, wenn sie gleich sind.';

  @override
  String get joinLinking => 'Wird mit deinem Handy verknüpft';

  @override
  String get joinLinkingLine => 'Lass Kryfo auf deinem Handy offen, bis das fertig ist.';

  @override
  String get joinDone => 'Mit deinem Handy verknüpft';

  @override
  String get joinDoneLine => 'Neue Nachrichten kommen jetzt auch auf diesem Gerät an. Die Schlüsselnummer deines Kontos:';

  @override
  String get joinOpen => 'Kryfo öffnen';

  @override
  String get joinUnreached => 'Handy nicht erreichbar';

  @override
  String get joinUnreachedLine => 'Prüfe, ob dein Handy online ist und Kryfo offen hat, und versuche es dann mit einem neuen Code.';

  @override
  String get devicesNewNotice => 'Neues Gerät verknüpft';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name wurde am $date mit deinem Konto verknüpft. Öffne Verknüpfte Geräte, um es zu sehen.';
  }

  @override
  String get devicesNewNoticeMany => 'Neue Geräte verknüpft';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names wurden mit deinem Konto verknüpft. Öffne Verknüpfte Geräte, um sie zu sehen.';
  }

  @override
  String get devicesNewNoticeOpen => 'Öffnen';

  @override
  String get settingsLinkedToLine => 'Mit deinem Handy verknüpft. Backups und Einladungen bleiben auf dem Handy.';

  @override
  String get devicesYourPhone => 'Dein Handy';

  @override
  String get desktopLockTitle => 'Kryfo ist gesperrt';

  @override
  String get desktopLockBody => 'Gib die Passphrase für diesen Computer ein.';

  @override
  String get desktopLockNewTitle => 'Kryfo auf diesem Computer sperren';

  @override
  String get desktopLockNewBody => 'Kryfo fragt bei jedem Start nach dieser Passphrase. Sie sperrt deine Nachrichten, Fotos, Sprachnachrichten, Dateien, Kontakte und Schlüssel auf diesem Computer.';

  @override
  String get desktopLockHonest => 'Wer den Kryfo-Ordner kopiert, kann auf dem eigenen Computer Passphrasen durchprobieren, so schnell dieser es erlaubt. Vier oder mehr zufällige Wörter halten stand. Eine kurze Passphrase nicht.';

  @override
  String get desktopLockForgot => 'Ohne die Passphrase lässt sich hier keine deiner Nachrichten, Dateien oder Schlüssel öffnen, auch nicht von uns.';

  @override
  String get desktopLockField => 'Passphrase';

  @override
  String get desktopLockRepeat => 'Dieselbe Passphrase noch einmal';

  @override
  String get desktopLockSet => 'Mit dieser Passphrase sperren';

  @override
  String get desktopLockOpen => 'Kryfo öffnen';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Mindestens $countString Zeichen';
  }

  @override
  String get desktopLockMismatch => 'Die beiden Passphrasen stimmen nicht überein';

  @override
  String get desktopLockWrong => 'Das ist nicht die Passphrase';

  @override
  String get desktopLockFailed => 'Kryfo konnte seine Sperre hier nicht öffnen. Starte es noch einmal.';

  @override
  String get desktopTrayQuit => 'Kryfo beenden';

  @override
  String get desktopTrayTip => 'Kryfo läuft und empfängt Nachrichten';

  @override
  String get desktopTrayLockedTip => 'Öffne Kryfo, um Nachrichten zu empfangen';

  @override
  String get desktopTrayStillRunning => 'Kryfo läuft im Infobereich weiter. Beenden kannst du es über das Symbol im Infobereich.';

  @override
  String get desktopRunSection => 'Auf diesem Computer';

  @override
  String get desktopTrayHint => 'Nachrichten kommen auch bei geschlossenem Fenster an.';

  @override
  String get desktopTrayOffLine => 'Wenn du das Fenster schließt, wird Kryfo beendet.\nNachrichten kommen an, sobald du es wieder öffnest.';

  @override
  String get desktopTrayNoneLine => 'Diese Oberfläche hat kein Symbol im Infobereich.\nWenn du das Fenster schließt, wird Kryfo beendet.';

  @override
  String get desktopStartRow => 'Mit dem Computer starten';

  @override
  String get desktopStartHint => 'Kryfo startet im Infobereich, wenn du dich an diesem Computer anmeldest.';

  @override
  String get desktopStartRefused => 'Dieser Computer lässt Kryfo nicht mitstarten.\nKryfo öffnet sich, wenn du es selbst startest.';

  @override
  String get desktopStartHeldOff => 'Windows hat Kryfo in den Autostart-Apps ausgeschaltet.\nSchalte es ein unter Windows-Einstellungen, Apps, Autostart.';

  @override
  String get desktopMicBlocked => 'Kryfo kann aufnehmen, sobald Windows Desktop-Apps das Mikrofon nutzen lässt, unter Einstellungen, Datenschutz und Sicherheit, Mikrofon.';

  @override
  String get desktopMicNone => 'Schließe ein Mikrofon an, um eine Sprachnachricht aufzunehmen.';

  @override
  String get desktopNoCamera => 'Kryfo kann auf diesem Computer noch keine Kamera nutzen. Nimm stattdessen den Link oder den Code.';

  @override
  String get desktopAlreadyOpen => 'Kryfo ist auf diesem Computer schon geöffnet.';

  @override
  String get desktopFolderNotYours => 'Der Kryfo-Ordner gehört einem anderen Konto auf diesem Computer, deshalb öffnet Kryfo ihn nicht.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo konnte seinen Ordner nicht nur für dich zugänglich machen und öffnet sich deshalb nicht.';

  @override
  String get desktopLockOtherVersion => 'Diese Sperre stammt von einer anderen Kryfo-Version, die diese hier nicht lesen kann.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo braucht beim Laufen einen privaten Ordner im Arbeitsspeicher, und dieser Computer bietet keinen, deshalb öffnet es sich nicht.';

  @override
  String get inviteNotYet => 'Diese Einladung gilt noch nicht. Prüfe die Uhrzeit auf deinem Handy.';

  @override
  String get inviteNotYetDesk => 'Diese Einladung gilt noch nicht. Prüfe die Uhrzeit auf deinem Computer.';

  @override
  String get inviteExpired => 'Diese Einladung ist abgelaufen. Bitte um eine neue.';

  @override
  String get inviteDamaged => 'Diese Einladung ist beschädigt. Bitte um eine neue.';

  @override
  String get helloSent => 'Anfrage gesendet. Sie sehen sie, sobald sie online sind.';

  @override
  String get inviteNeeds06 => 'Braucht Kryfo 0.6 oder neuer.';

  @override
  String get helloSentOld => 'Anfrage gesendet. Wenn sie eine ältere Kryfo-Version nutzen, müssen sie zuerst aktualisieren.';

  @override
  String get modesPickHow => 'Wähle, wie deine Nachrichten reisen. Du kannst es jederzeit ändern.';

  @override
  String get modesPrivate => 'Privat';

  @override
  String get modesPrivateTag => 'Tor · Bridges bei Bedarf';

  @override
  String get modesPrivateLine => 'Niemand erfährt deine IP-Adresse oder wer du bist, nicht einmal unsere Server. Findet selbst einen Weg um Sperren herum.';

  @override
  String get modesDefault => 'Standard';

  @override
  String get modesFastTag => 'Direkt zu unseren Servern';

  @override
  String get modesFastLine => 'Ohne Tor kommen Nachrichten schneller an, und der Akku hält länger. Unsere Server sehen deine IP-Adresse nur, solange du verbunden bist, und protokollieren oder speichern sie nie. Deine Kontakte sehen sie nie. Dein Netz kann sehen, dass du dich mit Kryfo verbindest.';

  @override
  String get modesFastConnected => 'Schnell · verbunden';

  @override
  String get modesFastConnecting => 'Schnell · verbindet';

  @override
  String get modesFastDown => 'Schnell · unsere Server antworten nicht';

  @override
  String get modesBackupReady => 'Ein Ersatz steht immer bereit, so bleibst du verbunden, auch wenn einer ausfällt.';

  @override
  String get modesDetails => 'Details';

  @override
  String get modesBothLine => 'Beide verschlüsseln jede Nachricht Ende-zu-Ende. Es ändert sich nur, wer deine IP-Adresse sehen kann.';

  @override
  String get modesConnectionBridges => 'Verbindung und Bridges';

  @override
  String get modesWhatServersSee => 'Was unsere Server sehen können';

  @override
  String get serversTitle => 'Server für Schnell';

  @override
  String get serversLine => 'Jede Nachricht geht gleichzeitig an beide Server. Wer zuerst antwortet, trägt sie, und der andere übernimmt, wenn einer ausfällt.';

  @override
  String get serversOne => 'Server 1';

  @override
  String get serversTwo => 'Server 2 · zweiter Anbieter';

  @override
  String get serversConnected => 'Verbunden';

  @override
  String get serversConnecting => 'Verbindet';

  @override
  String get serversNotAnswering => 'Antwortet nicht';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Schneller';

  @override
  String get serversBackups => 'Öffentliche Relais';

  @override
  String get serversBackupsLine => 'Im Einsatz, solange Server 1 ausfällt, und nur über Tor, so sehen sie deine IP-Adresse nie.';

  @override
  String get serversStandingBy => 'In Bereitschaft';

  @override
  String get serversInUse => 'In Gebrauch';

  @override
  String get homeMergedTitle => 'Relais und Schnell sind jetzt eins';

  @override
  String get homeMergedLine => 'Du nutzt Schnell. Ein Ersatzserver steht immer bereit, so bleibst du verbunden, auch wenn einer ausfällt. Unsere Server sehen deine IP-Adresse, nie, was du sagst.';

  @override
  String get homeMergedGotIt => 'Verstanden';

  @override
  String get homeMergedUsePrivate => 'Lieber Privat nutzen';

  @override
  String get homeOursDownTitle => 'Unsere Server antworten nicht';

  @override
  String get homeOursDownLine => 'Nach ein paar Minuten, sobald Tor durchkommt, gehen Nachrichten auch über öffentliche Relais, und wieder über unsere Server, sobald einer antwortet.';

  @override
  String get homeUsePrivate => 'Privat nutzen';

  @override
  String get homeSwitchedToPrivate => 'Zu Privat gewechselt';

  @override
  String get homeUseFast => 'Schnell nutzen';

  @override
  String get homeSwitchedToFastRoute => 'Zu Schnell gewechselt';

  @override
  String get bridgesBridgeFirstFastSeen => 'Lass Kryfo eine Brücke finden, die durchkommt. Schnell geht auch, aber dieses Netz kann sehen, dass du dich mit Kryfo verbindest.';

  @override
  String get appServersNotAnswering => 'Server schweigen';

  @override
  String get settingsPrivateTor => 'Privat · Tor';

  @override
  String get seenOurServers => 'Unsere Server';

  @override
  String get seenOurServersCould => 'Unsere Server könnten';

  @override
  String get seenIpWhy => 'Bei Privat geht alles über Tor, und unsere Server sehen einen Exit-Knoten, nie dich. Bei Schnell geht die Verbindung direkt zu unseren zwei Servern: Sie sehen deine IP-Adresse, solange du verbunden bist, und halten nichts davon fest. Solange der erste ausfällt, nutzt Schnell zusätzlich öffentliche Relais, nur über Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Wird für alle gelöscht.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Wird für alle gelöscht.';

  @override
  String get homeInviteSomeone => 'Freunde zu Kryfo einladen';

  @override
  String get onboardingInviteHeadline => 'Jetzt *lade jemanden ein*.';

  @override
  String get onboardingInviteLead => 'Schick einen Link in einem beliebigen Messenger.\nEr öffnet Kryfo oder zeigt, wo es Kryfo gibt.';

  @override
  String get onboardingInviteSomeone => 'Jemanden einladen →';

  @override
  String get onboardingInviteGettingReady => 'Dein Link wird vorbereitet…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Füg mich auf Kryfo hinzu. Dort heiße ich $myId\n\nTippe, um mich hinzuzufügen:\n$link\n\nNoch kein Kryfo? Hier gibt es Kryfo:\n$download\n\nKryfo ist ein privater Messenger. Keine Telefonnummer, keine E-Mail.';
  }

  @override
  String get inviteNotReady => 'Dein Link ist fast fertig. Versuch es gleich noch mal.';

  @override
  String get photoCropTitle => 'Verschieben und skalieren';

  @override
  String get photoCropUse => 'Foto verwenden';

  @override
  String get photoCropLabel => 'Dein Foto im Kreis. Zum Zoomen auseinanderziehen, zum Verschieben ziehen';

  @override
  String get photoCouldNotUse => 'Nimm ein anderes Foto. Dieses ließ sich nicht lesen.';

  @override
  String get photoTake => 'Foto aufnehmen';

  @override
  String get photoChoose => 'Aus der Galerie wählen';

  @override
  String get photoPickFace => 'Gesicht wählen';

  @override
  String get photoView => 'Foto ansehen';

  @override
  String get photoRemove => 'Foto entfernen';

  @override
  String get photoYourPhoto => 'Dein Foto';

  @override
  String get photoYourPhotoLine => 'Nur deine Kontakte sehen es, Ende-zu-Ende-verschlüsselt.';

  @override
  String get photoSetTheirs => 'Foto festlegen';

  @override
  String get photoChangeTheirs => 'Foto ändern';

  @override
  String get photoOnlyHere => 'Nur auf diesem Handy';

  @override
  String get photoOnlyHereDesk => 'Nur auf diesem Computer';

  @override
  String photoForThem(Object name) {
    return 'Ein Foto für $name';
  }

  @override
  String get photoOnlyHereLine => 'Nur du siehst es. Es bleibt auf diesem Handy.';

  @override
  String get photoOnlyHereLineDesk => 'Nur du siehst es. Es bleibt auf diesem Computer.';

  @override
  String photoOf(Object name) {
    return 'Foto von $name';
  }

  @override
  String get groupPhotoTitle => 'Gruppenfoto';

  @override
  String get groupPhotoLine => 'Alle in der Gruppe sehen es, Ende-zu-Ende-verschlüsselt.';

  @override
  String get historyChatStaysShots => 'Dieser Chat bleibt auf deinem Handy, weil Screenshots darin blockiert sind.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name nutzt ein älteres Kryfo. Antworte bis zum Update von deinem Handy aus.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name kann noch keine Nachrichten von diesem Computer empfangen. Antworte von deinem Handy aus.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Warten, bis die App von $name diesen Computer erkennt. Antworte vorerst von deinem Handy aus.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name hat länger nicht geschrieben. Antworte vorerst von deinem Handy aus.';
  }

  @override
  String get linkedClearHereOnly => 'Jede Nachricht hier wird nur von diesem Computer gelöscht. Dein Handy behält sie.';

  @override
  String get linkedDeleteHereOnly => 'Alle Nachrichten und der Kontakt verschwinden nur von diesem Computer. Dein Handy behält den Chat.';

  @override
  String get linkedBlockHereOnly => 'Die Nachrichten der Person kommen auf diesem Computer nicht mehr an. Sie erfährt nichts davon. Blockiere sie auf deinem Handy, damit sie auch dort aufhören.';

  @override
  String get historyCopyTitle => 'Chatverlauf';

  @override
  String get historyCopyMaking => 'Deine Chats werden vorbereitet';

  @override
  String get historyCopyMakingLine => 'Dein Handy stellt zusammen, was übertragen wird. Gleich geht es los.';

  @override
  String get historyCopyGoing => 'Deine Chats werden übertragen';

  @override
  String get historyCopyGoingLine => 'Lass beide Geräte online, bis es fertig ist.';

  @override
  String historyCopySize(Object size) {
    return '$size insgesamt';
  }

  @override
  String get historyCopyWaiting => 'Warten auf das andere Gerät';

  @override
  String get historyCopyWaitingLine => 'Die Übertragung geht von selbst weiter, sobald beide Geräte online sind.';

  @override
  String get historyCopyPaused => 'Die Übertragung macht eine kurze Pause';

  @override
  String get historyCopyPausedLine => 'In einer Minute geht es weiter.';

  @override
  String get historyCopyWhole => 'Alle Nachrichten und Dateien sind da';

  @override
  String get historyCopyWholeLine => 'Es fehlt nichts.';

  @override
  String get historyCopyRows => 'Deine Kontakte und Gruppen sind da';

  @override
  String get historyCopyRowsLine => 'Sie kamen ohne Nachrichten. Neue Nachrichten erscheinen ab jetzt auf dem Gerät.';

  @override
  String get historyCopyGaps => 'Die meisten deiner Chats sind da';

  @override
  String get historyCopyGapsLine => 'In diesen Chats hat das neue Gerät weniger als dein Handy.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Nachrichten: $got von $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Dateien: $got von $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Elemente sind auf deinem Handy geblieben',
      one: '1 Element ist auf deinem Handy geblieben',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Zu groß oder nicht lesbar für die Übertragung.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Chats sind auf deinem Handy geblieben',
      one: '1 Chat ist auf deinem Handy geblieben',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'Die Übertragung ist beendet';

  @override
  String get historyCopyEndedLine => 'Es kommt nichts mehr dazu. Verknüpfe das Gerät erneut für eine neue Übertragung.';

  @override
  String get historyCopyFailed => 'Die Übertragung wurde nicht fertig';

  @override
  String get historyCopyFailedLine => 'Verknüpfe das Gerät erneut für eine neue Übertragung.';

  @override
  String get historyCopyStays => 'Auf deinem Handy geblieben';

  @override
  String get historyCopySee => 'Übertragung ansehen';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Ziffern',
      one: '1 Ziffer',
      zero: 'Keine Ziffern',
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
      other: '$countString Zeichen',
      one: '1 Zeichen',
      zero: 'Keine Zeichen',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Fortschritt des Backups';

  @override
  String get a11yRestoreProgress => 'Fortschritt der Wiederherstellung';

  @override
  String get a11yExportProgress => 'Fortschritt des Exports';

  @override
  String get a11yLockFileProgress => 'Fortschritt beim Verschließen';

  @override
  String get a11yCleanProgress => 'Fortschritt beim Bereinigen';

  @override
  String get a11yMessageActions => 'Aktionen für die Nachricht';

  @override
  String get a11yRecordVoiceNote => 'Sprachnachricht aufnehmen';

  @override
  String get a11yRecording => 'Aufnahme läuft';

  @override
  String a11yPhotoOn(String date) {
    return 'Foto, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Foto von $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Video von $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten',
      one: 'Neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Chat auswählen';

  @override
  String get wideSelectChatLine => 'Wähle einen Chat aus der Liste, um loszuschreiben.';

  @override
  String get wideListWidth => 'Breite der Chatliste';

  @override
  String transferDoneOf(String done, String total) {
    return '$done von $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'noch weniger als eine Minute';

  @override
  String transferLeftMinutes(String n) {
    return 'noch etwa $n Min.';
  }

  @override
  String transferLeftHours(String n) {
    return 'noch etwa $n Std.';
  }

  @override
  String transferSending(String detail) {
    return 'Sende · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Empfange · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Sende und empfange · $detail';
  }

  @override
  String get transferPause => 'Pause';

  @override
  String get transferPauseDownload => 'Download pausieren';

  @override
  String get transferDownload => 'Herunterladen';

  @override
  String get transferResume => 'Fortsetzen';

  @override
  String get transferOnWifi => 'Lädt im WLAN';

  @override
  String transferPausedAt(String detail) {
    return 'Pausiert · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Wartet auf WLAN · $detail';
  }

  @override
  String get transferTapToDownload => 'Zum Holen tippen';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Dateiübertragung';

  @override
  String get transferChannel => 'Dateiübertragungen';

  @override
  String get transferChannelLine => 'Erscheint, solange Dateien gesendet oder geladen werden. Nennt nie einen Chat oder eine Datei.';

  @override
  String get autoGetTitle => 'Automatischer Download';

  @override
  String get autoGetLine => 'Dateien kommen ohne Tippen, wie hier eingestellt. Eine, die wartet, bleibt für dich auf dem Dateiserver, höchstens eine Woche.';

  @override
  String get autoGetPhotos => 'Fotos';

  @override
  String get autoGetVideos => 'Videos';

  @override
  String get autoGetFiles => 'Dateien';

  @override
  String get autoGetAlways => 'Im WLAN und mobil';

  @override
  String get autoGetWifi => 'Nur im WLAN';

  @override
  String get autoGetNever => 'Nie, ich tippe zum Laden';

  @override
  String get autoGetVoice => 'Sprachnachrichten werden immer geladen.';

  @override
  String get settingsFiles => 'Dateien';

  @override
  String get desktopLockAccountBody => 'Alles, was Kryfo auf diesem Computer speichert, ist verschlüsselt. Es öffnet sich mit deinem Benutzerkonto.';

  @override
  String get desktopLockAddPassphrase => 'Passphrase hinzufügen';

  @override
  String get desktopLockWithoutPassphrase => 'Ohne sie kann jeder, der dein Benutzerkonto nutzt, Kryfo öffnen.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo konnte seinen Schlüssel nicht im Schlüsselbund dieses Computers ablegen. Füge stattdessen eine Passphrase hinzu.';

  @override
  String get desktopKeyMissing => 'Dieses Benutzerkonto hat den Schlüssel zu den Daten von Kryfo nicht. Ein Kryfo-Backup bringt alles zurück. Wenn du den Ordner von Kryfo verschoben hast, füge im Benutzerkonto, aus dem er kommt, eine Passphrase hinzu und kopiere ihn dann erneut.';

  @override
  String get desktopKeyUnreachable => 'Kryfo erreicht seinen Schlüssel auf diesem Computer gerade nicht. Entsperre deinen Schlüsselbund, wenn dein Computer danach fragt, und versuche es dann erneut.';

  @override
  String get desktopPassRow => 'Passphrase auf diesem Computer';

  @override
  String get desktopPassWindowsAccount => 'Durch dein Windows-Konto gesichert';

  @override
  String get desktopPassKeyring => 'Durch deinen Schlüsselbund gesichert';

  @override
  String get desktopPassOffBody => 'Kryfo öffnet sich mit deinem Benutzerkonto.';

  @override
  String get desktopPassOnBody => 'Kryfo fragt bei jedem Start nach dieser Passphrase.';

  @override
  String get desktopPassChange => 'Passphrase ändern';

  @override
  String get desktopPassRemove => 'Passphrase entfernen';

  @override
  String get desktopPassCurrent => 'Aktuelle Passphrase';

  @override
  String get desktopPassNew => 'Neue Passphrase';

  @override
  String get desktopPassStays => 'Dieser Computer hat keinen Schlüsselbund, den Kryfo nutzen kann, daher bleibt die Passphrase.';

  @override
  String get desktopPassAdded => 'Passphrase hinzugefügt';

  @override
  String get desktopPassRemoved => 'Passphrase entfernt';

  @override
  String get desktopPassChanged => 'Passphrase geändert';

  @override
  String get desktopPassRemoveBody => 'Gib deine Passphrase ein, um sie zu entfernen. Danach öffnet sich Kryfo mit deinem Benutzerkonto.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo erreicht seinen Schlüssel im Sicherheitschip dieses Computers gerade nicht. Versuche es gleich noch einmal.';

  @override
  String get desktopLockAccountRefused => 'Kryfo konnte seinen Schlüssel nicht bei deinem Windows-Konto ablegen. Füge stattdessen eine Passphrase hinzu.';

  @override
  String get desktopPassStaysWindows => 'Kryfo konnte seinen Schlüssel nicht bei deinem Windows-Konto ablegen, daher bleibt die Passphrase.';

  @override
  String get desktopBackupCardTitle => 'Mach ab und zu ein Backup';

  @override
  String get desktopBackupCardLine => 'Falls mal etwas passiert, bringt ein Backup alles zurück.';

  @override
  String get desktopBackupHint => 'Bringt alles zurück, falls dieser Computer einmal zurückgesetzt wird.';

  @override
  String chatHealRestored(Object name) {
    return '$name hat Kryfo neu eingerichtet';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'Das Gerät von $name hat eine neue sichere Sitzung gestartet';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Du hast $name schon verifiziert. Nichts wird gesendet, bis du die Nummer prüfst oder weiterchattest. Nachrichten von $name kommen weiter an.';
  }

  @override
  String get chatKeepChatting => 'Weiterchatten';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name muss Kryfo aktualisieren, damit ihr weiterchatten könnt';
  }

  @override
  String get restoreOlderTitle => 'Einige Chats pausieren';

  @override
  String restoreOlderOne(Object name) {
    return '$name nutzt eine ältere Version von Kryfo. Euer Chat pausiert, bis $name aktualisiert.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first und $second nutzen eine ältere Version von Kryfo. Eure Chats pausieren, bis sie aktualisieren.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere',
      one: '1 weitere Person',
    );
    return '$first, $second und $_temp0 nutzen eine ältere Version von Kryfo. Eure Chats pausieren, bis sie aktualisieren.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · Alpha';
  }

  @override
  String get settingsDeskInTray => 'Läuft im Infobereich';

  @override
  String get settingsDeskWhileOpen => 'Solange Kryfo offen ist';

  @override
  String get onboardingDeskRunTitle => 'Kryfo läuft *weiter*.';

  @override
  String get onboardingDeskRunLead => 'Schließ das Fenster, und Kryfo wartet im Infobereich.\nNachrichten kommen weiter an.\nBeides kannst du in Einstellungen, Benachrichtigungen ändern.';

  @override
  String get savedLongPressAnyMessageDesk => 'Klicke mit der rechten Maustaste auf eine Nachricht und wähle Speichern, um sie hier aufzubewahren.';

  @override
  String get chatFailedTapToRetryDesk => 'Fehler · klicke zum Wiederholen';

  @override
  String get groupChatTapToRetryDesk => '! Klicken zum Wiederholen';

  @override
  String get chatDropHereToSend => 'Hier ablegen zum Senden';

  @override
  String get chatDropHereToAdd => 'Hier ablegen zum Hinzufügen';

  @override
  String trayRemove(String name) {
    return '$name entfernen';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Bereit zum Senden: $count';
  }

  @override
  String get trayPastedPicture => 'Eingefügtes Bild';

  @override
  String get voiceSeeTranscription => 'Transkript anzeigen';

  @override
  String get voiceTranscribing => 'Wird transkribiert…';

  @override
  String get voiceHideTranscription => 'Ausblenden';

  @override
  String get voiceShowOriginalOnly => 'Nur Original zeigen';

  @override
  String get voiceCouldNotTranscribe => 'Keine Worte erkannt';

  @override
  String get voiceNoSpeech => 'In dieser Nachricht spricht niemand';

  @override
  String get voiceTxNoMemory => 'Gerade nicht genug freier Arbeitsspeicher';

  @override
  String get voiceTranscriptLabel => 'Transkript';

  @override
  String get voiceSettingsTitle => 'Sprache zu Text';

  @override
  String get voiceOnRow => 'Sprachnachrichten transkribieren';

  @override
  String get voiceOnHint => 'Unter jeder Sprachnachricht angeboten';

  @override
  String get voiceOffDeletes => 'Ausschalten löscht gespeicherte Transkripte.';

  @override
  String get voiceModelTitle => 'Sprachmodell';

  @override
  String voiceModelLine(Object size) {
    return 'Ein Download von etwa $size für alle Sprachen.';
  }

  @override
  String get voiceModelPrivacy => 'Über Tor geladen und auf diesem Handy behalten. Deine Sprachnachrichten verlassen es nie.';

  @override
  String get voiceModelPrivacyDesk => 'Über Tor geladen und auf diesem Computer behalten. Deine Sprachnachrichten verlassen ihn nie.';

  @override
  String get voiceModelFailNoTor => 'Tor ist noch nicht verbunden. Das Modell wird nur über Tor geladen, versuch es also noch mal, sobald es verbunden ist.';

  @override
  String get voiceModelRemoveTitle => 'Sprachmodell entfernen?';

  @override
  String get voiceModelRemoveLine => 'Fertige Transkripte bleiben. Für neue braucht es das Modell wieder.';

  @override
  String get voiceKeptNote => 'Transkripte bleiben verschlüsselt bei ihrem Chat auf diesem Handy und werden mit ihm gelöscht.';

  @override
  String get voiceKeptNoteDesk => 'Transkripte bleiben verschlüsselt bei ihrem Chat auf diesem Computer und werden mit ihm gelöscht.';

  @override
  String get voiceNotNow => 'Nicht jetzt';

  @override
  String get linkCheckWaitLine => 'Senden wartet, bis bestätigt ist, dass dieser Computer verknüpft ist.';

  @override
  String get unlinkedTitle => 'Dieses Gerät ist getrennt';

  @override
  String get unlinkedRemovedLine => 'Dein Handy hat es aus deinem Konto entfernt, deshalb hat Kryfo alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedUnusedLine => 'Es wurde 30 Tage nicht geöffnet, deshalb hat Kryfo alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedSilentLine => 'Es hat 30 Tage lang nichts von deinem Handy gehört, deshalb hat Kryfo alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedClockLine => 'Seine Uhr wurde zurückgestellt, deshalb hat Kryfo zum Schutz deiner Chats alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedBrokenLine => 'Kryfo konnte nicht feststellen, wann es zuletzt geöffnet wurde, deshalb hat es zum Schutz deiner Chats alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedSelfLine => 'Du hast es getrennt, deshalb hat Kryfo alles gelöscht, was es hier gespeichert hatte.';

  @override
  String get unlinkedAgainLine => 'Dein Handy behält deine Chats. Um Kryfo hier wieder zu nutzen, verknüpfe dieses Gerät mit deinem Handy.';

  @override
  String get unlinkedClose => 'Kryfo schließen';

  @override
  String get devicesLeave => 'Dieses Gerät trennen';

  @override
  String get devicesLeaveTitle => 'Dieses Gerät trennen?';

  @override
  String get devicesLeaveLine => 'Kryfo sagt es deinem Handy und löscht alles, was es hier speichert. Dein Handy behält deine Chats.';

  @override
  String get devicesLeaveYes => 'Trennen und löschen';

  @override
  String get devicesGoneNotice => 'Gerät entfernt';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name wurde am $date aus deinem Konto entfernt.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name wurde 30 Tage nicht genutzt und deshalb am $date aus deinem Konto entfernt.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name hat sich am $date selbst getrennt und gelöscht, was es gespeichert hatte.';
  }

  @override
  String get devicesChangedNotice => 'Deine Geräte haben sich geändert';

  @override
  String get devicesChangedLine => 'Öffne Verknüpfte Geräte, um zu sehen, was sich geändert hat.';

  @override
  String get devicesUnknownNotice => 'Gerät woanders verknüpft';

  @override
  String get devicesUnknownLine => 'Eine andere Kopie von Kryfo hat ein Gerät mit deinem Konto verknüpft. Dieses Handy hat es von deiner Liste genommen.';

  @override
  String get albumPrevious => 'Zurück';

  @override
  String get albumNext => 'Weiter';

  @override
  String get notesHoldHintDesk => 'Klicke mit der rechten Maustaste auf eine Notiz, um sie zu kopieren oder zu löschen.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Noch nichts angeheftet. Klicke mit der rechten Maustaste auf eine Nachricht und wähle Anheften, dann wartet sie hier für alle im Chat.';

  @override
  String get chatGalleryDesk => 'Bilder';

  @override
  String get groupChatGalleryDesk => 'Bilder';

  @override
  String get photoChooseDesk => 'Bilddatei wählen';

  @override
  String get wallpaperFromYourPhotosDesk => 'Aus einer Bilddatei';

  @override
  String get notificationsSoundAndVibrationDesk => 'Ton';

  @override
  String get notificationsDeskSound => 'Benachrichtigungston';

  @override
  String get notificationsDeskSoundKryfo => 'Kryfo-Töne';

  @override
  String get notificationsDeskSoundSystem => 'Systemton';

  @override
  String get notificationsPlaySoundHint => 'Bei jeder Benachrichtigung auf diesem Computer';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Brücke $n teilen';
  }

  @override
  String get bridgesShareThisBridge => 'Diese Brücke teilen';

  @override
  String get bridgesShareItPrivately => 'Teile sie privat, mit Menschen, denen du vertraust. Eine Brücke, die nicht öffentlich steht, funktioniert länger.';

  @override
  String get bridgesCopyBridge => 'Brücke kopieren';

  @override
  String get bridgesBridgeCopied => 'Brücke kopiert';

  @override
  String get bridgesSendBridgeTo => 'Brücke senden an';

  @override
  String get linkedAddOnPhone => 'Füge Leute auf deinem Handy hinzu. Sie erscheinen auch hier.';

  @override
  String get linkedGroupOnPhone => 'Erstelle Gruppen auf deinem Handy. Sie erscheinen auch hier.';

  @override
  String get linkedLinkOnPhone => 'Öffne diesen Link auf deinem Handy.';

  @override
  String get linkedDoOnPhone => 'Mach das auf deinem Handy.';

  @override
  String get linkedAskSent => 'An dein Handy gesendet. Sie erscheinen hier, sobald es sie hinzugefügt hat.';

  @override
  String linkedAskAdded(String name) {
    return '$name ist jetzt in deinen Kontakten.';
  }

  @override
  String get linkedGroupAskSent => 'An dein Handy gesendet. Die Gruppe erscheint hier, sobald dein Handy sie erstellt hat.';

  @override
  String get linkedChangeAskSent => 'An dein Handy gesendet. Die Änderung erscheint hier, sobald dein Handy sie gemacht hat.';

  @override
  String linkedGroupMade(String name) {
    return '$name ist jetzt in deinen Gruppen.';
  }

  @override
  String get linkedRemoveOnPhone => 'Entferne Leute auf deinem Handy.';

  @override
  String get groupMadeFromComputer => 'Auf deinem Computer erstellt.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Auf $name erstellt.';
  }

  @override
  String get tipsTitle => 'Kryfo unterstützen';

  @override
  String get tipsHeadline => 'Halte Kryfo *für alle kostenlos*';

  @override
  String get tipsLine => 'Keine Werbung, keine Investoren, keine Konten. Ein Trinkgeld hilft, die Server und die Arbeit an Kryfo zu bezahlen.';

  @override
  String get tipsLeave => 'Trinkgeld geben';

  @override
  String get tipsYours => 'Deins';

  @override
  String get tipsAsking => 'Google Play wird nach den Preisen gefragt';

  @override
  String get tipsBadgeOnly => 'Ein Trinkgeld bringt dir ein Unterstützer-Abzeichen und sonst nichts. Alles in Kryfo bleibt für alle kostenlos, mit oder ohne.';

  @override
  String get tipsThroughPlay => 'Die Zahlung läuft über Google Play. Wir sehen deine Kartendaten und deinen Namen nie.';

  @override
  String get tipsBadgeStays => 'Das Abzeichen bleibt auf diesem Handy. Unter Ich wählst du, ob es zu sehen ist und ob deine Kontakte es sehen.';

  @override
  String get tipsRestore => 'Mein Abzeichen zurückholen';

  @override
  String get tipsRestoreLine => 'Schon einmal Trinkgeld gegeben? Dein Abzeichen kommt auf jedem Handy zurück, das mit demselben Google-Konto angemeldet ist.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Dein Unterstützer-Abzeichen ist zurück',
        'patron': 'Dein Förderer-Abzeichen ist zurück',
        'guardian': 'Dein Hüter-Abzeichen ist zurück',
        'other': 'Dein Unterstützer-Abzeichen ist zurück',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Mit diesem Google-Konto gibt es noch kein Trinkgeld';

  @override
  String get tipsUnavailable => 'Trinkgelder laufen über Google Play. Sie erscheinen hier, sobald Google Play auf diesem Handy läuft.';

  @override
  String get tipsSoon => 'Trinkgelder gibt es hier bald.';

  @override
  String get tipsPending => 'Google Play schließt deine Zahlung noch ab. Dein Abzeichen kommt, sobald sie durch ist.';

  @override
  String get tipsFailed => 'Google Play hat die Zahlung nicht abgeschlossen. Versuch es gleich noch einmal.';

  @override
  String get tipsThanks => 'Danke';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Du hast jetzt das Unterstützer-Abzeichen. Es schaltet sonst nichts frei: Alles in Kryfo bleibt für alle kostenlos.',
        'patron': 'Du hast jetzt das Förderer-Abzeichen. Es schaltet sonst nichts frei: Alles in Kryfo bleibt für alle kostenlos.',
        'guardian': 'Du hast jetzt das Hüter-Abzeichen. Es schaltet sonst nichts frei: Alles in Kryfo bleibt für alle kostenlos.',
        'other': 'Du hast jetzt das Unterstützer-Abzeichen. Es schaltet sonst nichts frei: Alles in Kryfo bleibt für alle kostenlos.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Danke für das Trinkgeld. Du behältst dein Unterstützer-Abzeichen, das höhere.',
        'patron': 'Danke für das Trinkgeld. Du behältst dein Förderer-Abzeichen, das höhere.',
        'guardian': 'Danke für das Trinkgeld. Du behältst dein Hüter-Abzeichen, das höhere.',
        'other': 'Danke für das Trinkgeld. Du behältst dein Unterstützer-Abzeichen, das höhere.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Gib ein Trinkgeld, damit Kryfo unabhängig bleibt';

  @override
  String chatDeviceLinked(Object name) {
    return '$name hat ein neues Gerät verknüpft';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name hat ein Gerät entfernt';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Die Geräteliste von $name konnte nicht geprüft werden';
  }

  @override
  String get notesDropToKeep => 'Hier ablegen, um es zu behalten';

  @override
  String get notesKeepAnything => 'Bewahre hier Text, Fotos und Dateien auf. Sie erscheinen auf all deinen Geräten.';

  @override
  String get notesGoneEverywhere => 'Sie wird endgültig von all deinen Geräten gelöscht.';

  @override
  String get notesDeleteAllEverywhere => 'Jede Notiz wird endgültig von all deinen Geräten gelöscht.';

  @override
  String get notesDeleteAllHereOnly => 'Jede Notiz wird nur von diesem Gerät gelöscht. Dein Handy behält sie.';

  @override
  String get notesAddItem => 'Foto oder Datei hinzufügen';

  @override
  String get notesVoiceNotKept => 'Deine Sprachnachricht wurde nicht gespeichert';

  @override
  String get handleOlderKryfo => 'Diese Person nutzt eine ältere Kryfo-Version. Bitte sie, zu aktualisieren, und füge sie dann hinzu.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name nutzt eine ältere Kryfo-Version und muss aktualisieren, um hier Nachrichten zu bekommen.';
  }

  @override
  String get groupMembersNeedUpdate => 'Einige Mitglieder nutzen eine ältere Kryfo-Version und müssen aktualisieren, um hier Nachrichten zu bekommen.';

  @override
  String get onboardingAlwaysOnNotice => 'Android braucht eine lautlose Benachrichtigung, die bleibt, damit Nachrichten ankommen, wenn Kryfo geschlossen ist.';

  @override
  String get toolsSendToAChat => 'An einen Chat senden';

  @override
  String get toolsOneFileAtATime => 'Eine Datei nach der anderen';

  @override
  String get toolsLockThisFile => 'Diese Datei verschließen';

  @override
  String get toolsLockThisFileLine => 'Kryfo kann sie mit einem Passwort verschließen, sodass nur jemand, der es kennt, sie öffnen kann.';

  @override
  String get toolsDropHere => 'Leg eine Datei hier ab, um sie in einem Werkzeug zu öffnen';

  @override
  String get toolsCopyPicture => 'Bild kopieren';

  @override
  String get toolsPictureCopied => 'Bild kopiert';

  @override
  String get toolsCouldNotCopy => 'Das Bild ließ sich nicht kopieren';

  @override
  String get cleanNotYetHere => 'Dieses Bild lässt sich hier noch nicht bereinigen';

  @override
  String get cleanNotYetHereLine => 'Ein kommendes Update bereinigt solche Bilder auch auf dem Computer. Dein Bild ist genau wie vorher.';

  @override
  String get deskLinkRowHint => 'Das Kryfo auf deinem Handy hier nutzen';

  @override
  String get deskLinkHead => 'Das Kryfo deines Handys hier nutzen';

  @override
  String get deskLinkLine => 'Dieser Computer zeigt dann die Chats und Kontakte auf deinem Handy und sendet als du.';

  @override
  String get deskLinkGoesTitle => 'Zuerst wird dieser Computer gelöscht';

  @override
  String get deskLinkGoesLine => 'Seine eigene Identität, seine Chats und seine Kontakte auf diesem Computer werden entfernt. Versteckte Chats, die Tarnung und Notiz an mich gehen auch. Dateien, die du in deinen eigenen Ordnern gespeichert hast, bleiben.';

  @override
  String get deskLinkBackupRow => 'Zuerst sichern';

  @override
  String get deskLinkBackupHint => 'Speichert die Chats dieses Computers in einer Datei, mit einer Passphrase aus 12 oder mehr Zeichen';

  @override
  String get deskLinkConfirmLine => 'Identität und Chats dieses Computers werden gelöscht. Dann öffnet sich Kryfo wieder mit dem Code zum Scannen.';

  @override
  String get deskLinkConfirmYes => 'Löschen und verknüpfen';

  @override
  String get deskLinkReplace => 'Identität dieses Computers ersetzen';

  @override
  String get deskLinkErasing => 'Dieser Computer wird gelöscht';

  @override
  String get deskLinkErasingLine => 'Kryfo öffnet sich gleich wieder mit dem Code zum Scannen.';

  @override
  String get deskLinkNotStarted => 'Die Verknüpfung konnte nicht starten. Versuche es später erneut.';

  @override
  String get settingsLinkedToYourPhone => 'Mit deinem Handy verknüpft';

  @override
  String get settingsLinkedPhoneHint => 'Backups und Einladungen bleiben auf dem Handy';

  @override
  String get settingsUnlinkComputer => 'Diesen Computer trennen';

  @override
  String get settingsUnlinkComputerTitle => 'Diesen Computer trennen?';

  @override
  String get settingsUnlinkComputerLine => 'Die Chats auf diesem Computer werden entfernt. Dein Handy behält alles.';

  @override
  String get metaReaderColourProfileName => 'Name des Farbprofils';

  @override
  String get cleanPixelMarksStay => 'Markierungen in den Pixeln selbst, etwa versteckte Wasserzeichen von Bildgeneratoren, und alles, was im Bild zu sehen ist, bleiben, wie sie sind.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '$language laden ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return '$language wird geladen…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Wartet auf WLAN, um $language zu laden';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Nachrichtenübersetzung für $language noch nicht verfügbar';
  }

  @override
  String get translateWaitsWifi => 'Wartet auf WLAN. Der Download startet von selbst, sobald dieses Handy im WLAN ist.';

  @override
  String get translateWaitsWifiDesk => 'Wartet auf WLAN. Der Download startet von selbst, sobald dieser Computer im WLAN ist.';

  @override
  String get translateWaitsWifiShort => 'Wartet auf WLAN';

  @override
  String get translateWaitingTor => 'Wartet auf Tor';

  @override
  String get translateStalled => 'Seit einer Minute kommt nichts an. Es wird weiter versucht.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Nachrichten werden auf diesem Handy übersetzt und verlassen es nie. Dafür braucht es die Sprachpakete $language und $other, zusammen etwa $size, einmal über Tor geladen.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Nachrichten werden auf diesem Computer übersetzt und verlassen ihn nie. Dafür braucht es die Sprachpakete $language und $other, zusammen etwa $size, einmal über Tor geladen.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Nachrichten werden auf diesem Handy übersetzt und verlassen es nie. Dafür braucht es die Sprachpakete $language und $other, zusammen etwa $size, einmal von unserem Server geladen.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Nachrichten werden auf diesem Computer übersetzt und verlassen ihn nie. Dafür braucht es die Sprachpakete $language und $other, zusammen etwa $size, einmal von unserem Server geladen.';
  }

  @override
  String get translateLanguagesHint => 'Jede wird einmal geladen und dann auf diesem Handy übersetzt';

  @override
  String get translateLanguagesHintDesk => 'Jede wird einmal geladen und dann auf diesem Computer übersetzt';

  @override
  String get translateSuggested => 'Vorgeschlagen';

  @override
  String get translateMoreLanguages => 'Weitere Sprachen';

  @override
  String get translateWaysBoth => 'Aus dem und ins Englische';

  @override
  String get translateWaysInto => 'Übersetzt nur ins Englische';

  @override
  String get translateWaysFrom => 'Übersetzt nur aus dem Englischen';

  @override
  String get translateGet => 'Laden';

  @override
  String get translateRemove => 'Entfernen';

  @override
  String translateRemoveTitle(Object language) {
    return '$language entfernen?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Das gibt $size frei. Damit gespeicherte Übersetzungen werden mit gelöscht. Du kannst es jederzeit wieder laden.';
  }

  @override
  String get translateResumeShort => 'Fortsetzen';

  @override
  String get translateTagApp => 'App-Sprache';

  @override
  String get translateTagRead => 'Liest du';

  @override
  String get chatInboxAnswerFromPhone => 'Antworte in diesem Chat von deinem Handy aus.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Wird gesendet, sobald dein Handy online ist.';

  @override
  String get chatInboxFilesFromPhone => 'Sende Dateien von deinem Handy aus.';

  @override
  String get devicesManyAnswersNotice => 'Prüfe deinen Computer';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name wollte mehr als $count Antworten in einer Stunde senden. Warst du das nicht, entferne das Gerät.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name wollte mehr als $count deiner Nachrichten in einer Stunde löschen. Warst du das nicht, entferne das Gerät.';
  }

  @override
  String get fileViewInKryfo => 'In Kryfo ansehen';

  @override
  String get fileOpenWith => 'Öffnen mit…';

  @override
  String get fileOpenWithNote => 'Die andere App kann diese Datei sehen. Bis dahin hält Kryfo sie verschlüsselt.';

  @override
  String get fileOtherAppKeepsCopy => 'Die andere App behält eine Kopie.';

  @override
  String fileFrom(String name) {
    return 'Von $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Zeilen',
      one: '$n Zeile',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Diese Datei ist kein Text. Du kannst sie speichern oder mit einer anderen App öffnen.';

  @override
  String fileShowsFirst(String size) {
    return 'Hier stehen die ersten $size. Speichere die Datei, um alles zu lesen.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Seiten',
      one: '$n Seite',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Seite $page';
  }

  @override
  String get fileSearchIn => 'In Datei suchen';

  @override
  String get fileSearchHint => 'Wörter in diesem PDF finden';

  @override
  String get fileCopyOutside => 'Eine Kopie wird außerhalb von Kryfo gespeichert.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Blätter',
      one: '$n Blatt',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Folien',
      one: '$n Folie',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'In dieser Datei suchen';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Zeilen',
      one: '$n Zeile',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Als Tabelle zeigen';

  @override
  String get fileShowText => 'Als Text zeigen';

  @override
  String fileTableRow(String n) {
    return 'Zeile $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Hier stehen die ersten $n Zeilen. Eine andere App kann alle öffnen.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Hier stehen die ersten $n Spalten. Eine andere App kann alle öffnen.';
  }

  @override
  String get filePictureNotHere => 'Kryfo kann dieses Bild hier nicht anzeigen. Du kannst es speichern oder mit einer anderen App öffnen.';

  @override
  String get fileSvgSimple => 'In einfacher Form gezeigt. Eine andere App zeigt jedes Detail.';

  @override
  String get fileZoomIn => 'Vergrößern';

  @override
  String get fileZoomOut => 'Verkleinern';

  @override
  String get filePdfLocked => 'Dieses PDF hat ein Passwort. Öffne es mit einer anderen App, um es zu lesen.';

  @override
  String get filePdfUnreadable => 'Kryfo kann dieses PDF nicht anzeigen. Du kannst es speichern oder mit einer anderen App öffnen.';

  @override
  String get soundOpenPlayer => 'Öffnet den Player';

  @override
  String get soundSpeed => 'Wiedergabetempo';

  @override
  String get soundClosePlayer => 'Player schließen';

  @override
  String get soundPlayingInKryfo => 'Läuft in Kryfo';

  @override
  String get soundBack15 => '15 Sekunden zurück';

  @override
  String get soundForward15 => '15 Sekunden vor';

  @override
  String get soundRepeat => 'Wiederholen';

  @override
  String get soundUpNext => 'Als Nächstes';

  @override
  String soundVoiceFrom(String name) {
    return 'Sprachnachricht von $name';
  }

  @override
  String get sendSheetTo => 'Senden an';

  @override
  String get sendSheetCleaned => 'Vor dem Senden bereinigt';

  @override
  String get sendSheetCleanedSome => 'Fotos und Videos werden bereinigt';

  @override
  String get sendSheetFiles => 'Dateien';

  @override
  String get sendSheetRecent => 'Zuletzt';

  @override
  String get sendSheetChoosePhotos => 'Fotos und Videos auswählen';

  @override
  String get sendSheetBrowseFiles => 'Alle Dateien auf diesem Handy durchsuchen';

  @override
  String get sendSheetNoRecent => 'Hier erscheinen Dateien, die du in deinen Chats sendest und bekommst.';

  @override
  String sendSheetChosen(String n) {
    return 'Ausgewählt, Nummer $n';
  }

  @override
  String get sendSheetAsFile => 'Als Datei senden';

  @override
  String get sendSheetAsFileLine => 'Originalqualität, ohne Komprimierung';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n senden',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Geteilt mit $name';
  }

  @override
  String sharedIn(String name) {
    return 'Geteilt in $name';
  }

  @override
  String get sharedTabMedia => 'Medien';

  @override
  String get sharedTabFiles => 'Dateien';

  @override
  String get sharedTabVoice => 'Sprache';

  @override
  String get sharedTabLinks => 'Links';

  @override
  String get sharedNoPhotos => 'Fotos aus diesem Chat erscheinen hier.';

  @override
  String get sharedNoFiles => 'Dateien aus diesem Chat erscheinen hier.';

  @override
  String get sharedNoVoice => 'Sprachnachrichten aus diesem Chat erscheinen hier.';

  @override
  String get sharedNoLinks => 'Links aus diesem Chat erscheinen hier.';

  @override
  String get sharedYourVoice => 'Deine Sprachnachricht';

  @override
  String get sharedOpensLink => 'Öffnet den Link in einer anderen App';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Wiedergabetempo $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at von $total';
  }

  @override
  String get chatReactHeart => 'Mit einem Herz reagieren';

  @override
  String get homeDraftLabel => 'Entwurf:';

  @override
  String homeDraftA11y(String text) {
    return 'Entwurf: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle ist frei, übernehmen';
  }

  @override
  String get notifRequestsChannel => 'Nachrichtenanfragen';

  @override
  String get notifRequestsChannelLine => 'Erste Nachrichten von Menschen, die du noch nicht hinzugefügt hast';

  @override
  String get notifRequestPopups => 'Pop-ups für Nachrichtenanfragen';

  @override
  String get notifRequestPopupsHint => 'An: Eine neue Anfrage erscheint mit Ton. Aus: Sie wartet leise in deinen Benachrichtigungen.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Chat öffnen';

  @override
  String bannerOpenWith(String name) {
    return 'Chat mit $name öffnen';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten',
      one: '$countString neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Ohne Ton senden';

  @override
  String get composerSendHoldHint => 'Gedrückt halten für mehr Optionen';

  @override
  String get homeGroupShotsLine => 'Nachricht';

  @override
  String get autoGetFilesWait => 'Dateien werden geladen, wenn du sie antippst.';

  @override
  String fileSetGetAll(String size) {
    return 'Alle laden · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return '$done von $total geladen';
  }

  @override
  String fileUntil(String date) {
    return 'bis $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n zum Senden',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Halte eine Datei gedrückt, um sie umzubenennen. Jede Datei wird vor dem Senden bereinigt.';

  @override
  String get trayHintSome => 'Halte eine Datei gedrückt, um sie umzubenennen. Fotos und Videos werden bereinigt. Andere Dateien gehen unverändert raus.';

  @override
  String get trayTimeSoon => 'Unter einer Minute über Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Etwa $n Min. über Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Unter einer Minute';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Etwa $n Min.';
  }

  @override
  String get torNeedsTrying => 'Braucht eine Tor-Verbindung, wird versucht…';

  @override
  String trayMost(String size) {
    return 'bis $size pro Datei';
  }

  @override
  String get trayRenameHint => 'Gedrückt halten zum Umbenennen';

  @override
  String get trayRenameTitle => 'Datei umbenennen';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Dateien nach Namen suchen';

  @override
  String get filesClearSearch => 'Suche leeren';

  @override
  String get filesAllTypes => 'Alle Arten';

  @override
  String get filesTypeTitle => 'Dateien dieser Art zeigen';

  @override
  String get filesTypeDocs => 'Dokumente';

  @override
  String get filesTypeCode => 'Code und Text';

  @override
  String get filesTypeAudio => 'Audio';

  @override
  String get filesTypeVideo => 'Videos';

  @override
  String get filesTypeArchives => 'Archive';

  @override
  String get filesTypeOther => 'Andere Dateien';

  @override
  String get filesFromAnyone => 'Von allen';

  @override
  String filesFrom(String name) {
    return 'Von: $name';
  }

  @override
  String get filesFromTitle => 'Dateien zeigen von';

  @override
  String get filesSomeone => 'Ein Mitglied';

  @override
  String get filesNewest => 'Neueste';

  @override
  String get filesOldest => 'Älteste';

  @override
  String get filesLargest => 'Größte';

  @override
  String get filesOrderTitle => 'Dateien sortieren nach';

  @override
  String get filesOnPhone => 'Auf diesem Gerät';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Dateien',
      one: '$n Datei',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Probier einen anderen Namen oder Filter.';

  @override
  String get filesOpen => 'Öffnen';

  @override
  String get filesShowInChat => 'Im Chat zeigen';

  @override
  String get spoilerLabel => 'Spoiler-Foto';

  @override
  String get spoilerTapToSee => 'Zum Ansehen tippen';

  @override
  String get selectStart => 'Auswählen';

  @override
  String get selectDone => 'Auswahl beenden';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Download entfernen';

  @override
  String get filesRemoveDownloadLine => 'Das gibt den Platz auf diesem Gerät frei. Die Nachricht bleibt. Die Datei lässt sich nicht erneut laden: Bitte darum, sie noch einmal zu senden, wenn du sie brauchst.';

  @override
  String get filesRemoveDownloadYes => 'Entfernen';

  @override
  String get fileNotHere => 'Von diesem Gerät entfernt';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Dateien verwerfen?',
      one: '1 Datei verwerfen?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Noch wurde nichts gesendet.';

  @override
  String get sendSheetDiscard => 'Verwerfen';

  @override
  String get sendSheetKeep => 'Behalten';

  @override
  String get fileDocUnreadable => 'Dieses Dokument lässt sich hier nicht anzeigen. Du kannst es speichern oder mit einer anderen App öffnen.';

  @override
  String get fileDocCut => 'Der Rest dieses Dokuments ist zu lang für diese Ansicht.';

  @override
  String get mediaProgressPreparingNow => 'Wird vorbereitet';

  @override
  String get mediaProgressFinishing => 'Wird abgeschlossen';

  @override
  String archiveMore(String n) {
    return '+ $n weitere';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size entpackt';
  }

  @override
  String get archiveProtected => 'Geschützt';

  @override
  String get settingsShareMenu => 'Chats im Teilen-Menü zeigen';

  @override
  String get settingsShareMenuHint => 'Deine neuesten Chats erscheinen mit Namen, wenn du aus einer anderen App teilst.';

  @override
  String get settingsShareMenuHintLocked => 'Deine neuesten Chats erscheinen nur mit Namen im Teilen-Menü anderer Apps, solange Kryfo entsperrt ist.';

  @override
  String get settingsShareMenuDisguised => 'Deine Chats bleiben aus dem Teilen-Menü, solange Kryfo ein anderes Symbol trägt.';

  @override
  String get connCheckTitle => 'Meine Verbindung prüfen';

  @override
  String get connCheckLine => 'Das ist alles, was geteilt würde: wie Tor hier rauskommt, wie lange es gedauert hat und was nicht durchkam. Keine IP-Adresse, kein Standort, keine Brückenzeilen, keine Gerätekennungen. Nichts verlässt das Gerät, bis du es kopierst oder sendest.';

  @override
  String get connCheckEnglish => 'Der Bericht ist auf Englisch, damit er überall gleich lesbar ist.';

  @override
  String get connCheckAgain => 'Erneut prüfen';

  @override
  String get connCheckSend => 'An Marios senden';

  @override
  String get storyRow => 'Erzähl deine Geschichte';

  @override
  String get storyHint => 'Warum du Kryfo nutzt, in deinen eigenen Worten. Geschichten werden nur mit deiner Zustimmung geteilt.';

  @override
  String get storyHintAnon => 'Warum du Kryfo nutzt, in deinen eigenen Worten. Du kannst anonym schreiben, und Geschichten werden nur mit deiner Zustimmung geteilt.';

  @override
  String get storyTemplate => 'Warum ich Kryfo nutze:\n\nWas bei mir gesperrt ist:\n\nRegion (optional):\n';

  @override
  String get chatFindingMessage => 'Nachricht wird gesucht';

  @override
  String get chatMessageGone => 'Diese Nachricht ist weg.';

  @override
  String get gifFavTab => 'Favoriten';

  @override
  String get gifFavAdd => 'Zu Favoriten hinzufügen';

  @override
  String get gifFavAdded => 'Zu Favoriten hinzugefügt';

  @override
  String get gifFavCouldNotAdd => 'Konnte nicht zu Favoriten hinzugefügt werden. Versuch es noch mal.';

  @override
  String get gifFavRemove => 'Aus Favoriten entfernen';

  @override
  String get gifFavRemoved => 'Aus Favoriten entfernt';

  @override
  String get gifFavEdit => 'Favoriten bearbeiten';

  @override
  String get gifFavEditTitle => 'Deine *Favoriten*';

  @override
  String get gifFavEditHint => 'Halten und ziehen zum Sortieren. Tippe auf das Kreuz zum Entfernen.';

  @override
  String get gifFavKept => 'Auf diesem Telefon gespeichert, verschlüsselt. Geht auch ohne GIF-Suche.';

  @override
  String get gifFavKeptDesk => 'Auf diesem Computer gespeichert, verschlüsselt. Geht auch ohne GIF-Suche.';

  @override
  String get gifFavEmptyTitle => 'Noch keine Favoriten';

  @override
  String get gifFavEmptyLine => 'Halte ein GIF in einem Chat oder unter GIFs, um es hier hinzuzufügen.';

  @override
  String get gifFavMoveEarlier => 'Nach vorne';

  @override
  String get gifFavMoveLater => 'Nach hinten';

  @override
  String gifFavTileA11y(String number) {
    return 'Lieblings-GIF $number';
  }

  @override
  String get groupPhotoRowHint => 'Alle in der Gruppe sehen es';

  @override
  String get groupPhotoYouChanged => 'Du hast das Gruppenfoto geändert';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name hat das Gruppenfoto geändert';
  }

  @override
  String get groupPhotoYouRemoved => 'Du hast das Gruppenfoto entfernt';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name hat das Gruppenfoto entfernt';
  }

  @override
  String get docTraceNames => 'Autorennamen';

  @override
  String get docTraceDates => 'Datumsangaben';

  @override
  String get docTraceApp => 'App- und Gerätenamen';

  @override
  String get docTraceHistory => 'Bearbeitungsverlauf';

  @override
  String get docTracePaths => 'Ordnerpfade';

  @override
  String get docTracePreview => 'Vorschaubild';

  @override
  String get docTraceTags => 'Songangaben';

  @override
  String get docTracePhotoDetails => 'Fotoangaben';

  @override
  String get docTraceOther => 'weitere versteckte Angaben';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Vor dem Senden bereinigt: $list';
  }

  @override
  String get docSendAsItIsTitle => 'So senden, wie sie ist?';

  @override
  String get docCantCleanLine => 'Kryfo kann diese Datei nicht bereinigen. Sie geht genau so raus, wie sie ist.';

  @override
  String get docCantCleanLocked => 'Sie ist mit einem Passwort geschützt, daher kann Kryfo sie nicht bereinigen. Sie geht genau so raus, wie sie ist.';

  @override
  String get docCantCleanSigned => 'Sie ist signiert, und das Bereinigen würde die Signatur brechen. Sie geht genau so raus, wie sie ist.';

  @override
  String get docCantCleanPhoto => 'Kryfo kann dieses Foto nicht bereinigen. Es geht genau so raus, wie es ist.';

  @override
  String get docSendAsItIs => 'So senden';

  @override
  String get deskBarMinimize => 'Minimieren';

  @override
  String get deskBarMaximize => 'Maximieren';

  @override
  String get deskBarRestore => 'Verkleinern';

  @override
  String get appearanceSystemBar => 'Titelleiste des Systems verwenden';

  @override
  String get appearanceSystemBarHint => 'Gilt ab dem nächsten Start von Kryfo';

  @override
  String get reactHeart => 'Herz';

  @override
  String get reactThumbsUp => 'Daumen hoch';

  @override
  String get reactLaughing => 'Lachen';

  @override
  String get reactSurprised => 'Staunen';

  @override
  String get reactSad => 'Traurig';

  @override
  String get reactFire => 'Feuer';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, deine';
  }

  @override
  String get reactHoldHint => 'Großen Effekt abspielen';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, auch deine. Tippen zum Zurücknehmen';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Tippen, um deine dazuzugeben';
  }

  @override
  String get fmtBarLabel => 'Formatierung';

  @override
  String get fmtBold => 'Fett';

  @override
  String get fmtItalic => 'Kursiv';

  @override
  String get fmtUnderline => 'Unterstrichen';

  @override
  String get fmtStrike => 'Durchgestrichen';

  @override
  String get fmtCode => 'Code';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Link';

  @override
  String get fmtQuote => 'Zitat';

  @override
  String get fmtList => 'Liste';

  @override
  String get fmtLinkHint => 'Link einfügen oder eingeben';

  @override
  String get fmtLinkAdd => 'Link hinzufügen';

  @override
  String get fmtLinkCancel => 'Wörter so lassen';

  @override
  String get fmtLinkSheetTitle => 'Diesen Link öffnen?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'Der Text sagt „$words“. Hierhin führt er wirklich:';
  }

  @override
  String get fmtLinkOpen => 'Öffnen';

  @override
  String get fmtLinkCopy => 'Adresse kopieren';

  @override
  String get fmtLinkCopied => 'Adresse kopiert';

  @override
  String get fmtSpoilerHidden => 'Verborgene Wörter, zum Zeigen tippen';

  @override
  String get fmtCodeLabel => 'Code';

  @override
  String get fmtCopy => 'Kopieren';

  @override
  String get fmtCopied => 'Kopiert';

  @override
  String get fmtCopyCode => 'Code kopieren';

  @override
  String get reactHoldPill => '❤️ 🔥 😂 oder Fokia gedrückt halten für den großen Effekt';

  @override
  String get fmtTipLead => 'Text auswählen zum Formatieren, oder eingeben';

  @override
  String get fmtTipSamples => '**fett** _kursiv_ ||Spoiler||';

  @override
  String get backupTipPill => 'Mach ab und zu ein Backup, falls mal etwas passiert';

  @override
  String get linkCheckPillChecking => 'Verknüpfung wird geprüft…';

  @override
  String get linkCheckPillRetrying => 'Prüfung nicht möglich, neuer Versuch';

  @override
  String get sendSheetOpenInGallery => 'In der Galerie öffnen';

  @override
  String get pickNotOnPhone => 'Kein Foto angekommen. Wenn es nur in der Cloud ist, öffne es zuerst in Google Fotos.';

  @override
  String get settingsBlockAi => 'KI und Screenshots blockieren';

  @override
  String get settingsBlockAiLine => 'Verhindert Screenshots und hindert Gemini und andere Assistenten daran, Kryfo zu lesen.';

  @override
  String get settingsBlockAiLineDesk => 'Verhindert Screenshots und Bildschirmaufnahmen des Kryfo-Fensters und hält es aus Windows Recall heraus.';

  @override
  String get shareOfflineRow => 'Kryfo offline teilen';

  @override
  String get shareOfflineRowHint => 'Kein Internet nötig';

  @override
  String get shareNoKryfoYet => 'Noch kein Kryfo?';

  @override
  String get shareGiveOffline => 'Gib es offline weiter, von Handy zu Handy';

  @override
  String get sharePickTitle => 'Kryfo teilen';

  @override
  String get sharePickHead => 'Kein Internet?\n*Gib es weiter.*';

  @override
  String get sharePickLine => 'Gib Kryfo jemandem neben dir. Kein App-Store, kein Internet, niemand dazwischen.';

  @override
  String get shareHow => 'Wie';

  @override
  String get sharePhoneToPhone => 'Von Handy zu Handy';

  @override
  String get shareBest => 'Am besten';

  @override
  String get sharePhoneHint => 'Dein Handy macht ein kleines Wi-Fi. Sie scannen und laden herunter.';

  @override
  String get sharePhoneHintOwn => 'Schalte deinen Hotspot ein. Sie scannen und laden herunter.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth oder eine andere App';

  @override
  String get shareUsb => 'Auf USB-Stick oder SD-Karte speichern';

  @override
  String get shareUsbHint => 'Für jemanden, den du später triffst';

  @override
  String get shareYourWords => 'Die 4 Wörter deines Kryfo';

  @override
  String get shareTheirsShowSame => 'Ihr Kryfo zeigt dieselben 4 Wörter, sobald es installiert ist.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · für Android-Handys. iPhones installieren nur aus dem App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Schritt 1 von 2 · ihr Handy';

  @override
  String get shareMakingWifi => 'Kleines Wi-Fi wird erstellt';

  @override
  String get shareMakingWifiLine => 'Nur für dieses Handy und ihres. Ein paar Sekunden.';

  @override
  String get shareScanToJoin => 'Scannen, um meinem Wi-Fi beizutreten';

  @override
  String get shareQrJoinLabel => 'QR-Code zum Beitreten des Wi-Fi';

  @override
  String get shareNetwork => 'Netzwerk';

  @override
  String get sharePassword => 'Passwort';

  @override
  String get shareOnlyTheseTwo => 'Nur für dieses Handy und ihres. Es ist nicht mit dem Internet verbunden.';

  @override
  String get shareLeftWifi => 'Dein Handy hat dafür sein eigenes Wi-Fi verlassen. Kryfo nutzt mobile Daten, bis du das Teilen beendest.';

  @override
  String get shareTheyreConnected => 'Sie sind verbunden';

  @override
  String get shareStepOneHotspot => 'Schritt 1 von 2 · dein Hotspot';

  @override
  String get shareTurnOnHotspot => 'Schalte deinen Hotspot ein';

  @override
  String get shareOwnLine => 'Auf dieser Android-Version kann Kryfo das Wi-Fi nicht selbst erstellen. Es ist ein Schalter in den Einstellungen.';

  @override
  String get shareOpenHotspotSettings => 'Hotspot-Einstellungen öffnen';

  @override
  String get shareOwnStep2 => 'Wi-Fi-Hotspot einschalten';

  @override
  String get shareOwnStep3 => 'Zurück zu Kryfo';

  @override
  String get shareHotspotOn => 'Dein Hotspot ist an';

  @override
  String get shareWaitingHotspot => 'Warte auf deinen Hotspot';

  @override
  String get shareOwnJoinLine => 'Sie treten über ihre Wi-Fi-Einstellungen bei, mit dem Namen und Passwort aus deinen Einstellungen. Sind deine mobilen Daten an, können sie sie nutzen, solange sie verbunden sind.';

  @override
  String get shareStepTwo => 'Schritt 2 von 2 · ihre Kamera';

  @override
  String get shareScanToDownload => 'Zum Herunterladen scannen';

  @override
  String get shareQrPageLabel => 'QR-Code zum Herunterladen von Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Oder öffne $link';
  }

  @override
  String get shareWhileOpen => 'Dieser Code gilt, solange dieser Bildschirm offen ist.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads fertig',
      one: 'Download fertig',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Lädt herunter · $doneString von $totalString MB';
  }

  @override
  String get shareReadyNext => 'Bereit für die nächste Person';

  @override
  String get shareWaitingThem => 'Warte auf sie';

  @override
  String get shareTheirsWillShow => 'Ihr Kryfo zeigt';

  @override
  String get shareCheckTogether => 'Gemeinsam prüfen';

  @override
  String get shareKeepOpen => 'Lass diesen Bildschirm offen, bis sie fertig sind.';

  @override
  String get shareStop => 'Teilen beenden';

  @override
  String get shareCheckTitle => 'Die 4 Wörter prüfen';

  @override
  String get shareSameWords => 'Dieselben *4 Wörter?*';

  @override
  String get shareSameOk => 'Die 4 Wörter helfen dir, eine Verwechslung zu erkennen. Um sicherzugehen, dass die Kopie echt ist, teile sie über dein eigenes Wi-Fi oder per Kabel.';

  @override
  String get shareSameBad => 'Andere Wörter: Sag ihnen, dass sie sie nicht nutzen und löschen sollen.';

  @override
  String get shareBackToSharing => 'Zurück zum Teilen';

  @override
  String get shareDoneHead => 'Kryfo *weitergegeben*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen haben es von dir bekommen.',
      one: '1 Person hat es von dir bekommen.',
    );
    return '$_temp0 Bitte sie, die 4 Wörter zu prüfen, bevor sie es nutzen.';
  }

  @override
  String get shareDoneOwn => 'Teilen ist aus. Dein Hotspot ist noch an, schalte ihn aus, wenn du fertig bist.';

  @override
  String get shareNothingKept => 'Nichts darüber, wer heruntergeladen hat, wird gespeichert.';

  @override
  String get shareWifiOffKept => 'Das kleine Wi-Fi ist wieder aus. Nichts darüber, wer heruntergeladen hat, wird gespeichert.';

  @override
  String shareCheckVersionLine(String version) {
    return 'Bei ihnen sollte auch Kryfo $version stehen. Eine ältere Version? Bitte sie, sie zu löschen.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Diese Kopie ist Kryfo $version. Auf dem Bildschirm deines Freundes sollte dieselbe Version stehen.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Das ist Kryfo $version. Beim ersten Öffnen zeigt es dieselbe Version.';
  }

  @override
  String get sharePageAfter => 'Lösche nach der Installation die heruntergeladene Datei und entferne dieses Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Noch nicht mit der offiziellen Version abgeglichen. Kryfo prüft es, sobald Tor verbunden ist.';

  @override
  String get shareDeskOwnOther => 'Passt nicht zur offiziellen Version, daher gibt Kryfo ihn nicht weiter.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo gibt nur Installer weiter, die es geprüft hat';

  @override
  String get shareWifiOffKryfoKept => 'Das kleine Wi-Fi ist wieder aus. Kryfo speichert nichts darüber, wer heruntergeladen hat.';

  @override
  String get shareShowMyQr => 'Meinen QR zeigen, um mich hinzuzufügen';

  @override
  String get shareStopped => 'Teilen beendet';

  @override
  String get shareStoppedZero => 'Diesmal hat niemand heruntergeladen. Das kleine Wi-Fi ist wieder aus.';

  @override
  String get shareStoppedZeroOwn => 'Diesmal hat niemand heruntergeladen. Dein Hotspot ist noch an, schalte ihn in den Einstellungen aus, wann du willst.';

  @override
  String get shareStoppedLeft => 'Du hast den Teilen-Bildschirm verlassen, also hat Kryfo das Teilen beendet. Ein laufender Download hatte noch 2 Minuten.';

  @override
  String get shareStoppedLock => 'Kryfo wurde gesperrt, also wurde das Teilen beendet. Ein laufender Download hatte noch 2 Minuten.';

  @override
  String get shareStoppedGuess => 'Jemand hat zu viele falsche Links probiert, also hat Kryfo sicherheitshalber gestoppt. Starte neu für einen neuen Code.';

  @override
  String get shareStartAgain => 'Neu starten';

  @override
  String get shareFailedHead => 'Dein Handy hat das Wi-Fi nicht gestartet';

  @override
  String get shareFailedLine => 'Das passiert, wenn dein Hotspot oder eine andere Wi-Fi-Freigabe schon an ist. Schalte sie aus und versuch es noch einmal.';

  @override
  String get shareFileInstead => 'Stattdessen die App-Datei senden';

  @override
  String shareSignedSize(String size) {
    return '$size · von Kryfo signiert';
  }

  @override
  String get shareFileLine => 'Quick Share und Bluetooth gehen ohne Internet. Prüft nach der Installation gemeinsam die 4 Wörter.';

  @override
  String get shareChooseApp => 'App wählen';

  @override
  String get shareUsbLine => 'Steck den Stick oder die Karte ein und wähl sie aus. Kryfo speichert die App-Datei und eine kurze Notiz mit den 4 Wörtern.';

  @override
  String get shareUsbNoteHint => 'Die 4 Wörter und wie man sie prüft';

  @override
  String get shareChooseWhere => 'Ort wählen';

  @override
  String get shareUsbPlace => 'den Stick oder die Karte';

  @override
  String get shareSaveToUsb => 'Auf USB speichern';

  @override
  String shareCopyingTo(String place) {
    return 'Kryfo wird auf $place kopiert';
  }

  @override
  String get shareKeepPlugged => 'Lass ihn eingesteckt, bis es fertig ist.';

  @override
  String shareSavedTo(String place) {
    return 'Gespeichert auf *$place*';
  }

  @override
  String get shareSavedLater => 'Wer es später bekommt: App installieren und prüfen, ob die 4 Wörter zur Notiz passen.';

  @override
  String shareNoSpace(String place) {
    return 'Nicht genug Platz auf $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo braucht dort $need. $free sind frei.';
  }

  @override
  String get shareSaveFailed => 'Kryfo konnte dort nicht speichern';

  @override
  String get shareSaveFailedLine => 'Vielleicht wurde der Stick oder die Karte entfernt. Versuch es noch einmal oder wähl einen anderen Ort.';

  @override
  String get shareChooseAnother => 'Anderen Ort wählen';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version für Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Installiere $file und öffne es. Kryfo zeigt beim ersten Öffnen 4 Wörter. Es müssen diese sein:';
  }

  @override
  String get shareNoteSame => 'Jede Kopie von F-Droid, GitHub und kryfo.app zeigt dieselben Wörter. Andere Wörter? Nicht nutzen. Löschen.';

  @override
  String shareWordsSaid(String words) {
    return 'Die 4 Wörter: $words';
  }

  @override
  String get sharePageFriend => 'Jemand teilt Kryfo mit dir. Kein Internet nötig.';

  @override
  String sharePageDownload(String size) {
    return 'Kryfo herunterladen · $size';
  }

  @override
  String get sharePageForAndroid => 'Für Android-Handys';

  @override
  String get sharePageForAndroidNewer => 'Für Android-Handys. Diese Datei ist für neuere Handys. Sagt ein älteres Handy „App nicht installiert“, hol dir Kryfo später von kryfo.app oder F-Droid.';

  @override
  String get sharePageThen => 'Danach';

  @override
  String get sharePageStep1 => 'Wenn dein Browser fragt, tippe auf Behalten';

  @override
  String get sharePageStep2 => 'Öffne die Datei und erlaube Installationen aus diesem Browser';

  @override
  String get sharePageStep3 => 'Öffne Kryfo und prüfe die 4 Wörter mit der Person, die teilt';

  @override
  String get sharePageWordsLabel => 'Das Kryfo der Person, die teilt, zeigt diese 4 Wörter';

  @override
  String get sharePageWordsLine => 'Kryfo zeigt sie, wenn du es zum ersten Mal öffnest. Andere Wörter? Nicht nutzen. Löschen.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Hast du AppVerifier? Der Fingerabdruck beginnt mit $start und endet mit $end.';
  }

  @override
  String get sharePageIosA => 'Diese Seite hat Kryfo für Android-Handys.';

  @override
  String get sharePageIosB => 'iPhones können Apps nur aus dem App Store installieren.';

  @override
  String get shareRxIsReal => 'Ist das das echte Kryfo?';

  @override
  String get shareRxCompare => 'Vergleicht diese *4 Wörter*';

  @override
  String get shareRxLine => 'Die Person, die geteilt hat, sieht dieselben 4 Wörter. Sie helfen dir, eine Verwechslung zu erkennen. Um sicherzugehen, dass die Kopie echt ist, hol sie über das eigene Wi-Fi der Person oder per Kabel.';

  @override
  String get shareRxSigned => 'Dieselben Wörter auf jeder Android-Kopie von F-Droid, GitHub und kryfo.app';

  @override
  String get shareRxDifferent => 'Andere Wörter? Nicht nutzen. Löschen und Kryfo neu holen.';

  @override
  String get shareRxTheyDont => 'Stimmen nicht';

  @override
  String get shareRxTheyMatch => 'Stimmen überein';

  @override
  String get shareRxWelcome => 'Willkommen bei *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Die Wörter stimmen überein. Richten wir es ein.';

  @override
  String get shareRxSetUp => 'Kryfo einrichten';

  @override
  String get shareGiveOfflinePc => 'Gib es ihnen offline, von diesem Computer';

  @override
  String get shareKryfoWindows => 'Kryfo für Windows';

  @override
  String get shareKryfoLinux => 'Kryfo für Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo für Android-Handys';

  @override
  String get shareDeskPickLine => 'Gib Kryfo Leuten in deiner Nähe, direkt von diesem Computer. Kein App-Store, niemand dazwischen.';

  @override
  String get shareDeskSmallWifi => 'Kleines Wi-Fi erstellen';

  @override
  String get shareDeskSmallHintWin => 'Nur für diesen Computer und ihres, der sicherste Weg an öffentlichen Orten. Wenn Windows es nicht schafft, öffnen wir die Hotspot-Einstellungen.';

  @override
  String get shareDeskSmallHintLinux => 'Nur für diesen Computer und ihres, der sicherste Weg an öffentlichen Orten.';

  @override
  String get shareDeskLan => 'In diesem Wi-Fi oder Netzwerk';

  @override
  String get shareDeskLanHint => 'Für andere Computer. Sie öffnen einen Link und laden herunter.';

  @override
  String get shareDeskLanPhones => 'Android-Handys bekommen es über ein kleines Wi-Fi oder einen USB-Stick, damit niemand in diesem Netzwerk die Datei austauschen kann.';

  @override
  String get shareDeskLanPhonesUsb => 'Android-Handys bekommen es über einen USB-Stick, damit niemand in diesem Netzwerk die Datei austauschen kann.';

  @override
  String get sharePageAndroidLan => 'Dieser Computer gibt Kryfo für Android nur über sein eigenes Wi-Fi oder einen USB-Stick weiter, damit niemand in einem geteilten Netzwerk die Datei austauschen kann. Bitte deinen Freund um eins davon.';

  @override
  String get shareDeskReplaceHead => 'Dateien mit gleichem Namen ersetzen?';

  @override
  String get shareDeskReplaceLine => 'In diesem Ordner gibt es schon Dateien mit diesen Namen. Die Kopien von Kryfo kommen an ihre Stelle.';

  @override
  String get shareDeskReplace => 'Ersetzen';

  @override
  String get shareDeskUsb => 'Auf USB-Stick oder in Ordner speichern';

  @override
  String get shareDeskWhat => 'Was dieser Computer teilt';

  @override
  String get shareDeskReady => 'Bereit';

  @override
  String get shareDeskNoCopy => 'Noch keine Kopie des Installers auf diesem Computer';

  @override
  String get shareDeskAndroidRow => 'Android-Handys';

  @override
  String get shareDeskAndroidGet => 'Noch nicht auf diesem Computer. Hol es einmal, über Tor.';

  @override
  String get shareDeskMakingLine => 'Nur für diesen Computer und ihr Handy. Ein paar Sekunden.';

  @override
  String get shareDeskOnlyTwo => 'Nur für diesen Computer und ihr Handy. Es ist nicht mit dem Internet verbunden.';

  @override
  String get shareDeskOnlineLine => 'Nur für diesen Computer und ihr Handy. Solange sie verbunden sind, können sie das Internet dieses Computers nutzen.';

  @override
  String get shareDeskLeftWifi => 'Dieser Computer hat dafür sein eigenes Wi-Fi verlassen. Er verbindet sich wieder, wenn du das Teilen beendest.';

  @override
  String get shareDeskStepWin => 'Schritt 1 von 2 · Windows-Hotspot';

  @override
  String get shareDeskTurnOnWin => 'Schalte in Windows den mobilen Hotspot ein';

  @override
  String get shareDeskWinLine => 'Das Wi-Fi dieses Computers kann keins für Kryfo erstellen. Windows kann es, mit einem Schalter.';

  @override
  String get shareDeskWinStep2 => 'Mobilen Hotspot einschalten';

  @override
  String get shareDeskWinOn => 'Mobiler Hotspot ist an';

  @override
  String get shareDeskWinWaiting => 'Warte auf den mobilen Hotspot';

  @override
  String get shareDeskWinJoin => 'Sie verbinden sich mit dem Namen und Passwort, die Windows dort zeigt. Ist dieser Computer online, können sie dabei sein Internet nutzen.';

  @override
  String get shareDeskOnWifi => 'In diesem Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows fragt, ob Kryfo dieses Netzwerk erreichen darf. Wähle private Netzwerke.';

  @override
  String get shareDeskOnlyNetwork => 'Nur in diesem Netzwerk. Aus dem Internet nicht erreichbar.';

  @override
  String get shareDeskOnlySmall => 'Nur in diesem kleinen Wi-Fi.';

  @override
  String get shareDeskNewLink => 'Der Link ist jedes Mal neu, wenn du das hier öffnest.';

  @override
  String get shareDeskPublicHint => 'Im Café oder einem anderen öffentlichen Wi-Fi erstelle lieber ein kleines Wi-Fi oder nimm einen USB-Stick.';

  @override
  String get shareDeskPublicHintUsb => 'Im Café oder einem anderen öffentlichen Wi-Fi nimm lieber einen USB-Stick.';

  @override
  String get shareDeskCanGet => 'Was sie bekommen · prüft die 4 Wörter';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command beginnt mit $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Dieselben Wörter auf jeder Android-Kopie von F-Droid, GitHub und kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Handys, die den Link öffnen, sehen „Dieser Computer hat nur $name“.';
  }

  @override
  String get shareDeskKeepOpen => 'Lass dieses Fenster offen, bis sie fertig sind.';

  @override
  String get shareDeskBlockedHead => 'Das andere Gerät erreicht diesen Computer nicht';

  @override
  String get shareDeskBlockedWin => 'Prüft, ob ihr im selben Wi-Fi seid. Wenn Windows nach Kryfo gefragt hat, erlaube es für private Netzwerke.';

  @override
  String get shareDeskBlockedLinux => 'Eine Firewall auf diesem Computer blockiert Kryfo vielleicht. Erlaube es, oder nimm einen USB-Stick.';

  @override
  String get shareDeskUseUsb => 'Lieber einen USB-Stick nehmen';

  @override
  String get shareDeskUseUsbShort => 'USB-Stick nehmen';

  @override
  String get shareDeskPublicHead => 'In diesem Netzwerk kann nicht geteilt werden';

  @override
  String get shareDeskPublicLine => 'Hier ist dieser Computer aus dem Internet erreichbar, deshalb öffnet Kryfo hier keine Seite. Erstelle lieber ein kleines Wi-Fi oder nimm einen USB-Stick.';

  @override
  String get shareDeskPublicLineUsb => 'Hier ist dieser Computer aus dem Internet erreichbar, deshalb öffnet Kryfo hier keine Seite. Nimm lieber einen USB-Stick.';

  @override
  String get shareDeskOfflineHead => 'Dieser Computer ist in keinem Netzwerk';

  @override
  String get shareDeskOfflineLine => 'Verbinde dich mit einem Wi-Fi, erstelle ein kleines Wi-Fi oder nimm einen USB-Stick.';

  @override
  String get shareDeskOfflineLineUsb => 'Verbinde dich mit einem Wi-Fi oder Netzwerk, oder nimm einen USB-Stick.';

  @override
  String get shareDeskFailedHead => 'Dieser Computer hat das Wi-Fi nicht gestartet';

  @override
  String get shareDeskFailedLine => 'Sein Wi-Fi ist vielleicht belegt oder aus. Versuch es noch mal, oder teile lieber in diesem Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'Kryfo konnte seine Seite nicht öffnen';

  @override
  String get shareDeskNoPageLine => 'Versuch es noch mal. Passiert es wieder, nimm einen USB-Stick.';

  @override
  String get shareDeskPageOff => 'Die Seite ist aus und ihr Port geschlossen.';

  @override
  String get shareDeskWinOffLine => 'Die Seite von Kryfo ist aus. Schalte den mobilen Hotspot in den Windows-Einstellungen aus, wenn du fertig bist.';

  @override
  String get shareDeskStoppedZero => 'Diesmal hat niemand heruntergeladen. Die Seite ist aus und ihr Port geschlossen.';

  @override
  String get shareDeskUsbLine => 'Wähle, was gespeichert wird, dann den Stick oder Ordner. Eine kurze Notiz mit den 4 Wörtern kommt dazu.';

  @override
  String get shareDeskNoteHint => 'Die 4 Wörter und die Hash-Befehle';

  @override
  String get shareDeskTotal => 'Gesamt';

  @override
  String get shareDeskChooseFolder => 'Ordner wählen';

  @override
  String get shareDeskOpenFolder => 'Ordner öffnen';

  @override
  String get shareDeskSavedLater => 'Wer es später bekommt: vor dem Starten die 4 Wörter oder den Hash der Datei mit der Notiz vergleichen.';

  @override
  String get shareDeskSpaceFewer => 'Nimm ein Häkchen weg oder wähle einen anderen Ort.';

  @override
  String get shareDeskSpaceOther => 'Wähle einen anderen Ort.';

  @override
  String get shareDeskPickFewer => 'Weniger Dateien wählen';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, offline weitergegeben';
  }

  @override
  String get shareDeskNoteCheck => 'Prüfe eine Datei, bevor du sie startest oder installierst. Der SHA-256-Hash einer Computer-Datei beginnt mit denselben Zeichen wie unten. Eine Android-Datei zeigt ihre 4 Wörter, wenn Kryfo zum ersten Mal öffnet.';

  @override
  String get shareDeskNoCopyHead => 'Dieser Computer hat noch keine Kopie seines Installers';

  @override
  String get shareDeskNoCopyWin => 'Kryfo behält eine, wenn es mit der Setup-Datei installiert wird. Zip- und ältere Installationen haben keine.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo behält eine, wenn install.sh die tar.gz bekommt, aus der es kam.';

  @override
  String get shareDeskStillAndroid => 'Er kann trotzdem Kryfo für Android-Handys weitergeben.';

  @override
  String get shareDeskGetAndroidLine => 'Er kann Kryfo für Android-Handys weitergeben, sobald du es geholt hast, über Tor.';

  @override
  String get shareDeskGetAndroid => 'Android-Version holen';

  @override
  String get shareDeskOtherTitle => 'Die anderen Versionen holen';

  @override
  String get shareDeskOtherHead => 'Hol sie *über Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Hole sie *über Tor*';

  @override
  String get shareDeskOtherLine => 'Von Kryfos Release-Seite. Jede Datei wird mit Kryfos Prüfsummen und Signaturschlüssel geprüft, bevor sie behalten wird.';

  @override
  String get shareDeskOtherKeep => 'Du kannst Kryfo währenddessen weiter benutzen.';

  @override
  String get shareDeskOtherTor => 'Nur die Dateien dieser Kryfo-Version. Nichts startet von selbst.';

  @override
  String shareDeskAlready(String size) {
    return 'Schon auf diesem Computer · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · die meisten Handys';

  @override
  String get shareDeskAndroidOlder => 'Android · ältere Handys';

  @override
  String get shareDeskMostHint => 'Die kleinere Datei, für die meisten Handys';

  @override
  String get shareDeskChecked => 'Geprüft';

  @override
  String get shareDeskNext => 'Als Nächstes';

  @override
  String get shareDeskNotKept => 'Nicht behalten';

  @override
  String get shareDeskConnecting => 'Verbinde über Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done von $total';
  }

  @override
  String get shareDeskFetchSig => 'Nicht von Kryfo signiert, deshalb gelöscht';

  @override
  String get shareDeskFetchHash => 'Passte nicht zu Kryfos Prüfsummen, deshalb gelöscht';

  @override
  String get shareDeskFetchSpace => 'Nicht genug Platz auf diesem Computer';

  @override
  String get shareDeskFetchNet => 'Die Verbindung ist abgebrochen. Versuch es noch mal, es geht dort weiter, wo es stand.';

  @override
  String get shareDeskStoppedGetting => 'Angehalten. Versuch es noch mal, es geht dort weiter, wo es stand.';

  @override
  String get shareDeskGetThem => 'Holen';

  @override
  String get shareDeskStopGetting => 'Holen beenden';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return '$name herunterladen · $size';
  }

  @override
  String get sharePageAlsoHere => 'Auch hier:';

  @override
  String get sharePageBeforeRun => 'Bevor du sie startest';

  @override
  String get sharePageCheckPs => 'Prüfe die Datei in PowerShell:';

  @override
  String get sharePageCheckTerm => 'Prüfe die Datei in einem Terminal:';

  @override
  String sharePageHashStarts(String hex) {
    return 'Der Hash beginnt mit $hex. Der Bildschirm deines Freundes zeigt dasselbe, mit diesen 4 Wörtern:';
  }

  @override
  String get sharePageSmartScreen => 'Windows sagt vielleicht, dass es deinen PC geschützt hat. Wähle „Weitere Informationen“, dann „Trotzdem ausführen“.';

  @override
  String get sharePageDiffStart => 'Anderer Anfang? Nicht starten. Lösch sie.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Dieser Computer hat nur $name.';
  }

  @override
  String get sharePageAskAndroid => 'Bitte deinen Freund, zuerst die Android-Version zu holen oder dir die App-Datei anders zu schicken.';

  @override
  String get shareRxBadHead => 'Nutze diese Kopie nicht';

  @override
  String get shareRxBadLine => 'Lösch sie jetzt. Hol dir Kryfo dann von kryfo.app, F-Droid oder jemandem, dem du vertraust.';

  @override
  String get shareRxDelete => 'Diese App löschen';

  @override
  String get shareRxCompareAgain => 'Noch mal vergleichen';

  @override
  String get shareRxRedHead => 'Diese Kopie ist nicht von Kryfo signiert';

  @override
  String get shareRxRedLine => 'Ihre 4 Wörter sind nicht die von Kryfo. Nicht nutzen. Löschen und Kryfo neu holen.';

  @override
  String shareRxRedCard(String words) {
    return 'Die Wörter von Kryfo sind $words, auf jeder Kopie von F-Droid, GitHub und kryfo.app.';
  }

  @override
  String get shareAppFile => 'App-Datei senden';

  @override
  String get shareWordsAskLine => 'Bitte sie, die 4 Wörter vorzulesen, die ihr Kryfo zeigt. Das hier sind deine.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Fotos gespeichert',
      one: '$n Foto gespeichert',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Videos gespeichert',
      one: '$n Video gespeichert',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n Fotos und Videos gespeichert',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$saved von $total gespeichert. Öffne die anderen in der Ansicht, um sie zu speichern.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'etwa $size';
  }

  @override
  String get voiceHowTitle => 'So funktioniert es';

  @override
  String get voiceHowWhat => 'Sprachnachrichten werden zu Text, den du direkt darunter lesen kannst.';

  @override
  String get voiceHowHere => 'Alles läuft auf diesem Handy, auch ohne Internet. Nichts, was du hörst, wird irgendwohin gesendet.';

  @override
  String get voiceHowHereDesk => 'Alles läuft auf diesem Computer, auch ohne Internet. Nichts, was du hörst, wird irgendwohin gesendet.';

  @override
  String voiceHowSize(String size) {
    return 'Das Sprachmodell Whisper ist etwa $size groß. Dadurch versteht es viele Sprachen ohne Internet. Es wird einmal geladen, nur über WLAN, außer du änderst das.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Zum Löschen tippe auf den Papierkorb neben $model. Schon erstellte Transkripte bleiben.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n neue Nachrichten',
      one: '$n neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m neue Nachrichten in $c Chats',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Wenn ich das Fenster schließe';

  @override
  String get desktopCloseKeep => 'Weiterlaufen';

  @override
  String get desktopCloseQuit => 'Kryfo beenden';

  @override
  String get desktopCloseKeepLine => 'Kryfo bleibt im Infobereich und Nachrichten kommen weiter an.';

  @override
  String get desktopCloseQuitLine => 'Kryfo wird beendet. Nachrichten kommen an, wenn du es wieder öffnest.';

  @override
  String get desktopStartRowWindows => 'Kryfo mit Windows starten';

  @override
  String get shareInChat => 'In einem Kryfo-Chat senden';

  @override
  String get shareInChatHint => 'An einen Kontakt mit dem neuesten Kryfo, der es weitergeben kann';

  @override
  String get shareChatLimit => 'Dateien enden bei 50 MB. Nur Kryfos eigene App-Datei darf größer sein.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version für Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo für Android';

  @override
  String get shareChatNeedsLatest => 'Braucht das neueste Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name braucht dafür das neueste Kryfo. Nach dem Update versuch es noch einmal.';
  }

  @override
  String get shareChatUnknown => 'Kryfo sieht die Version, sobald sie dir schreiben';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo sieht, welche Version $name hat, sobald sie dir schreiben. Dann versuch es noch einmal.';
  }

  @override
  String get shareChatCantTake => 'Ihr Kryfo kann keine App-Dateien annehmen';

  @override
  String get shareChatOnPhone => 'Öffne sie auf deinem Handy';

  @override
  String get shareChatNotSent => 'Kryfo konnte die Signatur dieser Kopie nicht bestätigen, deshalb bleibt sie hier.';

  @override
  String shareChatSending(int done, int total) {
    return 'Wird gesendet · $done von $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Herunterladen · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done von $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Nicht genug Platz. Nötig sind $need, frei sind $free.';
  }

  @override
  String shareChatWords(String words) {
    return 'Ihre 4 Wörter: $words';
  }

  @override
  String get shareChatSave => 'Speichern';

  @override
  String get shareChatPass => 'Weitergeben';

  @override
  String get shareChatInstallLine => 'Gespeicherte Dateien installierst du aus deiner Dateien-App.';

  @override
  String get shareChatRefused => 'Diese Datei war nicht von Kryfo signiert, deshalb hat Kryfo sie gelöscht.';

  @override
  String get linkConfirmTitle => 'Auf deinem Handy bestätigen';

  @override
  String get linkConfirmLine => 'Öffne Kryfo auf deinem Handy. Sobald es bestätigt, dass dieser Computer noch verknüpft ist, werden deine Nachrichten von hier gesendet.';

  @override
  String get devicesLinkOwnWarning => 'Verknüpfe nur einen Computer, der dir gehört und vor dir steht. Wer verknüpft ist, kann alle deine Nachrichten lesen und senden.';

  @override
  String get devicesNewComputerNotice => 'Neuer Computer verknüpft';

  @override
  String get devicesNewComputerShade => 'Er kann deine Nachrichten lesen und senden. Wenn er nicht dir gehört, öffne Kryfo und entferne ihn.';

  @override
  String get notesSyncedWithDevices => 'Mit deinen Geräten synchron';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version ist bereit';
  }

  @override
  String get pcUpdateReadyLine => 'Heruntergeladen und geprüft. Kryfo startet zum Aktualisieren neu.';

  @override
  String get pcUpdateNow => 'Aktualisieren';

  @override
  String get pcUpdateLater => 'Später';

  @override
  String get pcUpdateRefused => 'Dieser Download passte nicht zur signierten Version, darum wurde nichts installiert. Hol dir Kryfo von der Download-Seite.';

  @override
  String get pcUpdateNoFolder => 'Kryfo kann seinen eigenen Ordner hier nicht aktualisieren. Die neue Version gibt es auf der Download-Seite.';

  @override
  String get pcUpdateCouldNotStart => 'Das Update konnte nicht starten. Versuch es gleich noch einmal.';

  @override
  String get findNameRow => 'Per @name finden';

  @override
  String get findNameRowLine => 'Jemanden über seinen öffentlichen Namen finden';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Mindestens 3 Buchstaben oder Ziffern eingeben';

  @override
  String get settingsCantStop => 'Was Kryfo nicht verhindern kann';

  @override
  String get cantStopLede => 'Jede Funktion in Kryfo tut, was sie sagt. Hier steht, wo jede endet.';

  @override
  String get cantStopShotsHead => 'Screenshot-Sperre in Chats, Gruppen und Räumen';

  @override
  String get cantStopShotsA11y => 'Apps, denen du erlaubt hast, den Bildschirm zu lesen (Bedienungshilfen), können den Chat weiterhin lesen.';

  @override
  String get cantStopShotsMod => 'Ein gerootetes oder verändertes Handy, oder eine Kopie von Kryfo, die so verändert wurde, dass sie die Sperre ignoriert.';

  @override
  String get cantStopShotsDesk => 'Auf Linux-Computern lassen sich Screenshots nicht sperren. Unter Windows übernimmt das KI und Screenshots blockieren.';

  @override
  String get cantStopAiHead => 'KI und Screenshots blockieren';

  @override
  String get cantStopAiA11y => 'Unter Android 8 bis 13 können Apps, denen du Bildschirmzugriff gegeben hast (Bedienungshilfen), Kryfo weiterhin lesen. Ab Android 14 können das nur echte Bedienungshilfen wie TalkBack.';

  @override
  String get cantStopAiGemini => 'Geminis neuere Bildschirmautomatisierung (Android 16, einige Pixel- und Galaxy-Handys) funktioniert nur in Apps, die du auswählst, und Kryfo gehört nicht dazu. Wir konnten sie noch nicht testen.';

  @override
  String get cantStopAiKeyboard => 'Deine Tastatur-App sieht, was du tippst, in Kryfo wie in jeder App. Nimm eine Tastatur, der du vertraust.';

  @override
  String get cantStopAiDesk => 'Unter Windows sind Recall und Bildschirmaufnahmen blockiert. Linux kann sie nicht blockieren.';

  @override
  String get cantStopIconHead => 'Das App-Symbol verstecken';

  @override
  String get cantStopIconApps => 'Andere Apps auf deinem Handy können weiterhin sehen, dass Kryfo installiert ist.';

  @override
  String get cantStopIconAndroid => 'Androids eigene Dialoge und Abfragen können seinen Namen zeigen.';

  @override
  String get cantStopDeviceHead => 'Ein verknüpftes Gerät entfernen';

  @override
  String get cantStopDeviceKept => 'Ein Gerät, an dem jemand etwas verändert hat, kann die Nachrichten behalten, die es schon hat.';

  @override
  String get cantStopCleanHead => 'Fotos und Videos bereinigen';

  @override
  String get cantStopCleanMarks => 'Unsichtbare Wasserzeichen und der eigene Fingerabdruck des Kamerasensors bleiben im Bild.';

  @override
  String get cantStopCleanShown => 'Was das Bild zeigt (Gesichter, Orte, Spiegelungen), bleibt ebenfalls.';

  @override
  String get cantStopPassHead => 'Passphrase auf einem Computer';

  @override
  String get cantStopPassGuess => 'Wer den Ordner von Kryfo kopiert, kann auf dem eigenen Computer Passphrasen ausprobieren. Vier oder mehr zufällige Wörter halten stand, eine kurze Passphrase nicht.';

  @override
  String get cantStopOnSite => 'Auf kryfo.app lesen';

  @override
  String get trayVideoDeskLine => 'Vom Computer gehen Videos in voller Qualität.';

  @override
  String get fileNeedsTor => 'Große Dateien gehen über Tor. Tippe darauf, um sie zu senden, sobald Tor verbunden ist.';

  @override
  String get shareKryfoOlder => 'Kryfo für ältere Handys';

  @override
  String get sharePickFirst => 'Nimm den ersten. Lässt er sich nicht installieren, nimm den anderen.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Erst holen · $size';
  }

  @override
  String get shareOlderHint => 'Für Handys, auf denen der erste nicht installiert';

  @override
  String get shareFetchSpacePhone => 'Nicht genug Platz auf diesem Handy';

  @override
  String shareGetFirstAbout(String size) {
    return 'Erst holen · etwa $size';
  }

  @override
  String get nameOfferTitle => 'Hol dir einen @name';

  @override
  String get nameOfferLine => 'Damit man dich per Name hinzufügen kann';

  @override
  String get nameOfferYours => 'Dein @name';

  @override
  String handleRemoveLock(Object handle) {
    return '30 Tage lang kann niemand @$handle beanspruchen.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle entfernt';
  }

  @override
  String get handleListOff => 'Aus: Man kann dich weiter mit deinem genauen @name hinzufügen.';

  @override
  String get handleListOn => 'An: Dein @name erscheint, wenn jemand einen Teil davon in der Suche tippt.';

  @override
  String get handleTakeBack => 'Du hast ihn kürzlich abgegeben. Nur du kannst ihn zurückholen.';

  @override
  String get contactWhoTheyAre => 'Wer sie sind';

  @override
  String get contactWordsAreTheirs => 'Ihre drei Wörter. Die Sicherheitsnummer beweist, dass sie es sind.';
}
