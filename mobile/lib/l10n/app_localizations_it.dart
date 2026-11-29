// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get atmosphereNone => 'Nessuna';

  @override
  String get atmosphereEmber => 'Brace';

  @override
  String get atmosphereDusk => 'Crepuscolo';

  @override
  String get atmosphereMoss => 'Muschio';

  @override
  String get atmosphereRose => 'Rosa';

  @override
  String get atmosphereDots => 'Punti';

  @override
  String get atmosphereGrid => 'Griglia';

  @override
  String get atmosphereWaves => 'Onde';

  @override
  String get atmosphereDoodle => 'Scarabocchi';

  @override
  String get atmosphereRain => 'Pioggia';

  @override
  String get atmosphereLateNight => 'Notte fonda';

  @override
  String get atmosphereWarmAfternoon => 'Pomeriggio caldo';

  @override
  String get atmosphereSnow => 'Neve';

  @override
  String get atmosphereDesert => 'Deserto';

  @override
  String get atmospherePaper => 'Carta';

  @override
  String get accentYellow => 'Giallo';

  @override
  String get accentGrey => 'Grigio';

  @override
  String get accentPurple => 'Viola';

  @override
  String get accentLime => 'Lime';

  @override
  String get accentVelvet => 'Velluto';

  @override
  String get accentBlue => 'Blu';

  @override
  String get appearancePreview => 'Anteprima delle tue chat in questo colore';

  @override
  String get appearanceSampleIn => 'Confermato per stasera?';

  @override
  String get appearanceSampleOut => 'Sì. Alle otto, al solito posto.';

  @override
  String get appearanceSampleButton => 'Rispondi';

  @override
  String get appearanceAccentHint => 'I pulsanti, i tuoi messaggi e i link lo usano. L\'icona dell\'app resta gialla.';

  @override
  String get appearanceChatWallpaper => 'Sfondo delle chat';

  @override
  String get appearanceEveryChat => 'Tutte le chat';

  @override
  String get appearanceWallpaperHint => 'Lo sfondo di una chat, scelto dal suo menu, ha la precedenza. Le foto restano su questo telefono, cifrate con le tue chat.';

  @override
  String get appearanceWallpaperHintDesk => 'Lo sfondo di una chat, scelto dal suo menu, ha la precedenza. Le foto restano su questo computer, cifrate con le tue chat.';

  @override
  String get backupThatPassphraseDoesNot => 'Questa passphrase non apre il file';

  @override
  String get backupThatFileIsNot => 'Questo file non è un backup di Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Questo backup viene da un Kryfo più recente. Aggiorna l\'app, poi riprova';

  @override
  String get backupThisFileIsDamaged => 'Questo file è danneggiato e non si può leggere';

  @override
  String get backupTheRestoreStoppedPartway => 'Il ripristino si è interrotto a metà';

  @override
  String get backupCouldNotMakeThe => 'Impossibile creare la chiave';

  @override
  String get contactCardMessageMeOn => 'Scrivimi su';

  @override
  String get contactCardScanToAdd => 'Scansionalo con Kryfo per aggiungermi.\nQuesto biglietto non sa nient\'altro di te.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Scrivimi su Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Bloccato';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Chiavi verificate di persona';

  @override
  String get contactStatusWaitingInRequests => 'In attesa tra le richieste';

  @override
  String get deliveryModeAlwaysOn => 'Sempre attivo';

  @override
  String get deliveryModeCheckIns => 'Controlli';

  @override
  String get deliveryModeThroughAHelperApp => 'Tramite un\'app di supporto';

  @override
  String get deliveryModeNotYet => 'non ancora';

  @override
  String get deliveryModeJustNow => 'adesso';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString min fa',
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
      other: '$countString ore fa',
      one: '$countString ora fa',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'ieri';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni fa',
      one: '$countString giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Connesso';

  @override
  String get deliveryModeConnecting => 'In connessione';

  @override
  String get deliveryModeNotConnected => 'Non connesso';

  @override
  String get deliveryModeCheckingNow => 'Controllo in corso';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'ultimo controllo $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'ancora nessun controllo';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Connesso ora · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'In connessione · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Ancora nessun controllo';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Ultimo controllo $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'un\'app di supporto';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Svegliato da $who · ancora nessun risveglio';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Svegliato da $who · ultimo risveglio $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'domani';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $countString giorni',
      one: 'tra $countString giorno',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'tra un\'ora';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $countString ore',
      one: 'tra $countString ora',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'tra qualche minuto';

  @override
  String get lockStateUnlockKryfo => 'Sblocca Kryfo';

  @override
  String get appInvalidUri => 'Uri non valido';

  @override
  String appBundleError(Object e) {
    return 'Errore del bundle: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Già salvato: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line finestra lunga';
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
      other: '$pString pagine',
      one: '$pString pagina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString eventi',
      one: '$eString evento',
    );
    return '$line ($heldString di $subsString, connessione $c s, $_temp0, $_temp1)';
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
      other: '$pString pagine',
      one: '$pString pagina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString eventi',
      one: '$eString evento',
    );
    return '$line (connessione $c s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host $secs s interrotto';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host $secs s';
  }

  @override
  String get appTorWouldNotWake => 'Tor non si è svegliato';

  @override
  String get appCheckStarted => 'Avviato';

  @override
  String get appTorNotReadyIn => 'Tor non pronto in 75 s';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, nessun relay ha risposto';

  @override
  String get appNoRelayReached => 'Nessun relay raggiunto';

  @override
  String get appOkCapped => 'OK, troncato';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, $secsString s, tramite push',
        'other': '$how, $secsString s, tramite job',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Impossibile salvare un allegato su questo telefono';

  @override
  String get appAnAttachmentCouldNotDesk => 'Impossibile salvare un allegato su questo computer';

  @override
  String get appGroup2 => 'Gruppo';

  @override
  String get appVoiceMessage => 'Messaggio vocale';

  @override
  String get appPhoto => 'Foto';

  @override
  String get appNewRequest => 'Nuova richiesta';

  @override
  String get appSomeoneYouHaveNot => 'Ti ha scritto qualcuno che non hai aggiunto';

  @override
  String appRequestFrom(String name) {
    return '$name ti ha scritto';
  }

  @override
  String get appSettingUpYourKeys => 'Preparazione delle chiavi';

  @override
  String get appOpeningYourChats => 'Apertura delle chat';

  @override
  String get appStartingTor => 'Avvio di Tor';

  @override
  String get appTimedMessagesAreNot => 'I messaggi a tempo non spariscono. Riavvia Kryfo';

  @override
  String get appVoiceMessage2 => 'Messaggio vocale';

  @override
  String appYou(Object body) {
    return 'Tu: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Questa stanza è già scaduta';

  @override
  String get appYouAreAlreadyIn => 'Sei già in questa stanza';

  @override
  String get appCouldNotMakeA => 'Impossibile creare una chiave per la stanza';

  @override
  String appJoined(Object linkName) {
    return 'Sei in $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'In attesa di entrare';

  @override
  String get roomJoinNotAnswering => 'Non risponde';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'In attesa che $room ti faccia entrare…';
  }

  @override
  String get roomJoinWaitingLine => 'Potrai scrivere qui appena sei dentro.';

  @override
  String get roomJoinNoAnswer => 'Questa stanza non risponde.';

  @override
  String get roomJoinMayHaveEnded => 'Potrebbe essere terminata.';

  @override
  String get roomJoinFullShort => 'Stanza piena';

  @override
  String get roomJoinFull => 'Questa stanza è piena.';

  @override
  String get roomJoinFullLine => 'Al momento non c’è posto. Riprova più tardi o chiedi a chi ha condiviso il link.';

  @override
  String get appBooting => 'Avvio...';

  @override
  String get appSettingUpYourIdentity => 'Preparazione della tua identità...';

  @override
  String get appAddSomeone => 'Aggiungi qualcuno';

  @override
  String get appScanTheirCodeOr => 'Scansiona il suo codice, o incolla quello che ti ha dato: un link, un @nome utente o il link di una stanza.';

  @override
  String get appScanTheirCodeOrDesk => 'Incolla quello che ti ha dato: un link, un @nome utente o il link di una stanza.';

  @override
  String get appScanTheirCode => 'Scansiona il suo codice';

  @override
  String get appAKryfoLinkA => 'Un link Kryfo, il link di una stanza o @name';

  @override
  String get appAddThem => 'Aggiungi';

  @override
  String get appEveryWayToAdd => 'Tutti i modi per aggiungere qualcuno';

  @override
  String get appShowYourCodeSend => 'Mostra il tuo codice, invia un link, registra un nome utente';

  @override
  String get appHelloFromTheOther => 'Ciao dall\'altra parte';

  @override
  String get appIdentityRestored => 'Identità ripristinata';

  @override
  String get appIdentityCreated => 'Identità creata';

  @override
  String get appStartingTor30s => 'Avvio di Tor (~30 s)...';

  @override
  String get appScanOrImportA => 'Prima scansiona o importa un peer';

  @override
  String get appEncryptingSending30s => 'Cifratura + invio (~30 s)...';

  @override
  String get appTapStartListeningFirst => 'Prima tocca Inizia ascolto';

  @override
  String get appYourKryfo => 'Il tuo Kryfo';

  @override
  String get appUriCopied => 'Uri copiato';

  @override
  String get appCopyUri => 'Copia uri';

  @override
  String get appAddAKryfo => 'Aggiungi un Kryfo';

  @override
  String get appScanQr => 'Scansiona qr';

  @override
  String get appPairingCode => 'Codice di abbinamento';

  @override
  String get appOrPaste => '- O incolla -';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get appImport => 'Importa';

  @override
  String get appDev => 'Dev';

  @override
  String get appYourKryfo2 => 'Il tuo Kryfo:';

  @override
  String get appRestoredFromDisk => 'Ripristinato dal disco';

  @override
  String get appStartListening => 'Inizia ascolto';

  @override
  String get appListening => 'In ascolto';

  @override
  String get appShowMyQr => 'Mostra il mio qr';

  @override
  String get appImportPeer => 'Importa peer';

  @override
  String get appPeer => 'Peer:';

  @override
  String get appMessageWillBeEncrypted => 'Messaggio (verrà cifrato)';

  @override
  String get appEncryptSend => 'Cifra + invia';

  @override
  String appStatus(Object status) {
    return 'Stato: $status';
  }

  @override
  String get appSpeedPrivacy => 'Velocità e privacy →';

  @override
  String get appDisableAppLock => 'Disattivare il blocco app?';

  @override
  String get appThePinWillBe => 'Il PIN verrà rimosso. Chiunque abbia il tuo telefono vedrà Kryfo quando lo apre.';

  @override
  String get appDisable => 'Disattiva';

  @override
  String get appAppLockOn => 'Blocco app · attivo →';

  @override
  String get appAppLockOff => 'Blocco app · disattivato →';

  @override
  String get appTorIsOff => 'Tor è spento';

  @override
  String get appConnectedRoutedThrough3 => 'Connesso · instradato attraverso 3 relay';

  @override
  String get appReadyToChatAddressFinishing => 'Pronto a chattare · indirizzo quasi pronto';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor è spento. Attivalo per connetterti in modo privato.';

  @override
  String get appTheFirstConnectionTakes => 'La prima connessione richiede un minuto o due, mentre Tor costruisce un percorso privato. Poi resta in memoria, quindi aprire Kryfo in seguito è molto più rapido.';

  @override
  String get appTorNoRelayYet => 'Tor è attivo, ma nessun relay risponde ancora. Kryfo continua a provare, e i messaggi aspettano qui finché uno non risponde.';

  @override
  String get appRelayAndFastModes => 'Veloce salta Tor ed è più rapido. È nelle impostazioni, sotto velocità e privacy, e dice cosa costa.';

  @override
  String get appOffline => 'Offline';

  @override
  String get appTorOff => 'Tor spento';

  @override
  String get appTorReady => 'Tor pronto';

  @override
  String get appConnecting2 => 'In connessione';

  @override
  String get appWaitingForARelay => 'In attesa di un relay';

  @override
  String appStartingTorPct(Object pct) {
    return 'Avvio di Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Ricezione dei nuovi messaggi';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'In pausa · $count di $count2 · in attesa del resto';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Ricezione media · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Annulla invio';

  @override
  String get metaReaderEndsBeforeItShould => 'finisce prima del dovuto';

  @override
  String get metaReaderCouldNotBeRead => 'illeggibile';

  @override
  String get metaReaderExifThatCannotBe => 'exif illeggibile';

  @override
  String get metaReaderSamsungTrailer => 'coda samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'blocco $type';
  }

  @override
  String get metaReaderExifFlagSet => 'flag exif attivo';

  @override
  String get metaReaderXmpFlagSet => 'flag xmp attivo';

  @override
  String metaReaderAppBlock(Object id) {
    return 'segmento app $id';
  }

  @override
  String get metaReaderUuidBox => 'box uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'box $printable';
  }

  @override
  String get metaReaderAttachedData => 'dati allegati';

  @override
  String metaReaderItem(Object printable) {
    return 'elemento $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Può già funzionare in background';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Lascia che Kryfo funzioni in background';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Il telefono mette in pausa le app per risparmiare batteria. Senza un\'eccezione, Kryfo non può ricevere messaggi mentre è chiuso.';

  @override
  String get commonAllow => 'Consenti';

  @override
  String get commonSkip => 'Salta';

  @override
  String get miuiAutostartOpenSettings => 'Apri impostazioni';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Non si è aperto. Cerca «avvio automatico» nelle impostazioni del telefono';

  @override
  String get batteryGuideHuawei => 'Huawei e Honor chiudono le app che gestiscono da sé. Nella prossima schermata trova Kryfo, disattiva «Gestisci automaticamente» e lascia attivi avvio automatico, avvio secondario ed esecuzione in background.';

  @override
  String get batteryGuideOppo => 'Oppo e Realme fermano le app in background. Nella prossima schermata trova Kryfo e consenti l\'avvio automatico. In Batteria, consenti anche la sua attività in background.';

  @override
  String get batteryGuideVivo => 'Vivo ferma le app in background. Nella prossima schermata trova Kryfo e consentigli di avviarsi in background. In Batteria, consenti anche un consumo elevato in background.';

  @override
  String get batteryGuideSamsung => 'Samsung mette in sospensione le app che ritiene inutilizzate. Nella prossima schermata apri «Limiti di utilizzo in background» e aggiungi Kryfo alle «App mai in sospensione».';

  @override
  String get batteryGuideOnePlus => 'OnePlus ferma le app in background. Nella prossima schermata trova Kryfo e consenti l\'avvio automatico. In Batteria, scegli «Non ottimizzare».';

  @override
  String get batteryGuideXiaomiTitle => 'Tieni attivo Kryfo';

  @override
  String get batteryGuideXiaomi => 'Xiaomi ferma le app in background, anche con l\'avvio automatico attivo. Per continuare a ricevere i messaggi:';

  @override
  String get batteryGuideXiaomiStep1 => 'Avvio automatico: attivalo per Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Risparmio batteria: imposta Kryfo su «Nessuna restrizione».';

  @override
  String get batteryGuideXiaomiStep3 => 'App recenti: tieni premuto Kryfo e tocca il lucchetto, così «Cancella tutto» e la pulizia del telefono lo lasciano attivo.';

  @override
  String get batteryGuideXiaomiAfter => 'Se il telefono ferma Kryfo comunque, non arriva nulla finché non lo riapri.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Nuovi messaggi cifrati dai tuoi contatti';

  @override
  String get notificationsNewMessage => 'Nuovo messaggio';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Nuovi messaggi cifrati dai tuoi contatti';

  @override
  String get notificationsNewMessage2 => 'Nuovo messaggio';

  @override
  String get notificationsSomeone => 'Qualcuno';

  @override
  String get notificationsEncrypted => 'Cifrato';

  @override
  String get rooms24h => '24 h';

  @override
  String roomsD(Object inDays) {
    return '$inDays g';
  }

  @override
  String roomsH(Object inHours) {
    return '$inHours h';
  }

  @override
  String get rooms24Hours => '24 ore';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni',
      one: '$countString giorno',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'un\'ora';

  @override
  String get roomsAboutAnHour => 'circa un\'ora';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ore',
      one: '$countString ora',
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
      other: 'circa $countString ore',
      one: 'circa $countString ora',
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
      other: '$countString minuti',
      one: '$countString minuto',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'un minuto';

  @override
  String get roomsExpired => 'Scaduta';

  @override
  String roomsDH(Object inDays, Object h) {
    return '$inDays g $h h';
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
    return 'Dice di essere $shown, un nome che qui usa già qualcun altro';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Non mandare soldi o codici a chi non hai mai incontrato.';
  }

  @override
  String get scamShieldAsksForSecret => 'Chiede un codice, un PIN o parole di recupero';

  @override
  String get scamShieldAsksForMoneyFast => 'Chiede soldi con urgenza';

  @override
  String get scamShieldPromisesProfit => 'Promette guadagni facili';

  @override
  String get scamShieldClaimsSupport => 'Dice di essere Kryfo o un team di assistenza';

  @override
  String get scamShieldDismiss => 'Nascondi';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'Il nome coincide con il tuo contatto $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Rimanda a un sito che imita uno famoso';

  @override
  String get commonBack => 'Indietro';

  @override
  String get archivedArchived => 'Archiviate';

  @override
  String get archivedCount0 => 'Nessuna';

  @override
  String get archivedCount1 => 'Una';

  @override
  String get archivedCount2 => 'Due';

  @override
  String get archivedCount3 => 'Tre';

  @override
  String get archivedCount4 => 'Quattro';

  @override
  String get archivedCount5 => 'Cinque';

  @override
  String get archivedCount6 => 'Sei';

  @override
  String get archivedCount7 => 'Sette';

  @override
  String get archivedCount8 => 'Otto';

  @override
  String get archivedCount9 => 'Nove';

  @override
  String get archivedCount10 => 'Dieci';

  @override
  String get archivedChatRestingHereIt => 'Chat a riposo qui. Resta in silenzio finché non ti scrivono, poi torna in cima.';

  @override
  String get archivedChatsRestingHere => 'Chat a riposo qui. Restano in silenzio finché qualcuno non scrive, poi tornano in cima.';

  @override
  String get archivedNothingArchived => 'Niente in archivio';

  @override
  String get archivedArchivedChatsAreStill => 'Le chat archiviate restano cifrate end-to-end';

  @override
  String get archivedUnarchive => 'Estrai';

  @override
  String get avatarPickerThePeopleYouMessage => 'Lo vedono anche le persone a cui scrivi';

  @override
  String get avatarPickerBackToYourInitial => 'Torna alla tua iniziale';

  @override
  String get avatarPickerThatOneIsYours => 'Quello è il tuo';

  @override
  String get avatarPickerPickAFace => 'Scegli un volto';

  @override
  String get commonSave => 'Salva';

  @override
  String get backupPassphraseMustBeAt => 'La passphrase deve avere almeno 12 caratteri';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Almeno $countString caratteri';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Le passphrase non coincidono';

  @override
  String get backupBackupSavedKeepThe => 'Backup salvato · custodisci la passphrase';

  @override
  String get backupKryfoBackup => 'Backup di Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Il tuo backup cifrato di Kryfo. Conserva al sicuro questo file e la tua passphrase. Per ripristinare servono entrambi.';

  @override
  String get backupBackUpKryfo => 'Backup di Kryfo';

  @override
  String get backupBackUp => 'Fai il backup';

  @override
  String get backupACopyToKeep => 'Una copia da conservare. Questo telefono continua come prima.';

  @override
  String get backupACopyToKeepDesk => 'Una copia da conservare. Questo computer continua come prima.';

  @override
  String get backupMoveToAnotherDevice => 'Passa a un altro dispositivo';

  @override
  String get backupTheFileTakesThis => 'Il file porta con sé questa identità. Appena è creato, questo telefono si ferma: qui non arriva più niente, e niente di ciò che viene inviato da qui arriva a nessuno.';

  @override
  String get backupTheFileTakesThisDesk => 'Il file porta con sé questa identità. Appena è creato, questo computer si ferma: qui non arriva più niente, e niente di ciò che viene inviato da qui arriva a nessuno.';

  @override
  String get backupOneEncryptedFileYour => 'Un solo file cifrato: la tua identità, i tuoi contatti, ogni messaggio e ogni foto, nota vocale e file. Importalo sull\'altro dispositivo con la passphrase. Fino ad allora puoi ancora cambiare idea e restare su questo telefono.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Un solo file cifrato: la tua identità, i tuoi contatti, ogni messaggio e ogni foto, nota vocale e file presenti ora su questo telefono. Quello che viene detto dopo oggi non c\'è, quindi fanne un altro quando conta. Per ripristinare ti servono il file e la passphrase, entrambi.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Un solo file cifrato: la tua identità, i tuoi contatti, ogni messaggio e ogni foto, nota vocale e file presenti ora su questo computer. Quello che viene detto dopo oggi non c\'è, quindi fanne un altro quando conta. Per ripristinare ti servono il file e la passphrase, entrambi.';

  @override
  String get backupPassphrase => 'Passphrase';

  @override
  String get backupConfirmPassphrase => 'Conferma passphrase';

  @override
  String backupWriting(Object progress) {
    return 'Scrittura… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Quando il file è pronto, sceglierai dove salvarlo.';

  @override
  String get backupSaving => 'Salvataggio…';

  @override
  String backupSavedIn(String place) {
    return 'Backup salvato in $place · custodisci la passphrase';
  }

  @override
  String get backupNotSaved => 'Il backup non è stato salvato. Il file è ancora qui.';

  @override
  String get backupNotSavedNoSpace => 'Dove hai scelto di salvarlo non c\'era abbastanza spazio. Il file è ancora qui: scegli un altro posto o libera spazio.';

  @override
  String get backupShareInstead => 'Condividi invece';

  @override
  String get backupSavedUnchecked => 'Backup salvato, ma Kryfo non ha potuto verificare la copia';

  @override
  String get backupHandedOver => 'Backup passato all\'app che hai scelto · controlla che sia arrivato';

  @override
  String get backupMoveReachedTitle => 'Il file è arrivato sul nuovo telefono?';

  @override
  String get backupMoveReachedTitleDesk => 'Il file è arrivato sul nuovo dispositivo?';

  @override
  String get backupMoveReachedLine => 'Tieni questo telefono finché non hai aperto il file lì.';

  @override
  String get backupMoveReachedLineDesk => 'Tieni questo computer finché non hai aperto il file lì.';

  @override
  String get backupFinishTheMove => 'Completa il trasferimento';

  @override
  String get backupNotYet => 'Non ancora';

  @override
  String get backupCreating => 'Creazione…';

  @override
  String get backupMakeTheFileAnd => 'Crea il file e trasferisci';

  @override
  String get backupCreateBackup => 'Crea backup';

  @override
  String get backupNotMade => 'Non è stato possibile fare il backup. Riprova.';

  @override
  String get backupNoSpace => 'Non c\'è abbastanza spazio libero sul telefono per fare il backup. Libera un po\' di spazio e riprova.';

  @override
  String get backupNoSpaceDesk => 'Non c\'è abbastanza spazio libero sul computer per fare il backup. Libera un po\' di spazio e riprova.';

  @override
  String get commonPhoneFull => 'Il telefono è pieno. Libera un po\' di spazio, poi riprova.';

  @override
  String get commonPhoneFullDesk => 'Il computer non ha più spazio libero. Libera un po\' di spazio, poi riprova.';

  @override
  String get backupHiddenNotIn => 'Le chat nascoste non ci sono.';

  @override
  String get backupHiddenIncluded => 'Ci sono anche le tue chat nascoste.';

  @override
  String get backupMoveHiddenStay => 'Le chat nascoste restano su questo telefono e vengono cancellate insieme a lui.';

  @override
  String get backupMoveHiddenStayDesk => 'Le chat nascoste restano su questo computer e vengono cancellate insieme a lui.';

  @override
  String get backupHiddenGone => 'Le tue chat nascoste si sono chiuse quando Kryfo si è bloccato. Aprile con il loro PIN e fai il backup da lì.';

  @override
  String get blockedBlocked => 'Bloccati';

  @override
  String get blockedNoOneIsBlocked => 'Nessuno è bloccato';

  @override
  String get commonUnblock => 'Sblocca';

  @override
  String get bridgesConnected => 'Connesso';

  @override
  String get bridgesFromTheTorProject => 'Dal Progetto Tor';

  @override
  String get bridgesPasteFromClipboard => 'Incolla dagli appunti';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString righe salvate',
      one: '$countString riga salvata',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Quando chiedi dei bridge, il Progetto Tor vede il tuo indirizzo IP. È normale: è così che Tor Browser e ogni app Tor ottengono i bridge, e tutto ciò che ne ricavano è che qualcuno ha chiesto dei bridge. Niente sulle tue chat.';

  @override
  String get cameraNoCameraOnThis => 'Questo telefono non ha fotocamera';

  @override
  String get cameraCameraNotAvailable => 'Fotocamera non disponibile';

  @override
  String get cameraCameraPermissionIsOff => 'Permesso fotocamera disattivato';

  @override
  String get cameraOpenSettings => 'Apri impostazioni';

  @override
  String get cameraCouldNotStripThat => 'Impossibile ripulire la foto, scartata';

  @override
  String get cameraNoPhotoCameOut => 'Non è uscita nessuna foto';

  @override
  String get cameraCouldNotStartRecording => 'Impossibile avviare la registrazione';

  @override
  String get cameraTheRecordingWasLost => 'La registrazione è andata persa';

  @override
  String get cameraACopyIsIn => 'Una copia è nelle tue foto';

  @override
  String get cameraCouldNotSaveA => 'Impossibile salvare una copia su questo telefono';

  @override
  String get cameraTooLongForA => 'Troppo lungo per un messaggio · max 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Non finisce mai nelle tue foto';

  @override
  String get cameraNoExifNeverSaved => 'Niente EXIF, non finisce mai nelle tue foto';

  @override
  String get cameraRec => 'Rec';

  @override
  String get cameraSwitchCamera => 'Cambia fotocamera';

  @override
  String get cameraStopRecording => 'Ferma registrazione';

  @override
  String get cameraStartRecording => 'Avvia registrazione';

  @override
  String get cameraTakeAPhoto => 'Scatta una foto';

  @override
  String get cameraKeepACopy => 'Tieni una copia';

  @override
  String get cameraUseThis => 'Usa questa';

  @override
  String get chatYouAreOfflineThis => 'Sei offline · parte da solo quando ti riconnetti';

  @override
  String get chatStillConnectingToTor => 'Connessione a Tor in corso · partirà da solo';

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
    return '$seconds g';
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
  String get chatNewMessages => 'Nuovi messaggi';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sono arrivati $countString messaggi precedenti',
      one: 'È arrivato $countString messaggio precedente',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Togli dai salvati';

  @override
  String get chatForward => 'Inoltra';

  @override
  String get commonShare => 'Condividi';

  @override
  String get commonCopied => 'Copiato';

  @override
  String get commonCopy => 'Copia';

  @override
  String get chatUnpin => 'Sfissa';

  @override
  String get chatPin => 'Fissa';

  @override
  String get chatStopSending => 'Interrompi invio';

  @override
  String get chatUnsend => 'Ritira';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get chatYou => 'Tu';

  @override
  String get chatUnsendMessage => 'Ritira messaggio';

  @override
  String get chatItDisappearsWithNo => 'Viene eliminato per tutti.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questa chat ha già $countString messaggi fissati',
      one: 'Questa chat ha già $countString messaggio fissato',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Sfissare questo messaggio?';

  @override
  String get chatPinThisMessage => 'Fissare questo messaggio?';

  @override
  String get chatItLeavesThePinned => 'Esce dall\'elenco dei fissati per entrambi.';

  @override
  String get chatItGoesUnderThe => 'Va tra i fissati in cima alla chat, per entrambi.';

  @override
  String get chatPinIt => 'Fissalo';

  @override
  String get chatNotNow => 'Non ora';

  @override
  String get chatEditMessage => 'Modifica messaggio';

  @override
  String get chat30Seconds => '30 secondi';

  @override
  String get chat1Minute => '1 minuto';

  @override
  String get chat5Minutes => '5 minuti';

  @override
  String get chat1Hour => '1 ora';

  @override
  String get chat24Hours => '24 ore';

  @override
  String get chatGhostTimer => 'Messaggi a tempo';

  @override
  String get chatHowLongAfterReading => 'Dopo quanto dalla lettura spariscono i messaggi? I tuoi contano da quando li invii.';

  @override
  String get chatCamera => 'Fotocamera';

  @override
  String get chatNoExifNeverSaved => 'Niente exif, non finisce mai nelle tue foto';

  @override
  String get chatGallery => 'Galleria';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'Gif dal telefono';

  @override
  String get chatGifFromPhoneDesk => 'Gif dal computer';

  @override
  String get chatFile2 => 'File';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inviare questi file?',
      one: 'Inviare questo file?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Invia';

  @override
  String get chatCouldNotReadThat => 'Impossibile leggere il file';

  @override
  String get chatFileEmpty => 'Il file è vuoto';

  @override
  String get chatCouldNotCleanThat => 'Impossibile ripulire il video';

  @override
  String get chatGifTooBig8 => 'Gif troppo grande · max 8 mb';

  @override
  String get chatCouldNotCleanThatGif => 'Impossibile ripulire la gif';

  @override
  String get chatTorIsNotUp => 'Tor non è ancora connesso · nessuna anteprima del link';

  @override
  String get chatCouldnTReachIt => 'Pagina irraggiungibile · nessuna anteprima del link';

  @override
  String get chatNoTitleCameBack => 'Questa pagina non ha un titolo · nessuna anteprima del link';

  @override
  String get chatCouldnTFetchIt => 'Impossibile caricare l’anteprima';

  @override
  String get chatNoSignalSessionRe => 'Nessuna sessione signal. Abbina di nuovo';

  @override
  String get chatMessageUnavailable => 'Messaggio non disponibile';

  @override
  String get chatYou2 => 'Tu';

  @override
  String get chatThem => 'Contatto';

  @override
  String get chatVoiceMessage => 'Messaggio vocale';

  @override
  String get chatQuotedPhoto => 'Foto';

  @override
  String get chatViewContact => 'Vedi contatto';

  @override
  String get chatUnmuteNotifications => 'Riattiva notifiche';

  @override
  String get chatMuteNotifications => 'Silenzia notifiche';

  @override
  String get chatArchiveChat => 'Archivia chat';

  @override
  String get chatWallpaper => 'Sfondo';

  @override
  String get chatNoteOnThisContact => 'Nota su questo contatto';

  @override
  String get chatPinToTop => 'Fissa in alto';

  @override
  String get chatBlockContact => 'Blocca contatto';

  @override
  String get chatUnpinned => 'Sfissata';

  @override
  String get chatPinnedToTop => 'Fissata in alto';

  @override
  String get chatJustForYouNever => 'Solo per te. Mai inviata, non lascia mai questo telefono.';

  @override
  String get chatJustForYouNeverDesk => 'Solo per te. Mai inviata, non lascia mai questo computer.';

  @override
  String get chatAQuietReminder => 'Un promemoria discreto…';

  @override
  String get chatNoteSaved => 'Nota salvata';

  @override
  String get chatEveryMessageHereIs => 'Ogni messaggio qui viene cancellato da questo telefono. Svuota solo la tua copia. Non tocca il dispositivo dell\'altra persona.';

  @override
  String get chatEveryMessageHereIsDesk => 'Ogni messaggio qui viene cancellato da questo computer. Svuota solo la tua copia. Non tocca il dispositivo dell\'altra persona.';

  @override
  String get chatClear => 'Svuota';

  @override
  String get chatClearChatTitle => 'Svuota chat';

  @override
  String chatClearAlsoFor(String name) {
    return 'Svuota anche per $name';
  }

  @override
  String get chatClearOnlyYou => 'Svuotare solo per te?';

  @override
  String get chatClearForBoth => 'Svuotare per entrambi?';

  @override
  String get chatClearNeedsLatest => 'Serve l\'ultima versione di Kryfo dall\'altra parte';

  @override
  String get chatBlockThisContact => 'Bloccare questo contatto?';

  @override
  String get chatTheirMessagesStopArriving => 'I suoi messaggi non arrivano più e il contatto sparisce dalle tue chat. Non viene mai avvisato. Puoi sbloccare quando vuoi dalle impostazioni.';

  @override
  String get commonBlock => 'Blocca';

  @override
  String get chatSaved => 'Salvato';

  @override
  String get chatRemovedFromSaved => 'Tolto dai salvati';

  @override
  String get chatForwardTo => 'Inoltra a';

  @override
  String get chatNoContactsToForward => 'Nessun contatto a cui inoltrare';

  @override
  String get chatToday => 'Oggi';

  @override
  String get chatYesterday => 'Ieri';

  @override
  String get chatThisMessageCanT => 'Questo messaggio non si può mostrare';

  @override
  String get chatJumpToTheNewest => 'Vai ai più recenti';

  @override
  String get chatBuildingAPrivateRoute => 'Costruzione di un percorso privato · la prima connessione è quella lenta, le altre sono rapide. Quello che invii ora va in coda e parte da solo.';

  @override
  String get chatTheNextPhotoYou => 'La prossima foto che invii si apre protetta · Kryfo ne blocca gli screenshot';

  @override
  String get chatPhotoProtectionOff => 'Protezione foto disattivata';

  @override
  String get chatAcceptToReplyThey => 'Accetta per rispondere. Finché non lo fai, può mandarti solo un altro messaggio.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return '$introducer vi ha presentati. Accetta per rispondere.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Presentati da $vouchNames. Saluta. Anche l\'altra persona ha ricevuto il tuo biglietto.';
  }

  @override
  String get chatIntroduceTo => 'Presenta a...';

  @override
  String get chatAcceptThemFirst => 'Prima accetta la richiesta';

  @override
  String get chatMessageRequest => 'Richiesta di messaggio';

  @override
  String get chatSeesInRequests => 'La vedrà tra le sue richieste e potrà accettarla.';

  @override
  String get chatWaitingForThemTo => 'In attesa che accetti la tua richiesta';

  @override
  String get chatWaitsToSend => 'In attesa di invio';

  @override
  String get chatSendsWhenAccepted => 'Verrà inviato quando accetta';

  @override
  String get chatTheyMayNotKnow => 'Potrebbe non sapere che hai accettato';

  @override
  String get chatYouBlockedThisContact => 'Hai bloccato questo contatto';

  @override
  String get chatSupporter => 'Sostenitore';

  @override
  String get chatEncryptedDirect => 'Cifrato · diretto';

  @override
  String get chatEncryptedOverTor => 'Cifrato · via Tor';

  @override
  String get chatSearchThisChat => 'Cerca in questa chat';

  @override
  String get chatContactOptions => 'Opzioni contatto';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get chatFindInConversation => 'Trova nella conversazione';

  @override
  String get chatNoMatches => 'Nessun risultato';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* di $countString risultati',
      one: '*$posString* di $countString risultato',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Risultato precedente';

  @override
  String get chatNextMatch => 'Risultato successivo';

  @override
  String get chatPhotoUnavailable => 'Foto non disponibile';

  @override
  String get chatDelivered => 'Consegnato';

  @override
  String get chatEdited => 'Modificato';

  @override
  String get chatFailedTapToRetry => 'Non inviato · tocca per riprovare';

  @override
  String get chatReplyingTo => 'In risposta al contatto';

  @override
  String get chatReplyingToYourself => 'In risposta a te';

  @override
  String get chatReply => 'Rispondi';

  @override
  String get chatSayHi => 'Saluta.';

  @override
  String get chatTheirWordsComing => 'I suoi messaggi stanno arrivando…';

  @override
  String get chatJustTheTwoOf => 'Solo voi due, cifrato end-to-end.';

  @override
  String get chatSealLine => 'Cifrato end-to-end';

  @override
  String get chatSayHiSoThey => 'Saluta per farti vedere';

  @override
  String get chatTheyWonTKnow => 'Finché non arriva il tuo primo messaggio, non sapranno che li hai aggiunti.';

  @override
  String get chatWave => 'Manda un saluto';

  @override
  String get chatMicPermissionNeeded => 'Serve il permesso del microfono';

  @override
  String get chatTheMicWouldNot => 'Il microfono non è partito. Riprova';

  @override
  String get chatReleaseToCancel => 'Rilascia per annullare';

  @override
  String get chatVoiceHiddenSlideTo => 'Voce nascosta · scorri per annullare';

  @override
  String get chatSlideToCancel => 'Scorri per annullare';

  @override
  String get chatGhostMode => 'Messaggi a tempo';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'spariscono dopo $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Messaggi a tempo';

  @override
  String get chatOpenTheCamera => 'Apri la fotocamera';

  @override
  String get chatMessage => 'Messaggio';

  @override
  String get commonSend => 'Invia';

  @override
  String get chatHoldToRecord => 'Tieni premuto per registrare un messaggio vocale';

  @override
  String get chatSecurityCodeChanged => 'Codice di sicurezza cambiato';

  @override
  String get chatCompareTitle => 'Confronta il numero di sicurezza';

  @override
  String chatCompareLine(Object peerName) {
    return 'Tre parole si possono copiare. Per sapere che questa chat è davvero con $peerName, confronta con questa persona il numero di sicurezza, di persona o durante una chiamata.';
  }

  @override
  String get chatCompareLater => 'Più tardi';

  @override
  String get chatCompareNow => 'Confronta';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Avevi già verificato $peerName. Non parte niente finché non controlli il nuovo numero o accetti la nuova chiave. I suoi messaggi continuano ad arrivare.';
  }

  @override
  String get chatCheckTheNumber => 'Controlla il numero';

  @override
  String get chatAcceptNewKey => 'Accetta la nuova chiave';

  @override
  String get chatAcceptNewKeyTitle => 'Accettare la sua nuova chiave?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Kryfo invierà alla nuova chiave senza controllo e $peerName non sarà più segnato come verificato. Puoi verificarlo di nuovo quando vuoi.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName potrebbe aver reinstallato l\'app, oppure qualcuno potrebbe spacciarsi per questa persona. Confronta i numeri di sicurezza per averne la certezza.';
  }

  @override
  String get chatOk => 'Ok';

  @override
  String get chatVerify => 'Verifica';

  @override
  String get cleanKryfoCanTClean => 'Kryfo non può ancora ripulire questo tipo di file.';

  @override
  String get cleanThisIsAMotion => 'Questa è una foto in movimento.';

  @override
  String get cleanThisPictureIsToo => 'Questa immagine è troppo grande per ripulirla qui.';

  @override
  String get cleanThisFileIsDamaged => 'Questo file è danneggiato o incompleto.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo non è riuscito a ripulire questo file.';

  @override
  String get cleanNotEnoughRoomOn => 'Non c\'è abbastanza spazio sul telefono.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Non c\'è abbastanza spazio sul computer.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo non è riuscito ad aprire il file.';

  @override
  String get cleanItCleansJpegPng => 'Ripulisce JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 e MOV. Non è stato modificato niente.';

  @override
  String get cleanItHoldsAShort => 'Contiene un breve video accanto all\'immagine, e Kryfo non può ancora ripulire quella parte. Disattiva il movimento nella fotocamera, oppure inviane uno screenshot.';

  @override
  String get cleanPicturesOver64Mb => 'Le immagini oltre 64 MB non vengono ripulite sul telefono. Non è stato modificato niente.';

  @override
  String get cleanPicturesOver64MbDesk => 'Le immagini oltre 64 MB non vengono ripulite sul computer. Non è stato modificato niente.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo non è riuscito a leggerlo fino in fondo, quindi non lo dichiara pulito. Non è stata fatta nessuna copia.';

  @override
  String get cleanSomethingInsideIsOf => 'Dentro c\'è qualcosa di un tipo che non sa rimuovere, quindi non è stata fatta nessuna copia.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Libera un po\' di spazio e riprova. Non è stato modificato niente.';

  @override
  String get cleanTheAppThatShared => 'L\'app che l\'ha condiviso potrebbe averlo ripreso. Prova a condividerlo di nuovo.';

  @override
  String get cleanTheAppThatSharedDesk => 'Forse è stato spostato, o un\'altra app lo tiene aperto. Prova a sceglierlo di nuovo.';

  @override
  String get cleanNoAppOnThis => 'Nessuna app su questo telefono ha preso il file.';

  @override
  String get cleanCouldNotSaveIt => 'Impossibile salvarlo. Controlla che il telefono abbia spazio.';

  @override
  String get cleanCouldNotSaveItDesk => 'Impossibile salvarlo. Controlla che il computer abbia spazio.';

  @override
  String get cleanTheOriginalIsGone => 'L\'originale non c\'è più. La copia pulita resta.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android non l\'ha eliminato. Rimuovilo dalla galleria a mano.';

  @override
  String get cleanCleanCopy => 'Copia pulita';

  @override
  String get cleanShareCleanCopy => 'Condividi copia pulita';

  @override
  String get cleanSaveToGallery => 'Salva in galleria';

  @override
  String get cleanSaveToGalleryDesk => 'Salva copia pulita';

  @override
  String get commonStop => 'Interrompi';

  @override
  String get cleanReadingTheFile => 'Lettura del file';

  @override
  String get cleanCleaning => 'Pulizia';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize di $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Tutto resta su questo telefono.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Tutto resta su questo computer.';

  @override
  String get cleanAlreadyClean => 'Già pulito.';

  @override
  String get cleanClean => 'Pulito.';

  @override
  String get cleanThereWasNothingTo => 'Non c\'era niente da trovare.';

  @override
  String get cleanNothingLeftToFind => 'Non è rimasto niente da trovare.';

  @override
  String get cleanSameVideoSameQuality => 'Stesso video, stessa qualità';

  @override
  String get cleanSamePictureSameQuality => 'Stessa immagine, stessa qualità';

  @override
  String get cleanSamePicture => 'Stessa immagine';

  @override
  String cleanRemoved(Object label) {
    return '$label, non c\'è più';
  }

  @override
  String get cleanRemoved2 => 'RIMOSSO';

  @override
  String get cleanWithTheLocationInside => 'con dentro la posizione. Chiunque lo riceva conosce la tua via.';

  @override
  String get cleanWithEverythingItKnew => 'con dentro ancora tutto ciò che sapeva.';

  @override
  String get cleanOriginal => 'ORIGINALE';

  @override
  String get cleanClean2 => 'PULITO';

  @override
  String get cleanSavedToYourGallery => 'Salvato nella tua galleria.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Salvato dove hai scelto.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'Anche l\'originale è ancora lì, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'L\'originale è ancora dov\'era, $what Kryfo non può rimuoverlo da qui, quindi eliminalo nell\'app da cui proviene.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Elimina l\'originale';

  @override
  String get cleanKeepBoth => 'Tieni entrambi';

  @override
  String get commonDone => 'Fatto';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID TI CHIEDERÀ DI CONFERMARE';

  @override
  String get contactYourNameForThem => 'Soprannome del contatto';

  @override
  String get contactStaysOnThisPhone => 'Resta su questo telefono. Il contatto non lo vede mai.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Resta su questo computer. Il contatto non lo vede mai.';

  @override
  String get contactClear => 'Rimuovi';

  @override
  String get contactMessage => 'Scrivi';

  @override
  String get contactKeysVerified => 'Chiavi verificate';

  @override
  String get contactVerifyKeys => 'Verifica chiavi';

  @override
  String get contactVouches => 'Referenze';

  @override
  String get contactUnmute => 'Riattiva';

  @override
  String get contactMute => 'Silenzia';

  @override
  String get contactUnpin => 'Sfissa';

  @override
  String get contactPinToTop => 'Fissa in alto';

  @override
  String get contactArchive => 'Archivia';

  @override
  String get contactOutOfTheList => 'Fuori dall\'elenco finché non ti riscrive';

  @override
  String contactBlock(Object name) {
    return 'Bloccare $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'I suoi messaggi non arrivano più. Non riceve nessun avviso.';

  @override
  String get contactDeleteChat => 'Elimina chat';

  @override
  String get contactMessagesAndContactGone => 'Messaggi e contatto, eliminati da questo telefono';

  @override
  String get contactMessagesAndContactGoneDesk => 'Messaggi e contatto, eliminati da questo computer';

  @override
  String get contactDeleteThisChat => 'Eliminare questa chat?';

  @override
  String get contactEveryMessageAndThe => 'Ogni messaggio e il contatto, eliminati da questo telefono. Al contatto non viene inviato niente.';

  @override
  String get contactEveryMessageAndTheDesk => 'Ogni messaggio e il contatto, eliminati da questo computer. Al contatto non viene inviato niente.';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get contactDeleted => 'Eliminata';

  @override
  String get contactToday => 'Oggi';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '$count giorno',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '$count mese',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: '$count anno',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Verificato';

  @override
  String get contactChatting => 'In chat da';

  @override
  String get contactNothingSharedYet => 'Ancora niente di condiviso';

  @override
  String contactSharedMedia(Object count) {
    return 'Media condivisi · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Sblocca il badge';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Manuale · niente badge';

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
        'supporter': 'Il tuo precedente pagamento in bitcoin è stato rilevato · badge sostenitore sbloccato',
        'patron': 'Il tuo precedente pagamento in bitcoin è stato rilevato · badge mecenate sbloccato',
        'guardian': 'Il tuo precedente pagamento in bitcoin è stato rilevato · badge custode sbloccato',
        'other': 'Il tuo precedente pagamento in bitcoin è stato rilevato · badge sostenitore sbloccato',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Sostieni';

  @override
  String get donateKeepKryfo => 'Mantieni Kryfo *indipendente*';

  @override
  String get donateNoAdsNoInvestors => 'Niente pubblicità, niente investitori, niente da vendere. Va avanti con quello che danno i sostenitori.';

  @override
  String get donateBackItAnonymouslyBadge => 'Sostienilo in modo anonimo. Badge solo se vuoi.\n*Ogni funzione per la privacy è gratuita.*';

  @override
  String get donateAuditTitle => 'Aiuta a finanziare un audit di sicurezza';

  @override
  String get donateAuditLine => 'Le donazioni fatte qui vanno a un audit indipendente. Il rapporto completo sarà pubblico.';

  @override
  String get donateCard => 'Carta';

  @override
  String get donateCardOneTime => 'Una donazione singola dal tuo browser. L’importo lo scegli tu.';

  @override
  String get donateCardMarios => 'I pagamenti con carta vanno direttamente a Marios finché il nostro host fiscale non sarà pronto.';

  @override
  String get donateCardSeesName => 'La società di pagamento vede il tuo nome. Le criptovalute sono l’opzione privata.';

  @override
  String get donateCardPay => 'Paga con carta';

  @override
  String get donateNoBitcoinCard => 'Niente bitcoin? Paga con carta';

  @override
  String get donateCardNoBadge => 'Le donazioni con carta non sbloccano il badge.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Indirizzo $coinName · confrontalo con il tuo wallet';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Indirizzo copiato · rimosso tra 60 s';

  @override
  String get donateCopyAddress => 'Copia indirizzo';

  @override
  String get donateBitcoinIsVerifiedBy => 'I bitcoin vengono verificati dal nostro nodo, quindi il badge si sblocca da solo appena arriva il pagamento.';

  @override
  String get donateWeCanTVerify => 'Non possiamo verificare questa blockchain senza chiedere di te a un servizio esterno, quindi non lo facciamo. Invia pure se vuoi. Non sblocca nessun badge.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'I badge bitcoin richiedono Privato';

  @override
  String get donateSwitchToOnion => 'Passa a Privato';

  @override
  String get donatePayWithBitcoin => 'Paga in bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Badge a partire da \$20';

  @override
  String get donateShowTheAddress => 'Mostra l\'indirizzo';

  @override
  String donateReviewAmount(String amount) {
    return '$amount da pagare in bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Cosa dà il badge';

  @override
  String get donateGivesMark => 'Un segno accanto al tuo nome. Scegli tu chi lo vede, se qualcuno.';

  @override
  String get donateGivesReceipt => 'Una ricevuta firmata salvata su questo telefono. Prova il badge senza alcun account.';

  @override
  String get donateGivesReceiptDesk => 'Una ricevuta firmata salvata su questo computer. Prova il badge senza alcun account.';

  @override
  String get donateGivesFree => 'Ogni funzione per la privacy resta gratuita, con o senza badge.';

  @override
  String get donateAddressOnTap => 'L\'indirizzo viene creato quando tocchi qui sotto. Resta tuo per un\'ora, quindi se torni ritrovi lo stesso.';

  @override
  String get donateBitcoinBusy => 'Bitcoin è sovraccarico in questo momento. Riprova più tardi o paga con carta.';

  @override
  String get donateBusyPlainAddress => 'Puoi comunque inviare bitcoin all\'indirizzo qui sotto. Non dà il badge.';

  @override
  String get donateSameAddressAgain => 'È l\'indirizzo che hai aperto prima. Se hai già inviato, aspetta qui.';

  @override
  String get donateReachingThePaymentService => 'Contatto il servizio di pagamento via Tor…';

  @override
  String get donateThisCanTakeUp => 'Può richiedere un paio di minuti';

  @override
  String donateSThisCanTake(Object waited) {
    return '$waited s · può richiedere un paio di minuti';
  }

  @override
  String get donateUseTheAddressInstead => 'Usa l\'indirizzo';

  @override
  String get donateThePaymentServiceIs => 'Il servizio di pagamento è un onion, e solo Privato può raggiungerlo. Non è stato inviato niente.';

  @override
  String get donateTorWasSlowTo => 'Tor ci ha messo troppo a raggiungere il servizio di pagamento. Puoi donare all\'indirizzo qui sotto, solo che il badge non si sbloccherà in automatico. Riprova più tardi per il badge.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'Il servizio di pagamento ha problemi in questo momento. Puoi comunque donare all\'indirizzo qui sotto, solo che il badge non si sbloccherà in automatico. Riprova più tardi per il badge.';

  @override
  String get commonTryAgain => 'Riprova';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Invia esattamente questo importo · scade tra $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Apri wallet';

  @override
  String get donateThisScreenUpdatesItself => 'Questa schermata si aggiorna appena il pagamento viene rilevato.\nTienila aperta. Non si salva niente, niente ti identifica.';

  @override
  String get donateWatchingTheChainFor => 'Controllo la blockchain per il tuo pagamento';

  @override
  String get donateThisInvoiceExpired => 'Questa fattura è scaduta';

  @override
  String get donateInvoicesTimeOutIf => 'Le fatture scadono. Se hai già inviato il pagamento, tieni aperta questa schermata: chiediamo di nuovo al servizio ogni minuto per un po\', e la prossima volta che apri Sostieni. Creane una nuova quando vuoi.';

  @override
  String get donateNewInvoice => 'Nuova fattura';

  @override
  String get donateIPaidCheckAgain => 'Ho pagato, ricontrolla';

  @override
  String get donateNoWallet => 'Nessuna app su questo telefono apre i link bitcoin. Copia invece l’indirizzo.';

  @override
  String get donateChecking => 'Controllo…';

  @override
  String get donateNotSeenYet => 'Non ancora visto. Un pagamento può metterci qualche minuto a comparire.';

  @override
  String get donatePaymentConfirmed => 'Pagamento confermato';

  @override
  String get donateThankYouForKeeping => 'Grazie per mantenere Kryfo indipendente.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificato on-chain. Ora sei tra i sostenitori. Nessuno può togliertelo.',
        'patron': 'Verificato on-chain. Ora sei tra i mecenati. Nessuno può togliertelo.',
        'guardian': 'Verificato on-chain. Ora sei tra i custodi. Nessuno può togliertelo.',
        'other': 'Verificato on-chain. Ora sei tra i sostenitori. Nessuno può togliertelo.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificato on-chain. Grazie di aver donato ancora. Il tuo badge da sostenitore resta.',
        'patron': 'Verificato on-chain. Grazie di aver donato ancora. Il tuo badge da mecenate resta.',
        'guardian': 'Verificato on-chain. Grazie di aver donato ancora. Il tuo badge da custode resta.',
        'other': 'Verificato on-chain. Grazie di aver donato ancora. Il tuo badge da sostenitore resta.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Mostra il mio badge';

  @override
  String get donateJustGladToHelp => 'Felice di aiutare';

  @override
  String get gettingMessagesAlwaysOn => 'Sempre attivo';

  @override
  String get gettingMessagesMostPrivate => 'Il più privato';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Consuma più batteria di tutti.\nImmediato, e niente esce da Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Consuma più batteria di tutti.\nImmediato su Veloce.';

  @override
  String get gettingMessagesCheckIns => 'Controlli';

  @override
  String get gettingMessagesLightest => 'Il più leggero';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo controlla ogni 15 minuti, quindi i messaggi possono arrivare in ritardo.\nLeggero sulla batteria.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Un avviso generico, senza mittente né testo';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Mostra il testo dei messaggi nelle notifiche, anche mentre Kryfo è bloccato.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Quando il telefono resta fermo, Android distanzia di più i controlli. La riga sopra mostra l\'ultimo reale. Mentre Kryfo è aperto, resta connesso.';

  @override
  String get groupChatJumpToTheNewest => 'Vai ai più recenti';

  @override
  String get groupChatYou => 'Tu';

  @override
  String get groupChatVoiceMessage => 'Messaggio vocale';

  @override
  String get groupChatQuotedPhoto => 'Foto';

  @override
  String get groupChatMessageUnavailable => 'Messaggio non disponibile';

  @override
  String get groupChatTorIsNotUp => 'Tor non è ancora connesso · nessuna anteprima del link';

  @override
  String get groupChatCouldnTReachIt => 'Pagina irraggiungibile · nessuna anteprima del link';

  @override
  String get groupChatNoTitleCameBack => 'Questa pagina non ha un titolo · nessuna anteprima del link';

  @override
  String get groupChatCouldnTFetchIt => 'Impossibile caricare l’anteprima';

  @override
  String get groupChatCamera => 'Fotocamera';

  @override
  String get groupChatGallery => 'Galleria';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'Gif dal telefono';

  @override
  String get groupChatGifFromPhoneDesk => 'Gif dal computer';

  @override
  String get groupChatCouldNotReadThat => 'Impossibile leggere il file';

  @override
  String get groupChatGifTooBig8 => 'Gif troppo grande · max 8 mb';

  @override
  String get groupChatCouldNotCleanThat => 'Impossibile ripulire la gif';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Impossibile ripulire il video';

  @override
  String get groupChatToday => 'Oggi';

  @override
  String get groupChatYesterday => 'Ieri';

  @override
  String get groupChatYou2 => 'Tu';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questa chat ha già $countString messaggi fissati',
      one: 'Questa chat ha già $countString messaggio fissato',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Sfissare questo messaggio?';

  @override
  String get groupChatPinThisMessage => 'Fissare questo messaggio?';

  @override
  String get groupChatItLeavesThePinned => 'Esce dall\'elenco dei fissati per tutti qui.';

  @override
  String get groupChatItGoesUnderThe => 'Va tra i fissati in cima alla chat, per tutti qui.';

  @override
  String get groupChatUnpin => 'Sfissa';

  @override
  String get groupChatPinIt => 'Fissalo';

  @override
  String get groupChatNotNow => 'Non ora';

  @override
  String get groupChatSaved => 'Salvato';

  @override
  String get groupChatRemovedFromSaved => 'Tolto dai salvati';

  @override
  String get groupChatForwardTo => 'Inoltra a';

  @override
  String get groupChatNoContactsToForward => 'Nessun contatto a cui inoltrare';

  @override
  String get groupChatEditMessage => 'Modifica messaggio';

  @override
  String get groupChatUnsendMessage => 'Ritira messaggio';

  @override
  String get groupChatItDisappearsWithNo => 'Viene eliminato per tutti.';

  @override
  String get groupChatUnsend => 'Ritira';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Questa stanza e tutto ciò che contiene spariscono tra $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Messaggi a tempo · spariscono dopo $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Gruppo creato. Saluta.';

  @override
  String get groupChatNoMessagesYet => 'Ancora nessun messaggio.';

  @override
  String get groupChatEveryoneHereReads => 'Tutti qui leggono quello che scrivi.';

  @override
  String get groupChatNobodyHereYet => 'Non c\'è ancora nessuno.';

  @override
  String get groupChatShareTheRoomLink => 'Condividi il link della stanza. Chi entra legge ciò che viene scritto da quel momento in poi.';

  @override
  String get groupChatNobodyToReadIt => 'Non c\'è nessun altro qui a leggerlo.';

  @override
  String get groupChatThisMessageCanT => 'Questo messaggio non si può mostrare';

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
    return '$s g';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString presenti',
      one: '$time · $countString presente',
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
      other: '$countString membri',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Cerca in questa chat';

  @override
  String groupChatReplyingTo(Object name) {
    return 'In risposta a $name';
  }

  @override
  String get groupChatReplyingToYou => 'In risposta a te';

  @override
  String get groupChatOpenTheCamera => 'Apri la fotocamera';

  @override
  String get groupChatMessage => 'Messaggio';

  @override
  String get groupChatSupporter => 'Sostenitore';

  @override
  String get groupChatEdited => 'Modificato';

  @override
  String get groupChatTapToRetry => '! Tocca per riprovare';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Inviato · $haveString su $countString l’hanno ricevuto',
      one: 'Inviato · $haveString su $countString l’ha ricevuto',
      zero: 'Inviato · in viaggio',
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
      other: 'Inviato · $countString non l’hanno ricevuto',
      one: 'Inviato · $countString non l’ha ricevuto',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Rispondi';

  @override
  String get groupChatPin => 'Fissa';

  @override
  String get groupChatUnsave => 'Togli dai salvati';

  @override
  String get groupChatForward => 'Inoltra';

  @override
  String get groupInfoGroup => 'Gruppo';

  @override
  String get groupInfoRenameGroup => 'Rinomina gruppo';

  @override
  String get groupInfoRename => 'Rinomina';

  @override
  String get groupInfoNoContactsToAdd => 'Nessuno da aggiungere';

  @override
  String get groupInfoCouldNotAdd => 'Impossibile aggiungere';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Rimuovere $haloId?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Non riceverà più messaggi da questo gruppo.';

  @override
  String get groupInfoResetLink => 'Reimposta link';

  @override
  String get groupInfoResetTheRoomLink => 'Reimpostare il link della stanza?';

  @override
  String get groupInfoResetLinkLine => 'Il vecchio link smette di funzionare. Chi è nella stanza resta e riceve il nuovo link.';

  @override
  String get groupInfoRemoveRoomLine => 'Può rientrare con il link della stanza. Reimposta il link e non potrà più farlo. Chi è ancora nella stanza riceve quello nuovo.';

  @override
  String get groupInfoRemoveAndResetLink => 'Rimuovi e reimposta link';

  @override
  String get groupInfoCouldNotResetLink => 'Impossibile reimpostare il link';

  @override
  String get roomLinkNewLinkTheOld => 'Nuovo link. Quello vecchio non funziona più.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Un gruppo può avere al massimo $countString persone',
      one: 'Un gruppo può avere al massimo $countString persona',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Rimuovi';

  @override
  String get groupInfoClearChat => 'Svuotare la chat?';

  @override
  String get groupInfoEveryMessageHereIs => 'Ogni messaggio qui viene cancellato da questo telefono. Svuota solo la tua copia, gli altri membri tengono la loro.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Ogni messaggio qui viene cancellato da questo computer. Svuota solo la tua copia, gli altri membri tengono la loro.';

  @override
  String get groupInfoClear => 'Svuota';

  @override
  String get groupInfoChatCleared => 'Chat svuotata';

  @override
  String get groupInfoLeaveRoom => 'Uscire dalla stanza?';

  @override
  String get groupInfoLeaveGroup => 'Uscire dal gruppo?';

  @override
  String get groupInfoEverythingInItIs => 'Tutto ciò che contiene viene cancellato subito da questo telefono, e la chiave che hai usato qui sparisce per sempre.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Tutto ciò che contiene viene cancellato subito da questo computer, e la chiave che hai usato qui sparisce per sempre.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Non fai più parte di $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Non riceverai più i suoi messaggi, e tutto ciò che contiene viene cancellato da questo telefono.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Non riceverai più i suoi messaggi, e tutto ciò che contiene viene cancellato da questo computer.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Non riceverai più i suoi messaggi, e tutto ciò che contiene viene cancellato da questo telefono. Sei l\'admin, quindi dopo che esci nessuno potrà cambiare chi ne fa parte né rinominarlo.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Non riceverai più i suoi messaggi, e tutto ciò che contiene viene cancellato da questo computer. Sei l\'admin, quindi dopo che esci nessuno potrà cambiare chi ne fa parte né rinominarlo.';

  @override
  String get groupInfoLeaveRoomMaker => 'Tutto ciò che contiene viene cancellato subito da questo telefono, e la chiave che hai usato qui sparisce per sempre. Hai creato tu questa stanza, quindi il suo link non farà più entrare nessuno.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Tutto ciò che contiene viene cancellato subito da questo computer, e la chiave che hai usato qui sparisce per sempre. Hai creato tu questa stanza, quindi il suo link non farà più entrare nessuno.';

  @override
  String get groupInfoLeave => 'Esci';

  @override
  String get groupInfoGroupInfo => 'Info gruppo';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membri',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Admin';

  @override
  String get groupInfoMembers2 => 'Membri';

  @override
  String get groupInfoInvite => 'Invita';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get groupInfoYou => 'Tu';

  @override
  String get groupInfoRemoveFromGroup => 'Rimuovi dal gruppo';

  @override
  String get groupInfoWallpaper => 'Sfondo';

  @override
  String get groupInfoSharedMedia => 'Media condivisi';

  @override
  String get groupInfoLeaveRoom2 => 'Esci dalla stanza';

  @override
  String get groupInfoLeaveGroup2 => 'Esci dal gruppo';

  @override
  String get groupInfoAddMembers => 'Aggiungi membri';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Aggiungi $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Sei @$h';
  }

  @override
  String get handlePublicHandle => 'Nome utente pubblico';

  @override
  String get handleOptionalYourThreeWords => 'Facoltativo. Le tue tre parole funzionano comunque.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Una riga su di te · facoltativa';

  @override
  String get handleClaiming => 'Registrazione…';

  @override
  String get handleClaimThisHandle => 'Registra questo nome utente';

  @override
  String get handleAnyoneWithThisLink => 'Chiunque abbia questo link può iniziare una chat privata con te. Contiene il tuo invito e nient\'altro.';

  @override
  String get handleLinkCopied => 'Link copiato';

  @override
  String get handleDeleteThisHandle => 'Rimuovi il mio @name';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Rimuovere @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo smette di inviarlo. I tuoi contatti vedranno il nome che ti hanno dato, o le tue tre parole, appena il loro telefono controlla.';

  @override
  String get handleDeleteYes => 'Rimuovi il mio @name';

  @override
  String get handleDeleting => 'Rimozione…';

  @override
  String get handleChecking => 'Controllo…';

  @override
  String get handleAvailable => 'Disponibile';

  @override
  String get handleAlreadyTaken => 'Già preso';

  @override
  String get handleNameRule => 'Da 5 a 20 caratteri: a-z, 0-9 o _';

  @override
  String get handleWhatAHandleDoes => 'A cosa serve un nome utente';

  @override
  String get handleAnyoneWhoKnowsIt => 'Chiunque lo conosca può chiedere di scriverti. La pagina contiene il tuo invito e la riga che hai scritto, nient\'altro, e non registra chi la legge. Puoi eliminarlo quando vuoi.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle non è tuo su questo telefono';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle non è tuo su questo computer';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'Il registro lo associa a un\'altra chiave, molto probabilmente un\'identità che questo telefono aveva prima di un ripristino. Chi aggiunge @$handle non raggiunge te. Non si può liberare né aggiornare da qui. Scegli un altro nome.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'Il registro lo associa a un\'altra chiave, molto probabilmente un\'identità che questo computer aveva prima di un ripristino. Chi aggiunge @$handle non raggiunge te. Non si può liberare né aggiornare da qui. Scegli un altro nome.';
  }

  @override
  String get handleForgetItOnThis => 'Dimenticalo su questo telefono';

  @override
  String get handleForgetItOnThisDesk => 'Dimenticalo su questo computer';

  @override
  String get homeAddAContact => 'Aggiungi un contatto';

  @override
  String get commonSettings => 'Impostazioni';

  @override
  String get homeYourKryfo => 'Il tuo Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'un\'ora';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ore',
      one: '$countString ora',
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
      other: '$countString minuti',
      one: '$countString minuto',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo è offline';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor non riesce a connettersi da $howLong. Finché non ci riesce, non può arrivare né partire niente.';
  }

  @override
  String get homeReconnecting => 'Riconnessione';

  @override
  String get homeReconnect => 'Riconnetti';

  @override
  String get homeWhatIsWrong => 'Cosa non va';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo farà un controllo ogni 15 minuti';

  @override
  String get homeYourPhoneKeepsStopping => 'Il telefono continua a fermare Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Oggi ha chiuso Kryfo tre volte, quindi i messaggi sono arrivati in ritardo o sono rimasti in attesa. I controlli resistono a questo: Kryfo si sveglia ogni 15 minuti invece di restare connesso.';

  @override
  String get homeSwitchToCheckIns => 'Passa ai controlli';

  @override
  String get homeNotNow => 'Non ora';

  @override
  String get homeNotificationsAreOff => 'Notifiche disattivate';

  @override
  String get homeAndroidIsBlockingThem => 'Android le sta bloccando, quindi mentre Kryfo è chiuso non ti arriva niente. I messaggi arrivano comunque quando lo apri.';

  @override
  String get homeCouldnTOpenIt => 'Non si è aperto. Cerca Kryfo nelle impostazioni del telefono';

  @override
  String get homeTurnThemOn => 'Attivale';

  @override
  String get homeLeaveThemOff => 'Lasciale spente';

  @override
  String get homeKeepWaiting => 'Aspetta ancora';

  @override
  String get homeFirstRunBridgeHint => 'Ancora in connessione? Connettiti una volta tramite una VPN, oppure incolla dei bridge.';

  @override
  String get homeOffline => 'Offline';

  @override
  String get homeWaiting => 'In attesa';

  @override
  String get homeNothingWaitingToSend => 'Niente in attesa di invio';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString in attesa · partono quando torni online',
      one: '$countString in attesa · parte quando torni online',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Le tue chat appariranno qui';

  @override
  String get homeScanTheirCodeSend => 'Scansiona il suo codice, mandagli un link o scrivi il @nome utente che ti ha dato.';

  @override
  String get homeScanTheirCodeSendDesk => 'Mandagli un link o scrivi il @nome utente che ti ha dato.';

  @override
  String get homeAddSomeone => 'Aggiungi qualcuno';

  @override
  String get homeArchived => 'Archiviate';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chat',
      one: '$countString chat',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Gruppi';

  @override
  String get homeRoom => 'Stanza';

  @override
  String get homeNew => 'Nuovo';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · stanza scaduta';
  }

  @override
  String get homeMentionedYou => 'Ti ha menzionato';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membri',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Sostenitore';

  @override
  String get homeUnmute => 'Riattiva';

  @override
  String get homeMute => 'Silenzia';

  @override
  String get homeArchive => 'Archivia';

  @override
  String get homeDeleteChat => 'Elimina chat';

  @override
  String get homeMessagesAndContactGone => 'Messaggi e contatto, eliminati da questo telefono';

  @override
  String get homeMessagesAndContactGoneDesk => 'Messaggi e contatto, eliminati da questo computer';

  @override
  String get homeDeleteThisChat => 'Eliminare questa chat?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Tutti i messaggi con $c vengono eliminati, e non sarà più un tuo contatto. Svuota solo questo telefono. La copia dell\'altra persona resta sua. Se ti riscrive, finisce nelle richieste.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Tutti i messaggi con $c vengono eliminati, e non sarà più un tuo contatto. Svuota solo questo computer. La copia dell\'altra persona resta sua. Se ti riscrive, finisce nelle richieste.';
  }

  @override
  String get homeQueued => 'In coda';

  @override
  String get homeBlocked => 'Bloccato';

  @override
  String get homeRoomInvite => 'Invito a una stanza';

  @override
  String get homeNow => 'Ora';

  @override
  String homeM(Object inMinutes) {
    return '$inMinutes min';
  }

  @override
  String homeH(Object inHours) {
    return '$inHours h';
  }

  @override
  String get homeYesterday => 'Ieri';

  @override
  String homeD(Object inDays) {
    return '$inDays g';
  }

  @override
  String get homeNoteToSelf => 'Note';

  @override
  String get homeOnlyOnThisPhone => 'Solo su questo telefono';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Solo su questo computer';

  @override
  String get homeSaved => 'Salvati';

  @override
  String get homeKeptFromEveryChat => 'Conservati da tutte le chat';

  @override
  String get homeRequests => 'Richieste';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString persone vogliono contattarti',
      one: '$countString persona vuole contattarti',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b l\'ha ricevuto, ma $c non è raggiungibile';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c l\'ha ricevuto, ma $b non è raggiungibile';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b e $c ora hanno il biglietto l\'uno dell\'altro';
  }

  @override
  String get introduceCouldNotReachEither => 'Nessuno dei due è raggiungibile. Riprova più tardi';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Presenta $peerName a...';
  }

  @override
  String get introduceBothOfThemGet => 'Ognuno riceve il biglietto dell\'altro. Nessuno dei due vede il soprannome che hai dato all\'altro.';

  @override
  String get introduceNoOneElseTo => 'Ancora nessun altro da presentare. Prima aggiungi un altro contatto.';

  @override
  String get introduceANoteLikeMy => 'Una nota, tipo «mio cugino» (facoltativa)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Presentazioni rimaste questa settimana: $leftString su $maxString',
      one: 'Presentazioni rimaste questa settimana: $leftString su $maxString',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Nessuna presentazione rimasta. La prossima si libera $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Presenta';

  @override
  String get keyVerificationSafetyNumber => 'Numero di sicurezza';

  @override
  String get keyVerificationNewNumber => 'Il codice di sicurezza è cambiato mentre questa pagina era aperta. Questo è il nuovo numero: confrontalo di nuovo.';

  @override
  String get keyVerificationKeyMoved => 'Il codice di sicurezza è appena cambiato. Confronta il nuovo numero.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Ancora nessuna chiave da $peerName. Il numero compare qui appena ti avrà scritto.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Con $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Confronta tutti i 12 gruppi con $peerName, di persona o durante una chiamata di cui ti fidi. Se ogni gruppo corrisponde, non c\'è nessuno in mezzo e i vostri messaggi sono solo per voi due.';
  }

  @override
  String get keyVerificationOtherChannel => 'Puoi confrontarlo anche per iscritto: invialo tramite un canale diverso da Kryfo, come l\'email o un\'altra app di messaggi.';

  @override
  String get keyVerificationVerified => 'Verificato';

  @override
  String get keyVerificationMarkAsVerified => 'Segna come verificato';

  @override
  String get lockFileThatPasswordDoesNot => 'Questa password non lo apre.';

  @override
  String get lockFileThisFileIsDamaged => 'Questo file è danneggiato.';

  @override
  String get lockFileThisFileWasLocked => 'Questo file è stato protetto con una chiave, non con una password.';

  @override
  String get lockFileThisIsNotA => 'Questo non è un file protetto.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Memoria libera insufficiente in questo momento.';

  @override
  String get lockFileStopped => 'Interrotto.';

  @override
  String get lockFileItNeedsAPassword => 'Serve una password.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo non è riuscito a leggere o scrivere il file.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Controlla maiuscole e spazi. Nessuno può reimpostarla.';

  @override
  String get lockFileItMayHaveBeen => 'Potrebbe essersi interrotto durante il trasferimento. Chiedi che te lo rimandino. Non è stato salvato niente.';

  @override
  String get lockFileItOpensWithThe => 'Si apre con il file della chiave della persona a cui era destinato, con lo strumento age su un computer. Kryfo apre quelli con password.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo apre i file protetti con age. Di solito finiscono in .age.';

  @override
  String get lockFileCloseAFewApps => 'Chiudi qualche app e riprova. Il controllo della password richiede qualche centinaio di megabyte per un momento.';

  @override
  String get lockFileNothingWasSaved => 'Non è stato salvato niente.';

  @override
  String get lockFileTypeOneOrLet => 'Scrivine una, o lascia che Kryfo suggerisca quattro parole.';

  @override
  String get lockFileTheAppThatHolds => 'L\'app che lo contiene potrebbe averlo ripreso. Sceglilo di nuovo.';

  @override
  String get lockFileHidePassword => 'Nascondi password';

  @override
  String get lockFileShowPassword => 'Mostra password';

  @override
  String get lockFileChangeFile => 'Cambia file';

  @override
  String get lockFileChange => 'Cambia';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize di $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Tutto resta su questo telefono.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Tutto resta su questo computer.';

  @override
  String get lockFileCouldNotMakeOne => 'Impossibile generarla. Scrivine una tua.';

  @override
  String get lockFileWriteItDownBefore => 'Annotala da qualche parte prima di proteggere il file';

  @override
  String get lockFileNoAppOnThis => 'Nessuna app su questo telefono ha preso il file.';

  @override
  String get linkNoAppOpens => 'Nessuna app su questo telefono apre questo link.';

  @override
  String get linkNoAppOpensDesk => 'Nessuna app su questo computer apre questo link.';

  @override
  String get placeStubLocation => 'Posizione';

  @override
  String get lockFileSaved => 'Salvato';

  @override
  String get lockFileCouldNotSaveIt => 'Impossibile salvarlo lì. Prova un\'altra cartella.';

  @override
  String get lockFileLocked => 'Protetto';

  @override
  String get lockFileLockAFile => 'Proteggi un file';

  @override
  String get lockFileMixingThePassword => 'Elaborazione password';

  @override
  String get lockFileLocking => 'Protezione';

  @override
  String get lockFileSaveToFiles => 'Salva in File';

  @override
  String get lockFileSaveToFilesDesk => 'Salva file';

  @override
  String get lockFileLockFile => 'Proteggi file';

  @override
  String get lockFileOnePassword => 'Una password.';

  @override
  String get lockFileNothingElseOpensIt => 'Nient\'altro lo apre.';

  @override
  String get lockFileFile => 'File';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · da File';
  }

  @override
  String get lockFileFromFiles2 => 'Da File';

  @override
  String get lockFilePassword => 'Password';

  @override
  String get lockFileSuggestFourWords => 'Suggerisci quattro parole';

  @override
  String get lockFileTypeItAgain => 'Riscrivila';

  @override
  String get lockFileTheTwoDoNot => 'Le due non coincidono ancora.';

  @override
  String get lockFileHideTheFileName => 'Nascondi il nome del file';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Si chiamerà «$name». Di\' a chi lo riceve che tipo di file è.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Già il nome può dire cosa c\'è dentro.';

  @override
  String get lockFileAnyoneWithThePassword => 'Chiunque abbia la password può aprirlo, in Kryfo o su qualsiasi computer con lo strumento gratuito age. Se la dimentichi, il file è perso per sempre. Nessuno può reimpostarla.';

  @override
  String get lockFileLocked2 => 'Protetto.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Solo la password lo apre.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · sicuro da mandare per email o mettere su una chiavetta USB';
  }

  @override
  String get lockFileNoKryfoOnThe => 'Niente Kryfo dall\'altra parte? Su un computer:';

  @override
  String get lockFileItAsksForThe => 'Chiede la password. age è gratuito su age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Troppi tentativi · $lockState s';
  }

  @override
  String get lockNotIt => 'Non è questo';

  @override
  String get lockYourPin => 'Il tuo PIN';

  @override
  String get lockUseFingerprint => 'Usa l\'impronta';

  @override
  String get lockSetupUnlockWithFingerprint => 'Sbloccare con l\'impronta?';

  @override
  String get lockSetupThePinStillWorks => 'Il PIN funziona sempre, quando vuoi. Questo è solo più veloce.';

  @override
  String get lockSetupUseFingerprint => 'Usa l\'impronta';

  @override
  String get lockSetupTurningOn => 'Attivazione…';

  @override
  String get lockSetupPinOnly => 'Solo PIN';

  @override
  String get lockSetupOnceMore => 'Ancora una volta';

  @override
  String get lockSetupSetAPin => 'Imposta un PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Erano diversi. Da capo.';

  @override
  String get lockSetupTheSameFourDigits => 'Le stesse cifre, di nuovo';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Quattro cifre o più, quelle che vuoi, purché le ricordi';

  @override
  String get modesFast => 'Veloce';

  @override
  String get modesNotChanged => 'La modalità non è cambiata. Riprova.';

  @override
  String get modesSwitching => 'Cambio…';

  @override
  String get modesSpeed => 'Velocità';

  @override
  String get modesPrivacy => 'e privacy';

  @override
  String get movedWipeThisPhone => 'Cancellare Kryfo da questo telefono?';

  @override
  String get movedWipeThisPhoneDesk => 'Cancellare Kryfo da questo computer?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Tutto ciò che Kryfo conserva qui viene cancellato: i messaggi, i contatti, le chiavi. L\'altro dispositivo li tiene tutti. Non si può annullare.';

  @override
  String get movedWipeIt => 'Cancella';

  @override
  String get movedNotMovingAfterAll => 'Alla fine non ti trasferisci?';

  @override
  String get movedOnlyDoThisIf => 'Fallo solo se il backup non è mai stato importato da nessuna parte. Se lo è stato, ora due dispositivi hanno la stessa identità, e i messaggi inizieranno a perdersi su entrambi.';

  @override
  String get movedIMStayingHere => 'Resto qui';

  @override
  String get movedStayingHere => 'Resto qui';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Ora Kryfo si chiude. Tocca l\'icona per riaprirlo come $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Ora Kryfo si chiude. Avvialo di nuovo per aprirlo come $myId.';
  }

  @override
  String get movedReopenKryfo => 'Riapri Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'Questo Kryfo si è trasferito';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId ora è su un altro dispositivo. Questo telefono può ancora mostrare ciò che c\'era, ma non ci arriverà più niente di nuovo, e qualsiasi cosa invii da qui non arriverà a nessuno.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId ora è su un altro dispositivo. Questo computer può ancora mostrare ciò che c\'era, ma non ci arriverà più niente di nuovo, e qualsiasi cosa invii da qui non arriverà a nessuno.';
  }

  @override
  String get movedKeepItToRead => 'Tienilo per leggere';

  @override
  String get movedWipeThisPhone2 => 'Cancella Kryfo da questo telefono';

  @override
  String get movedWipeThisPhone2Desk => 'Cancella Kryfo da questo computer';

  @override
  String get movedIMNotMoving => 'Alla fine non mi trasferisco';

  @override
  String get myKryfoAHandleIs3 => 'Un nome utente ha da 3 a 20 lettere, cifre o _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Invito copiato · rimosso tra 60 s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Aggiungimi su Kryfo';

  @override
  String get myKryfoAddSomeone => 'Aggiungi qualcuno';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo non scansiona i tuoi contatti, ed è proprio questo il punto.';

  @override
  String get myKryfoIfThisLinkEnds => 'Se questo link finisce dove non volevi, reimpostalo nelle impostazioni. A quel punto chi ce l\'ha avrà bisogno di uno nuovo.';

  @override
  String get myKryfoWayQr => 'Mostra un codice QR';

  @override
  String get myKryfoWayQrLine => 'Ideale quando siete insieme';

  @override
  String get myKryfoWayCode => 'Detta un codice';

  @override
  String get myKryfoWayCodeLine => 'Otto cifre, dieci minuti';

  @override
  String get myKryfoWayLink => 'Invia un link';

  @override
  String get myKryfoWayLinkLine => 'In qualsiasi app di messaggi';

  @override
  String get myKryfoWayIntro => 'Fatti presentare';

  @override
  String get myKryfoWayIntroLine => 'Qualcuno che conoscete entrambi';

  @override
  String get myKryfoWayName => 'Scrivi il suo @nome';

  @override
  String get myKryfoWayNameLine => 'Funziona se ne ha registrato uno';

  @override
  String get myKryfoMakeACode => 'Crea un codice';

  @override
  String get myKryfoAlreadyShareAFriend => 'Avete già un amico in comune su Kryfo? Può presentarvi dalla sua chat, e saltate la richiesta.';

  @override
  String get myKryfoHandleCopied => 'Nome utente copiato';

  @override
  String get myKryfoPointYourPhonesAt => 'Puntate i telefoni l\'uno verso l\'altro. Niente passa da un server.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'L\'altra persona scansiona questo codice con il telefono. Niente passa da un server.';

  @override
  String get myKryfoScanTheirsInstead => 'Scansiona il suo';

  @override
  String get myKryfoTheyReadYouA => 'Ti legge un codice';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Il tuo link compare appena ti connetti';

  @override
  String get myKryfoTheLinkCarriesYour => 'Il link contiene le tue tre parole, il tuo indirizzo e le chiavi per iniziare una chat. Funziona finché non lo reimposti nelle impostazioni.';

  @override
  String get myKryfoSendTheLink => 'Invia il link';

  @override
  String get myKryfoAsACard => 'Come biglietto';

  @override
  String get myKryfoAnImageWithThe => 'Un\'immagine con il qr';

  @override
  String get myKryfoAsAFile => 'Come file';

  @override
  String get myKryfoContactFile => 'File contatto';

  @override
  String get myKryfoTheLookupAsksFor => 'La ricerca invia solo quel nome e niente su di te. Il tuo primo messaggio arriva comunque come richiesta.';

  @override
  String get myKryfoLooking => 'Ricerca…';

  @override
  String get myKryfoFindThem => 'Trova';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Il tuo indirizzo compare appena ti connetti';

  @override
  String get myKryfoAPublicHandle => 'Un nome utente pubblico';

  @override
  String get myKryfoPutItInA => 'Mettilo in una bio. Chiunque lo conosca può trovarti.';

  @override
  String get myKryfoANamePeopleCan => 'Un nome con cui le persone possono trovarti. Disattivato finché non ne registri uno.';

  @override
  String get newGroupCouldNotCreate => 'Impossibile creare';

  @override
  String get newGroupNewGroup => 'Nuovo gruppo';

  @override
  String get newGroupCreating => 'Creazione…';

  @override
  String get newGroupCreate => 'Crea';

  @override
  String get newGroupGroupName => 'Nome del gruppo';

  @override
  String get newGroupMembers => 'Membri';

  @override
  String get newGroupPickAtLeastOne => 'Scegline almeno uno';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selezionati',
      one: '$countString selezionato',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Prima di creare un gruppo, aggiungi almeno un contatto.';

  @override
  String get newGroupNeedsContacts => 'I gruppi si fanno con i tuoi contatti';

  @override
  String get newGroupAddSomeoneFirst => 'Prima aggiungi qualcuno. Una stanza non ha bisogno di contatti: chiunque abbia il link può entrare.';

  @override
  String get notesDeleteThisNote => 'Eliminare questa nota?';

  @override
  String get notesHoldHint => 'Tieni premuta una nota per copiarla o eliminarla.';

  @override
  String get notesMenu => 'Menu note';

  @override
  String get notesDeleteAll => 'Elimina tutte le note';

  @override
  String get notesDeleteAllTitle => 'Eliminare tutte le note?';

  @override
  String get notesDeleteAllLine => 'Tutte le note su questo telefono spariscono per sempre.';

  @override
  String get notesDeleteAllLineDesk => 'Tutte le note su questo computer spariscono per sempre.';

  @override
  String get notesDeleteAllYes => 'Elimina tutto';

  @override
  String get notesThisWeek => 'Questa settimana';

  @override
  String get notesShowMore => 'Mostra altro';

  @override
  String get notesShowLess => 'Mostra meno';

  @override
  String get notesGoneFromThisPhone => 'Viene cancellata da questo telefono per sempre.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Viene cancellata da questo computer per sempre.';

  @override
  String get notesNoteToSelf => 'Note';

  @override
  String get notesOnlyOnThisPhone => 'Solo su questo telefono';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Solo su questo computer';

  @override
  String get notesAQuietPlace => 'Un posto tranquillo';

  @override
  String get notesJotAnythingDownIt => 'Annota qualsiasi cosa. Resta su questo telefono e non lo lascia mai.';

  @override
  String get notesJotAnythingDownItDesk => 'Annota qualsiasi cosa. Resta su questo computer e non lo lascia mai.';

  @override
  String get notesJotSomethingDown => 'Annota qualcosa…';

  @override
  String get notesExportNotes => 'Esporta le note';

  @override
  String get notesExport => 'Esporta';

  @override
  String get notesExportWorking => 'Esportazione…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString note, dalla più vecchia.',
      one: 'Una nota, dalla più vecchia.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Foto e note vocali vanno con loro in uno zip.';

  @override
  String get notesExportText => 'Testo semplice';

  @override
  String get notesExportTextLine => 'Un file .txt che si apre ovunque';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Un file .md con titoli, per le app di note';

  @override
  String get notesExportLock => 'Proteggi con una passphrase';

  @override
  String get notesExportLockLine => 'Aprilo in Strumenti con «Apri un file protetto», o con age su un computer';

  @override
  String get notesExportPlainTitle => 'Esportare senza passphrase?';

  @override
  String get notesExportPlainLine => 'Chiunque abbia questo file può leggerlo.';

  @override
  String get notesExportPlainYes => 'Esporta senza';

  @override
  String get notesExportKeepLock => 'Tieni la passphrase';

  @override
  String get notesExportNotSaved => 'Le note non sono state salvate. Il file è ancora qui.';

  @override
  String get notesExportGone => 'Il file è stato cancellato quando Kryfo si è bloccato. Esporta di nuovo per crearne uno nuovo.';

  @override
  String get notesExportHoldsInstaller => 'Questa esportazione contiene il file di installazione di un\'app, quindi non si può condividere. Salvala invece sul tuo telefono.';

  @override
  String get notesExportHoldsInstallerDesk => 'Questa esportazione contiene il file di installazione di un\'app, quindi non si può condividere. Salvala invece su questo computer.';

  @override
  String get notesExportSaved => 'Note salvate';

  @override
  String notesExportSavedIn(String place) {
    return 'Note salvate in $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Note salvate, ma Kryfo non ha potuto verificare la copia';

  @override
  String get notesExportFailed => 'Impossibile esportare le note. Non è stato salvato nulla.';

  @override
  String get notesExportTooLarge => 'Troppo grande da esportare. Foto e note vocali arrivano a 4 GB o più.';

  @override
  String get notesExportSubject => 'Note di Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Privato di serie';

  @override
  String get onboardingPrivateMessaging => 'Messaggi privati,\n*senza fregature*.';

  @override
  String get onboardingYourNameIsThree => '*Il tuo nome: tre parole.*\nNiente telefono, niente email, niente rubrica.';

  @override
  String get onboardingNobodyGetsInUnless => '*Nessuno entra se non lo fai entrare tu.*\nSenza un @nome pubblico, nessuno può cercarti.\nGli sconosciuti possono solo bussare.';

  @override
  String get onboardingTheFirstConnectionTakes => '*La prima connessione richiede un minuto.*\nKryfo costruisce prima un percorso privato. Poi è veloce.';

  @override
  String get onboardingBegin => 'Inizia';

  @override
  String get onboardingHaveABackupRestore => 'Hai un backup? Ripristina →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo è open source';

  @override
  String get onboardingYourKryfoId => 'Il tuo nome';

  @override
  String get onboardingGeneratedFromAKey => 'Generato da una chiave che esiste solo su questo telefono.\n*Nessun altro ha queste parole.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Generato da una chiave che esiste solo su questo computer.\n*Nessun altro ha queste parole.*';

  @override
  String get onboardingTryAnother => 'Provane un altro';

  @override
  String get onboardingUseThisName => 'Usa questo nome →';

  @override
  String get onboardingThreeWords => 'Tre parole. *Solo tue.*';

  @override
  String get onboardingContinue => 'Continua →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo costruisce un percorso privato prima di inviare qualsiasi cosa. Mentre sei offline, i messaggi aspettano e arrivano quando torni.';

  @override
  String get onboardingYourIdentityLivesOn => 'La tua identità vive su questo telefono.\nFanne un backup in Impostazioni quando te la senti.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'La tua identità vive su questo computer.\nFanne un backup in Impostazioni quando te la senti.';

  @override
  String get onboardingSilentAndAtThe => 'Silenziosa, in fondo alla tendina';

  @override
  String get onboardingItNeverBuzzesTurn => 'Non vibra mai.\nSe la disattivi, i messaggi aspettano finché non apri Kryfo.';

  @override
  String get onboardingGotIt => 'Capito →';

  @override
  String get onboardingEveryWayToAdd => 'Tutti i modi per aggiungere qualcuno';

  @override
  String get onboardingShowYourCodeSend => 'Mostra il tuo codice, condividi un link o scrivi il suo @nome.';

  @override
  String get onboardingScanTheirs => 'Scansiona il suo';

  @override
  String get onboardingPointTheCameraAt => 'Inquadra il suo codice';

  @override
  String get onboardingNotNowAddPeople => 'Non ora · aggiungi persone più tardi';

  @override
  String get openLockedOpened => 'Aperto';

  @override
  String get openLockedOpenALockedFile => 'Apri un file protetto';

  @override
  String get openLockedCheckingThePassword => 'Controllo della password';

  @override
  String get openLockedOpening => 'Apertura';

  @override
  String get openLockedFile => 'File';

  @override
  String get openLockedOpenFile => 'Apri file';

  @override
  String get openLockedTypeThePassword => 'Scrivi la password.';

  @override
  String get openLockedItOpensOnThis => 'Si apre su questo telefono.';

  @override
  String get openLockedItOpensOnThisDesk => 'Si apre su questo computer.';

  @override
  String get openLockedLockedFile => 'File protetto';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · da File';
  }

  @override
  String get openLockedFromFiles2 => 'Da File';

  @override
  String get openLockedPassword => 'Password';

  @override
  String get openLockedThePasswordIsChecked => 'Prima viene controllata la password. Solo dopo Kryfo chiede dove mettere il file aperto, e ci finisce direttamente.';

  @override
  String get openLockedOpened2 => 'Aperto.';

  @override
  String get openLockedSavedWhereYouChose => 'Salvato dove hai scelto.';

  @override
  String get pairCodePairingCode => 'Codice di abbinamento';

  @override
  String get pairCodeShowACode => 'Mostra un codice';

  @override
  String get pairCodeEnterOne => 'Inseriscine uno';

  @override
  String get pairCodeLooking => 'Ricerca…';

  @override
  String get pairCodeNothingThereYetTrying => 'Ancora niente · riprovo';

  @override
  String get pairCodeNothingAtThatCode => 'Niente con quel codice. Potrebbe essere sparito, o non l\'hanno ancora condiviso.';

  @override
  String get pairCodeUnreached => 'I relay non hanno risposto. Riprova tra un momento.';

  @override
  String get pairCodeFailed => 'Non ha funzionato. Riprova.';

  @override
  String get pairCodeAddThem => 'Aggiungi';

  @override
  String get pairCodeKeyNumber => 'Numero della chiave';

  @override
  String get pairCodeNotAdded => 'Non aggiunto. Chiedi un nuovo codice.';

  @override
  String get pairCodeEightDigits => 'Otto cifre';

  @override
  String get pairCodeTypeTheEightDigits => 'Scrivi le otto cifre che ti hanno letto.';

  @override
  String get pairCodeOldCode => 'Quel codice viene da un Kryfo più vecchio. Entrambi i telefoni richiedono Kryfo 0.6 o successivo.';

  @override
  String get pairCodeOldCodeDesk => 'Quel codice viene da un Kryfo più vecchio. Entrambi i dispositivi richiedono Kryfo 0.6 o successivo.';

  @override
  String get pairCodeBothNeed06 => 'Entrambi i telefoni richiedono Kryfo 0.6 o successivo.';

  @override
  String get pairCodeBothNeed06Desk => 'Entrambi i dispositivi richiedono Kryfo 0.6 o successivo.';

  @override
  String get pairCodeWaitingForThem => 'In attesa dell\'altra persona…';

  @override
  String get pairCodeStillWaiting => 'Ancora in attesa. Se il suo schermo dice che è stato scritto un codice sbagliato, controllate le cifre insieme.';

  @override
  String get pairCodeUnanswered => 'Non è arrivata risposta. Controlla il codice con l\'altra persona e scrivilo di nuovo.';

  @override
  String get pairCodeTooManyTries => 'Questo codice è stato provato tre volte. Chiedine uno nuovo.';

  @override
  String get pairCodeRanOut => 'Quel codice è scaduto. Chiedine uno nuovo.';

  @override
  String get pairCodeMatched => 'Il codice corrisponde. Vi aggiungete a vicenda?';

  @override
  String get pairCodeNotThem => 'Non è lei';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Leggi otto cifre ad alta voce e vi aggiungete a vicenda. Non serve scambiarsi nient\'altro.';

  @override
  String get pairCodePanelOrMakeACode => 'Oppure crea un codice da leggere';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'L\'altra persona apre Kryfo, tocca aggiungi, sceglie codice di abbinamento e scrive queste otto cifre. Creane uno nuovo per la persona successiva.';

  @override
  String get pairCodePanelWrongTyped => 'È stato scritto un codice sbagliato. Leggilo di nuovo, piano.';

  @override
  String get pairCodePanelThreeWrong => 'È stato scritto un codice sbagliato tre volte, quindi questo non vale più. Creane uno nuovo.';

  @override
  String get pairCodePanelNotAdded => 'Non aggiunto. Crea un nuovo codice quando sono pronti.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Erano diversi. Da capo.';

  @override
  String get panicSetupOnceMore => 'Ancora una volta';

  @override
  String get panicSetupTheSameFourDigits => 'Le stesse cifre, di nuovo';

  @override
  String get photoKnowsEverythingInside => 'Tutto quello che contiene';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Foto';

  @override
  String get photoKnowsVideoCleaner => 'Pulizia video';

  @override
  String get photoKnowsPhotoCleaner => 'Pulizia foto';

  @override
  String get photoKnowsRemoveAllOfIt => 'Rimuovi tutto';

  @override
  String get photoKnowsKeepItAsIt => 'Lascia com\'è';

  @override
  String get photoKnowsReadingTheFile => 'Lettura del file';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize di $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Tutto resta su questo telefono.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Tutto resta su questo computer.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Mappa con un segnaposto. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'DISEGNATA OFFLINE';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Mostra tutto';
  }

  @override
  String get pinsAppLock => 'Blocco app';

  @override
  String get pinsYourPin => 'Il tuo PIN';

  @override
  String get commonOn => 'Attivo';

  @override
  String get commonOff => 'Disattivato';

  @override
  String get pinsOpensKryfoFourDigits => 'Apre Kryfo. Richiesto quando torna in primo piano.';

  @override
  String get pinsChangePin => 'Cambia PIN';

  @override
  String get pinsSetAPin => 'Imposta un PIN';

  @override
  String get pinsTurnOff => 'Disattiva';

  @override
  String get pinsTurnOffTheApp => 'Disattivare il blocco app?';

  @override
  String get pinsThePinGoesAnd => 'Il PIN viene rimosso, e con lui il PIN di cancellazione e tutte le chat nascoste. Chiunque abbia in mano il tuo telefono apre Kryfo al posto tuo.';

  @override
  String get pinsThePinGoesAndDesk => 'Il PIN viene rimosso, e con lui il PIN di cancellazione e tutte le chat nascoste. Chiunque usi il tuo computer apre Kryfo al posto tuo.';

  @override
  String get pinsUnlockWithFingerprint => 'Sblocca con l\'impronta';

  @override
  String get pinsFingerOpensDecoy => 'Disattivato finché è impostato un PIN esca: un dito apre solo l\'esca.';

  @override
  String get pinsWipePin => 'PIN di cancellazione';

  @override
  String get pinsNeedsAPinFirst => 'Prima serve un PIN';

  @override
  String get pinsSet => 'Impostato';

  @override
  String get pinsChangeWipePin => 'Cambia PIN di cancellazione';

  @override
  String get pinsRemove => 'Rimuovi';

  @override
  String get pinsRemoveTheWipePin => 'Rimuovere il PIN di cancellazione?';

  @override
  String get pinsTheLockScreenKeeps => 'La schermata di blocco tiene il tuo PIN. Il PIN di cancellazione non fa più niente.';

  @override
  String profileCopied(Object what) {
    return '$what copiato';
  }

  @override
  String get profileProfile => 'Profilo';

  @override
  String get profileKryfoId => 'Il tuo nome';

  @override
  String get profileOnionAddress => 'Indirizzo onion';

  @override
  String get profileSupporterBadge => 'Badge sostenitore';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Sei tra i sostenitori. Grazie.',
        'patron': 'Sei tra i mecenati. Grazie.',
        'guardian': 'Sei tra i custodi. Grazie.',
        'other': 'Sei tra i sostenitori. Grazie.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Mostra il mio badge';

  @override
  String get profileOnMyOwnScreens => 'Sulle mie schermate';

  @override
  String get profileLetContactsSeeIt => 'Fallo vedere ai contatti';

  @override
  String get profileOffByDefault => 'Disattivato di default';

  @override
  String get profileShareConnect => 'Condividi e connetti';

  @override
  String get profileMyKryfoCode => 'Il mio codice Kryfo';

  @override
  String get profileAddContact => 'Aggiungi contatto';

  @override
  String get profileGiveAgain => 'Dona ancora';

  @override
  String get profileSupportKryfo => 'Sostieni Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo va avanti con quello che dà la gente';

  @override
  String get profileKeepKryfoIndependent => 'Mantieni Kryfo indipendente';

  @override
  String get qrLink => 'Link';

  @override
  String get qrYourLinkAsTyped => 'Il tuo link com\'è · nessun redirect di tracciamento';

  @override
  String get qrText => 'Testo';

  @override
  String get qrStaysInTheCode => 'Resta nel codice · nessun server lo conserva';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Creato su questo telefono · nessun sito ha visto la password';

  @override
  String get qrMadeOnThisPhoneDesk => 'Creato su questo computer · nessun sito ha visto la password';

  @override
  String get qrNetworkName => 'Nome della rete';

  @override
  String get qrPassword => 'Password';

  @override
  String get qrContact => 'Contatto';

  @override
  String get qrOnlyWhatYouType => 'Solo quello che scrivi · niente dai tuoi contatti';

  @override
  String get qrName => 'Nome';

  @override
  String get qrPhone => 'Telefono';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrOpensTheirMailApp => 'Apre la sua app di posta · niente parte da qui';

  @override
  String get qrTo => 'A';

  @override
  String get qrSubject => 'Oggetto';

  @override
  String get qrANumberNothingElse => 'Un numero · nient\'altro';

  @override
  String get qrNumber => 'Numero';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Apre la sua app dei messaggi · niente parte da qui';

  @override
  String get qrMessage => 'Messaggio';

  @override
  String get qrLocation => 'Posizione';

  @override
  String get qrCoordinatesOnlyNoMap => 'Solo coordinate · nessun servizio mappe consultato';

  @override
  String get qrLatitude => 'Latitudine';

  @override
  String get qrLongitude => 'Longitudine';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Indirizzo e importo · nessun sito di pagamento in mezzo';

  @override
  String get qrAddress => 'Indirizzo';

  @override
  String get qrAmountInBtc => 'Importo in BTC';

  @override
  String get qrInk => 'Inchiostro';

  @override
  String get qrAmber => 'Ambra';

  @override
  String get qrViolet => 'Viola';

  @override
  String get qrCouldNotDrawThe => 'Impossibile disegnare l\'immagine.';

  @override
  String get qrSavedToYourGallery => 'Salvato nella tua galleria';

  @override
  String get qrCouldNotSaveIt => 'Impossibile salvarlo. Controlla che il telefono abbia spazio.';

  @override
  String get qrCouldNotSaveItDesk => 'Impossibile salvarlo. Controlla che il computer abbia spazio.';

  @override
  String get qrNoAppOnThis => 'Nessuna app su questo telefono ha preso l\'immagine.';

  @override
  String get qrTooMuchForOne => 'Troppo per un solo codice. Accorcialo.';

  @override
  String get qrThisIsALot => 'È tanto per un solo codice. Le fotocamere più vecchie potrebbero non leggerlo.';

  @override
  String get qrPrivateQrCode => 'Codice QR privato';

  @override
  String get qrColour => 'Colore';

  @override
  String get qrCopiedItLeavesThe => 'Copiato. Esce dagli appunti tra un minuto';

  @override
  String get qrSecurity => 'Sicurezza';

  @override
  String get qrNone => 'Nessuna';

  @override
  String get qrSaveImage => 'Salva immagine';

  @override
  String qrColour2(Object name) {
    return 'Colore $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Scrivi qui sotto e il\ncodice si disegna da solo';

  @override
  String get qrQrCode => 'Codice QR';

  @override
  String get qrHidePassword => 'Nascondi password';

  @override
  String get qrShowPassword => 'Mostra password';

  @override
  String get qrCopyPassword => 'Copia password';

  @override
  String get requestsSentAnAttachment => 'Ha inviato un allegato';

  @override
  String get requestsWantsToConnect => 'Vuole entrare in contatto';

  @override
  String get requestsAccepted => 'Accettata';

  @override
  String get requestsDeclinedNotKept => 'Rifiutata. I suoi nuovi messaggi non verranno conservati.';

  @override
  String requestsBlock(Object id) {
    return 'Bloccare $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Da questa persona non ti arriverà più niente. La sua richiesta e i relativi messaggi vengono eliminati.';

  @override
  String get requestsRequests => 'Richieste';

  @override
  String get requestsNoRequests => 'Nessuna richiesta';

  @override
  String get requestsMessagesFromPeopleYou => 'I messaggi di chi non hai aggiunto arrivano prima qui.';

  @override
  String get commonAccept => 'Accetta';

  @override
  String get requestsDecline => 'Rifiuta';

  @override
  String get restoreThatFileIsNot => 'Questo file non è un backup di Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Questo file è danneggiato e non si può leggere';

  @override
  String get restoreTypeThePassphraseThe => 'Scrivi la passphrase con cui è stato creato il file';

  @override
  String get restoreReplaceTheAccountOn => 'Sostituire l\'account su questo telefono?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Sostituire l\'account su questo computer?';

  @override
  String get restoreWhatIsHereNow => 'Quello che c\'è ora, con la sua identità, i contatti e i messaggi, viene eliminato. Il file ne prende il posto. Non si può annullare.';

  @override
  String get restoreReplaceIt => 'Sostituisci';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'Impossibile liberare @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'Il registro non ha risposto. Se vai avanti, @$mine resta collegato all\'identità che questo telefono sta per perdere. Chi lo aggiunge scriverà a nessuno, e il nome non potrà più essere registrato. Meglio connettersi e riprovare.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'Il registro non ha risposto. Se vai avanti, @$mine resta collegato all\'identità che questo computer sta per perdere. Chi lo aggiunge scriverà a nessuno, e il nome non potrà più essere registrato. Meglio connettersi e riprovare.';
  }

  @override
  String get restoreRestoreAnyway => 'Ripristina comunque';

  @override
  String get restoreNotYet => 'Non ancora';

  @override
  String get restoreRestored => 'Ripristinato';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Ora Kryfo si chiude. Tocca l\'icona per riaprirlo come $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Ora Kryfo si chiude. Avvialo di nuovo per aprirlo come $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Le tue impostazioni di privacy tornano con il backup. I PIN non viaggiano mai: impostali di nuovo in Impostazioni.';

  @override
  String get restoreCheckProtections => 'Le impostazioni non sono nel backup. Quando Kryfo si riapre, controlla «Le tue protezioni» in Impostazioni.';

  @override
  String get restoreReopenKryfo => 'Riapri Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'Il ripristino non è terminato. Non è stato modificato niente';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Una parte di ciò che c\'era qui è già stata sostituita. Ora Kryfo si chiude. Riaprilo e ripristina di nuovo il file.';

  @override
  String get restoreThisIdentity => 'questa identità';

  @override
  String get restoreMoveYourKryfoHere => 'Trasferisci qui il tuo Kryfo';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Questo backup è $name. Ripristinarlo trasferisce quell\'identità su questo dispositivo.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Questo backup è $name, creato il $date alle $time. Ripristinarlo trasferisce quell\'identità su questo dispositivo.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Contiene $mb di foto, note vocali e file. Potrebbe richiedere qualche minuto. Tieni l\'app aperta.';
  }

  @override
  String get restoreWhatFollows => 'Cosa arriva';

  @override
  String get restoreYourNameYourCode => 'Il tuo nome, il tuo codice e ogni contatto.';

  @override
  String get restoreEveryConversationBackTo => 'Ogni conversazione, fin dall\'inizio.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Le tue foto, note vocali e file.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le tue foto, note vocali e file · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Il tuo indirizzo onion, così chi ti raggiunge direttamente continua a raggiungerti.';

  @override
  String get restoreAnythingSentToYou => 'Quello che ti è stato inviato mentre il vecchio telefono era spento, fino a quattordici giorni dall\'invio.';

  @override
  String get restoreAnythingSentToYouDesk => 'Quello che ti è stato inviato mentre il vecchio dispositivo era spento, fino a quattordici giorni dall\'invio.';

  @override
  String get restoreYourSupporterBadgeIf => 'Il tuo badge sostenitore, se ne hai uno.';

  @override
  String get restoreWhatDoesnT => 'Cosa no';

  @override
  String get restoreTheOldPhoneStops => 'Il vecchio telefono smette di ricevere nel momento in cui invii qualcosa da qui. Il primo messaggio che invii da questo dispositivo è l\'ultimo che il vecchio telefono può seguire, e tutto ciò che gli arriva dopo è illeggibile lì e non ti aspetta nemmeno qui.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'Il vecchio dispositivo smette di ricevere nel momento in cui invii qualcosa da qui. Il primo messaggio che invii da questo computer è l\'ultimo che il vecchio dispositivo può seguire, e tutto ciò che gli arriva dopo è illeggibile lì e non ti aspetta nemmeno qui.';

  @override
  String get restoreIfThePhoneThis => 'Se il telefono da cui viene questo file è ancora in uso, smetti di usarci Kryfo prima di andare avanti. Due telefoni con lo stesso Kryfo perdono messaggi entrambi.';

  @override
  String get restoreIfThePhoneThisDesk => 'Se il dispositivo da cui viene questo file è ancora in uso, smetti di usarci Kryfo prima di andare avanti. Due dispositivi con lo stesso Kryfo perdono messaggi entrambi.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Le notifiche vanno riconfigurate su questo dispositivo.';

  @override
  String get restoreDeletedComeBack => 'Le chat che hai eliminato dopo questo backup tornano con esso, e quei contatti potrebbero vedere che hai configurato di nuovo Kryfo.';

  @override
  String get restoreRoomsMayShow => 'Le stanze effimere possono mostrare messaggi rimossi, per qualche giorno.';

  @override
  String get restoreMoveItHere => 'Trasferiscilo qui';

  @override
  String get restoreNotNow => 'Non ora';

  @override
  String get restoreRestore => 'Ripristina';

  @override
  String get restoreFromABackupFile => 'Da un file di backup';

  @override
  String get restoreABackupBringsBack => 'Un backup riporta la tua identità e i tuoi contatti, e i messaggi che erano sul telefono quando è stato creato il file. Quello che è stato detto dopo non c\'è.';

  @override
  String get restoreABackupBringsBackDesk => 'Un backup riporta la tua identità e i tuoi contatti, e i messaggi che erano sul dispositivo quando è stato creato il file. Quello che è stato detto dopo non c\'è.';

  @override
  String get restoreTheFile => 'Il file';

  @override
  String get restorePickTheBackupFile => 'Scegli il file di backup';

  @override
  String get restoreThePassphrase => 'La passphrase';

  @override
  String get restoreTheOneTheFile => 'Quella con cui è stato creato il file';

  @override
  String get restoreWhatComesBack => 'Cosa torna';

  @override
  String get restoreChecking => 'Controllo…';

  @override
  String get restoreCheckTheFile => 'Controlla il file';

  @override
  String get restoreReleasingYourHandle => 'Rilascio del nome utente…';

  @override
  String restoreMoving(Object progress) {
    return 'Trasferimento… $progress';
  }

  @override
  String get restoreRestoring => 'Ripristino…';

  @override
  String get restoreNotThisOne => 'Non questo';

  @override
  String get restoreStopRestore => 'Interrompi il ripristino';

  @override
  String get restoreDateUnknown => 'Data sconosciuta';

  @override
  String get restoreAnIdentity => 'Un\'identità';

  @override
  String get restoreMessagesSentOrReceived => 'I messaggi inviati o ricevuti dopo quella data non sono in questo file.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Impossibile creare la stanza';

  @override
  String get roomCreateBurnerRoom => 'Stanza effimera';

  @override
  String get roomCreateARoomThatEnds => 'Una stanza che finisce. Tutti entrano con una chiave creata apposta, e quando finisce non resta niente su nessun telefono.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Una stanza che finisce. Tutti entrano con una chiave creata apposta, e quando finisce non resta niente su nessun dispositivo.';

  @override
  String get roomCreateRoomName => 'Nome della stanza';

  @override
  String get roomCreateEndsAfter => 'Finisce dopo';

  @override
  String get roomCreateMemberCap => 'Limite membri';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nessuno oltre i primi $countString',
      one: 'Nessuno oltre il primo',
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
      other: 'Disattivato. Chiunque abbia il link, fino a $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Questa stanza e tutto ciò che contiene spariscono tra $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Creazione...';

  @override
  String get roomCreateCreateRoom => 'Crea stanza';

  @override
  String get roomLinkSendTheRoomTo => 'Invia la stanza a';

  @override
  String get roomLinkTheyWillKnowThis => 'Sapranno che la stanza arriva da te. Dentro, sono una chiave come tutti gli altri.';

  @override
  String get roomLinkNoContactsYet => 'Ancora nessun contatto';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Finisce tra $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Chiunque abbia questo link può entrare finché la stanza non finisce. Entra con una chiave creata per questa stanza, e non vede niente di ciò che è stato inviato prima del suo arrivo.';

  @override
  String get roomLinkRoomLinkCopied => 'Link della stanza copiato';

  @override
  String get roomLinkSendToAContact => 'Invia a un contatto';

  @override
  String get roomLinkCopyRoomLink => 'Copia link stanza';

  @override
  String get savedVoiceNote => 'Nota vocale';

  @override
  String get savedPhoto => 'Foto';

  @override
  String get savedSaved => 'Salvati';

  @override
  String get savedNothingSavedYet => 'Ancora niente di salvato';

  @override
  String get savedChatGone => 'Quella chat non è più su questo telefono';

  @override
  String get savedChatGoneDesk => 'Quella chat non è più su questo computer';

  @override
  String get savedLongPressAnyMessage => 'Tieni premuto un messaggio e tocca salva per tenerlo qui.';

  @override
  String get savedViewInChat => 'Vedi nella chat';

  @override
  String get savedPhoto2 => 'Foto';

  @override
  String get scanThatSNotA => 'Questo non è un QR di Kryfo · continua a inquadrare';

  @override
  String get scanScanAKryfoQr => 'Scansiona un QR Kryfo';

  @override
  String get scanFlash => 'Flash';

  @override
  String get scanPointAtAKryfo => 'Inquadra un QR Kryfo · niente lascia il tuo telefono';

  @override
  String get scanFromGallery => 'Scegli dalla galleria';

  @override
  String get scanChoosePicture => 'Scegli un\'immagine';

  @override
  String get scanQrFound => 'Codice QR trovato';

  @override
  String get scanPictureNoCode => 'In questa immagine non c\'è un codice QR. Provane un\'altra';

  @override
  String get scanPictureNotKryfo => 'È un codice QR, ma non di Kryfo';

  @override
  String get seenWhatWeCanSee => 'Cosa possiamo vedere';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Ecco l\'elenco, per percorso, compresi i punti deboli. Tocca una riga per il perché.';

  @override
  String get seenHonestAboutTheLast => 'Per le ultime righe ci sono il blocco app, il PIN di cancellazione e l\'archiviazione cifrata, e nessuno strumento ti salva da chi ha in mano il tuo telefono sbloccato. Il modello di minaccia completo è in THREAT_MODEL.md nel repository, scritto secondo LINDDUN. Il codice è aperto, quindi puoi verificare tutto da te.';

  @override
  String get seenHonestAboutTheLastDesk => 'Per le ultime righe ci sono il blocco app, il PIN di cancellazione e l\'archiviazione cifrata, e nessuno strumento ti salva da chi si siede al tuo computer sbloccato. Il modello di minaccia completo è in THREAT_MODEL.md nel repository, scritto secondo LINDDUN. Il codice è aperto, quindi puoi verificare tutto da te.';

  @override
  String get seenHidden => 'Nascosto';

  @override
  String get seenNever => 'Mai';

  @override
  String get seenOnDevice => 'In locale';

  @override
  String get seenYours => 'Tocca a te';

  @override
  String get seenUnaudited => 'Senza audit';

  @override
  String get seenWhoYouTalkTo => 'Con chi parli';

  @override
  String get seenEachConversationGetsIts => 'Ogni conversazione ha un proprio indirizzo, derivato da entrambe le chiavi. Un relay vede depositi scollegati tra loro, non una coppia di persone. Con Veloce i nostri server vedono il tuo indirizzo IP sui depositi che usi e, se entrambe le persone di una conversazione usano Veloce, che due indirizzi IP condividono un deposito.';

  @override
  String get seenWhatYouSay => 'Cosa dici';

  @override
  String get seenEndToEndEncrypted => 'Cifrato end-to-end con il double ratchet di signal, poi sigillato di nuovo dentro un gift wrap. Non possiamo leggerlo.';

  @override
  String get seenYourIpAddress => 'Il tuo indirizzo ip';

  @override
  String get seenYourContactGraph => 'La tua rete di contatti';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo non scansiona i tuoi contatti. Qui non esiste nessun numero di telefono che possa trapelare. Con Veloce i nostri server potrebbero ricostruirne una parte da quali indirizzi IP condividono depositi. Non ne conservano traccia.';

  @override
  String get seenIntroducer => 'Chi presenta';

  @override
  String get seenWhenAContactIntroduces => 'Quando un contatto ti presenta a qualcuno, quel contatto sa che ora voi due siete in contatto. Nessun altro lo sa. Il relay vede testo cifrato, e nessun server vede mai la rete dei contatti.';

  @override
  String get seenTheScamShield => 'Lo scudo antitruffa';

  @override
  String get seenScamShieldRequestsOnly => 'Funziona sul tuo telefono con regole incluse nell\'app. Niente rete, niente download di elenchi. Legge solo le richieste di messaggio degli sconosciuti, mai ciò che ti manda un contatto o un gruppo.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Funziona sul tuo computer con regole incluse nell\'app. Niente rete, niente download di elenchi. Legge solo le richieste di messaggio degli sconosciuti, mai ciò che ti manda un contatto o un gruppo.';

  @override
  String get seenBurnerRooms => 'Stanze effimere';

  @override
  String get seenRoomKeys => 'Chiavi stanza';

  @override
  String get seenYouJoinARoom => 'Entri in una stanza con una chiave creata apposta, quindi chi è dentro non scopre niente che funzioni altrove. Chi arriva dopo non riceve la cronologia. Alla scadenza le chiavi, i messaggi e i media vengono distrutti.';

  @override
  String get seenLinkPreviews => 'Anteprime dei link';

  @override
  String get seenOverTor => 'Via Tor';

  @override
  String get seenAPreviewIsFetched => 'L\'anteprima la scarica chi invia, via Tor, e viaggia dentro il messaggio cifrato. Il telefono che riceve non fa nessuna richiesta. Il sito viene a sapere che qualcuno che usa Tor ha chiesto una pagina, e nient\'altro. Non viene mai caricata nessuna immagine, e il link di uno sconosciuto resta testo semplice.';

  @override
  String get seenAPreviewIsFetchedDesk => 'L\'anteprima la scarica chi invia, via Tor, e viaggia dentro il messaggio cifrato. Il dispositivo che riceve non fa nessuna richiesta. Il sito viene a sapere che qualcuno che usa Tor ha chiesto una pagina, e nient\'altro. Non viene mai caricata nessuna immagine, e il link di uno sconosciuto resta testo semplice.';

  @override
  String get seenASeizedUnlockedPhone => 'Un telefono sequestrato e sbloccato';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Un computer sequestrato e sbloccato';

  @override
  String get seenIfSomeoneHoldsYour => 'Se qualcuno ha in mano il tuo telefono sbloccato, legge i tuoi messaggi. Il blocco app, il PIN di cancellazione e l\'archiviazione cifrata aiutano prima di quel momento, non dopo.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Se qualcuno si siede al tuo computer sbloccato, legge i tuoi messaggi. Il blocco app, il PIN di cancellazione e l\'archiviazione cifrata aiutano prima di quel momento, non dopo.';

  @override
  String get seenTheCryptoItself => 'La crittografia in sé';

  @override
  String get seenTheRatchetAndStorage => 'I livelli del ratchet e dell\'archiviazione sono standard. Il livello che li unisce è nostro e nessuno di indipendente l\'ha revisionato. È un software in alpha.';

  @override
  String get seenFast => 'Veloce';

  @override
  String get settingsWipeKryfo => 'Cancellare Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Identità, messaggi, contatti e impostazioni su questo telefono. Persi per sempre, a meno che tu non abbia un backup.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Identità, messaggi, contatti e impostazioni su questo computer. Persi per sempre, a meno che tu non abbia un backup.';

  @override
  String get commonContinue => 'Continua';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Scrivi «$word» per confermare';
  }

  @override
  String get settingsTheLastStepNothing => 'L\'ultimo passo. Non sopravvive niente.';

  @override
  String get settingsWipeWord => 'cancella';

  @override
  String get settingsWipeKryfo2 => 'Cancella Kryfo';

  @override
  String get settingsYourProtections => 'Le tue protezioni';

  @override
  String get settingsTorRouting => 'Instradamento Tor';

  @override
  String get settingsOffFastMode => 'Spento · modalità veloce';

  @override
  String get settingsAppLock => 'Blocco app';

  @override
  String get settingsCoverTraffic => 'Traffico di copertura leggero';

  @override
  String get settingsCoverTrafficLine => 'Invia piccoli messaggi fittizi alla tua casella di posta mentre usi Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Bloccate da Android';

  @override
  String get settingsSpeedPrivacy => 'Velocità e privacy';

  @override
  String get settingsFast => 'Veloce';

  @override
  String get settingsOnion3Hops => 'Onion · 3 salti';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · anteprima nascosta';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · anteprima visibile';
  }

  @override
  String get settingsRunInBackground => 'Funziona in background';

  @override
  String get settingsSoMessagesArrive => 'Così i messaggi arrivano';

  @override
  String get settingsTransport => 'Trasporto';

  @override
  String get settingsWhatTheNetworkIs => 'Cosa sta facendo la rete';

  @override
  String get settingsBlocked => 'Bloccati';

  @override
  String get settingsAcceptIntroductions => 'Accetta presentazioni';

  @override
  String get settingsFriendsCanIntroduceYou => 'Gli amici possono presentarti i loro';

  @override
  String get settingsScamShield => 'Scudo antitruffa';

  @override
  String get settingsScamShieldHint => 'Controllato solo sul tuo telefono, non ne esce niente';

  @override
  String get settingsScamShieldHintDesk => 'Controllato solo sul tuo computer, non ne esce niente';

  @override
  String get typingNow => 'Sta scrivendo';

  @override
  String get recordingVoiceNow => 'Sta registrando un messaggio vocale';

  @override
  String get recordingVoiceShort => 'Sta registrando';

  @override
  String get settingsTypingIndicator => 'Indicatore di scrittura';

  @override
  String get settingsTypingIndicatorHint => 'Vedete entrambi quando l’altro sta scrivendo o registrando un messaggio vocale. Arriva direttamente via Tor, mai attraverso un relay.';

  @override
  String get settingsTypingOnionOnly => 'Disponibile su Privato';

  @override
  String get settingsTypingBridgesOff => 'Disattivato mentre usi i bridge: chi osserva la tua connessione potrebbe abbinare i segnali di scrittura. Torna da solo quando i bridge sono spenti.';

  @override
  String get contactTypingPhoneOnly => 'La scrittura si vede solo sul tuo telefono.';

  @override
  String get settingsLightTheme => 'Tema chiaro';

  @override
  String get settingsSameProtectionBrighter => 'Stessa protezione, più luminoso';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsAccentColour => 'Colore principale';

  @override
  String get settingsColoursAndWallpaper => 'Colori e sfondo';

  @override
  String get settingsAppLock2 => 'Blocco app';

  @override
  String get settingsYourPinAndA => 'Il tuo PIN e la protezione avanzata';

  @override
  String get settingsPinWipePin => 'PIN · PIN di cancellazione';

  @override
  String get settingsBackUpIdentity => 'Backup dell\'identità';

  @override
  String get settingsEncryptedFile => 'File cifrato';

  @override
  String get settingsRestoreFromBackup => 'Ripristina da backup';

  @override
  String get settingsReplaceCurrent => 'Sostituisce l\'attuale';

  @override
  String get settingsWhyKryfo => 'Perché Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Come ti protegge';

  @override
  String get settingsResetMyInviteLink => 'Reimposta il mio link di invito';

  @override
  String get settingsOldLinksAndCodes => 'I vecchi link e codici smettono di funzionare, per tutti';

  @override
  String get settingsResetInviteLink => 'Reimpostare il link di invito?';

  @override
  String get settingsAnyoneWithAnOld => 'Chiunque abbia un vecchio codice o link non potrà più raggiungerti, su nessun percorso. Chi ce l\'ha ma non l\'ha mai usato avrà bisogno di uno nuovo da te. Contatti, chat e cronologia restano.';

  @override
  String get settingsReset => 'Reimposta';

  @override
  String get settingsInviteResetShareThe => 'Invito reimpostato · condividi il nuovo codice';

  @override
  String get settingsWhatWeCanSee => 'Cosa possiamo vedere';

  @override
  String get settingsTheHonestList => 'L\'elenco onesto';

  @override
  String get settingsVersion => 'Versione';

  @override
  String get settingsReportAnIssue => 'Segnala un problema';

  @override
  String get settingsReportInKryfo => 'Scrivi in Kryfo';

  @override
  String get settingsReportInKryfoSub => 'La chat con Marios. Puoi scrivere in modo anonimo.';

  @override
  String get settingsReportByEmail => 'Invia un\'email';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, dalla tua app di posta';

  @override
  String get settingsBugOrSecurityFlaw => 'Bug o falla di sicurezza';

  @override
  String get settingsOpenSource => 'Open source';

  @override
  String get settingsLinkCopied => 'Link copiato';

  @override
  String get settingsTheOfflineMapIn => 'La mappa offline in Strumenti è disegnata con Natural Earth (pubblico dominio). I nomi delle località vengono da GeoNames, geonames.org, con licenza CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Nessun audit indipendente. Alpha: va bene per i test, non ancora per usi ad alto rischio.';

  @override
  String get settingsFollowTitle => 'Segui GnosiWorks (sviluppatore)';

  @override
  String get settingsFollowBrowserNote => 'Si apre nel tuo browser, fuori da Kryfo.';

  @override
  String get settingsFollowOpen => 'Apri';

  @override
  String settingsFollowOn(Object name) {
    return 'Segui su $name, fuori da Kryfo';
  }

  @override
  String get settingsDangerZone => 'Zona pericolosa';

  @override
  String get settingsWipeKryfoFromThis => 'Cancella Kryfo da questo telefono';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Cancella Kryfo da questo computer';

  @override
  String get toolsMoreTools => 'Altri strumenti';

  @override
  String get toolsMakeAPrivateQr => 'Crea un codice QR privato';

  @override
  String get toolsLinksWiFiContacts => 'Link, Wi-Fi, contatti e altro. Creati offline';

  @override
  String get toolsLockAFile => 'Proteggi un file';

  @override
  String get toolsWithAPasswordOpens => 'Con una password. Si apre ovunque con age';

  @override
  String get toolsOpenALockedFile => 'Apri un file protetto';

  @override
  String get toolsAnyAgeFileSomeone => 'Qualsiasi file .age che ti hanno mandato';

  @override
  String get toolsWorksOfflineNoContacts => 'Funziona offline · senza bisogno di contatti';

  @override
  String get toolsUsefulFrom => 'Utile fin';

  @override
  String get toolsTheFirstMinute => 'dal primo minuto.';

  @override
  String get toolsEverythingHereHappensOn => 'Qui tutto avviene su questo telefono. Non viene caricato niente, e nessun altro deve essere su Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Qui tutto avviene su questo computer. Non viene caricato niente, e nessun altro deve essere su Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Pulizia foto';

  @override
  String get toolsRemovesHiddenInfo => 'Rimuove le informazioni nascoste (metadati) come luogo, ora e modello del telefono';

  @override
  String get toolsPickAPhotoAnd => 'Scegli una foto o un video per vedere cosa rivela, poi togli tutto con un tocco. Puoi anche condividerne uno con Kryfo dalla galleria.';

  @override
  String get toolsPickAPhotoAndDesk => 'Scegli una foto o un video per vedere cosa rivela, poi togli tutto con un clic. Puoi anche rilasciarlo qui o incollarlo.';

  @override
  String get toolsPickAPhoto => 'Scegli una foto';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Trasporto';

  @override
  String get transportNothingHereLeavesThe => 'Niente di tutto questo lascia il telefono. È lo stesso stato che il motore usa per decidere cosa fare.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Niente di tutto questo lascia il computer. È lo stesso stato che il motore usa per decidere cosa fare.';

  @override
  String get transportStayingAlive => 'Resta attivo';

  @override
  String get transportCanSend => 'Può inviare';

  @override
  String get commonYes => 'Sì';

  @override
  String get transportNotYet => 'Non ancora';

  @override
  String get transportOnline => 'Online';

  @override
  String get transportOffline => 'Offline';

  @override
  String get transportQueuedToSend => 'In coda per l\'invio';

  @override
  String get transportOnionPublished => 'Onion pubblicato';

  @override
  String transportYes(Object uploads) {
    return 'Sì ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'In prova da $pubFor s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'In pausa per $r s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString errori',
      one: '$countString errore',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Iscrizioni ai relay';

  @override
  String get transportLastSent => 'Ultimo invio';

  @override
  String get transportNever => 'Mai';

  @override
  String transportSAgo(Object sx) {
    return '$sx s fa';
  }

  @override
  String get transportLastReceived => 'Ultima ricezione';

  @override
  String transportSAgo2(Object rx) {
    return '$rx s fa';
  }

  @override
  String get transportWithNoContactsThe => 'Senza contatti l\'app non si iscrive a nessun indirizzo sui relay, quindi nessun messaggio può raggiungerti. Scansiona qualcuno per risolvere.';

  @override
  String get transportWithNoContactsTheDesk => 'Senza contatti l\'app non si iscrive a nessun indirizzo sui relay, quindi nessun messaggio può raggiungerti. Aggiungi qualcuno per risolvere.';

  @override
  String get transportSendAnythingWaitingNow => 'Invia subito ciò che è in attesa';

  @override
  String get transportSending => 'Invio…';

  @override
  String get transportNothingLeftWaiting => 'Niente più in attesa';

  @override
  String transportStillWaiting(Object count) {
    return 'Ancora in attesa: $count';
  }

  @override
  String get transportOff => 'Spento';

  @override
  String get transportStarting => 'Avvio';

  @override
  String get transportBootstrapped => 'Avviato';

  @override
  String get transportPublishingAddress => 'Pubblicazione indirizzo';

  @override
  String get transportReachable => 'Raggiungibile';

  @override
  String get transportOurRelayOnion => 'Nostro relay (onion)';

  @override
  String get transportNever2 => 'mai';

  @override
  String get transportJustNow => 'Adesso';

  @override
  String transportMAgo(Object inMinutes) {
    return '$inMinutes min fa';
  }

  @override
  String transportHAgo(Object inHours) {
    return '$inHours h fa';
  }

  @override
  String transportDAgo(Object inDays) {
    return '$inDays g fa';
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
    return '$inDays g';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Sì · controllato adesso';

  @override
  String transportNoLast(Object ago) {
    return 'No · ultimo $ago';
  }

  @override
  String get transportLastMessageIn => 'Ultimo ricevuto';

  @override
  String get transportBatteryExemption => 'Esenzione batteria';

  @override
  String get transportUnknown => 'Sconosciuto';

  @override
  String get transportExempt => 'Esente';

  @override
  String get transportNotExemptTapTo => 'Non esente · tocca per risolvere';

  @override
  String get transportProcessUp => 'Processo attivo';

  @override
  String get transportLastStop => 'Ultimo arresto';

  @override
  String get transportStopKilled => 'Chiuso a forza dal sistema';

  @override
  String get transportStopLowMemory => 'Memoria scarsa';

  @override
  String get transportStopCrashed => 'Arrestato in modo anomalo';

  @override
  String get transportStopNotResponding => 'Non rispondeva';

  @override
  String get transportStopByYou => 'Fermato da te';

  @override
  String get transportStopByPhone => 'Fermato dal telefono';

  @override
  String get transportStopBySecurityApp => 'Fermato dall’app di sicurezza';

  @override
  String get transportStopUpdated => 'Aggiornato';

  @override
  String get transportStopBySystem => 'Fermato dal sistema';

  @override
  String get transportStopTooMuch => 'Ha usato troppo';

  @override
  String get transportStopPermission => 'Autorizzazione cambiata';

  @override
  String get transportStopClosedItself => 'Si è chiuso da solo';

  @override
  String get transportStopOther => 'Fermato';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · motore $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Ultimo arrivo dai relay';

  @override
  String get transportLastCheckIn => 'Ultimo controllo';

  @override
  String get transportNoneYet => 'Ancora nessuno';

  @override
  String get transportLastTorReconnect => 'Ultima riconnessione Tor';

  @override
  String get transportCatchUpByRelay => 'Recupero per relay';

  @override
  String get transportControlPort => 'Porta di controllo';

  @override
  String get transportReconnects => 'Riconnessioni';

  @override
  String get transportWhyNetwork => 'Cambio di rete';

  @override
  String get transportWhyHand => 'A mano';

  @override
  String get transportWhyRelays => 'Nessun relay ha risposto';

  @override
  String get transportWhyStall => 'Avvio bloccato';

  @override
  String get transportWhyTorOff => 'Tor era spento';

  @override
  String get transportWhyDialer => 'Nessun relay da 3 minuti';

  @override
  String get transportWhyOnion => 'Di nuovo su Onion';

  @override
  String get transportWhyBridges => 'Bridge cambiati';

  @override
  String get transportWhyAuto => 'Automatico';

  @override
  String get transportWhyOffline => 'Nessuna rete';

  @override
  String get transportWhyCircuits => 'Nuovi circuiti';

  @override
  String get transportWhyOther => 'Altro';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString tentativi',
      one: '$dialsString tentativo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString timeout',
      one: '$timeoutsString timeout',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Esecuzioni job';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · ultima $ago';
  }

  @override
  String get transportQuietStretches => 'Periodi di silenzio';

  @override
  String get transportNone => 'Nessuno';

  @override
  String get transportClearThisRecord => 'Svuota questo registro';

  @override
  String get transportNothingYetThisProcess => 'Ancora niente in questo processo';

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
    return 'da $t a $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Garantito da $countString',
      one: 'Garantito da',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmosfera';

  @override
  String get wallpaperJustForYouThey => 'Solo per te. Gli altri vedono il loro.';

  @override
  String get wallpaperYourPhoto => 'La tua foto';

  @override
  String get wallpaperDefault => 'Predefinito';

  @override
  String get wallpaperDim => 'Scurisci lo sfondo';

  @override
  String get wallpaperNotSet => 'Lo sfondo non è stato impostato. Riprova.';

  @override
  String get wallpaperFromYourPhotos => 'Dalle tue foto';

  @override
  String get wallpaperKeepIt => 'Tienilo';

  @override
  String get whyKryfoWhyKryfo => 'Perché Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KRI-fo · in greco vuol dire nascosto.\nUn posto tranquillo per parlare, fatto perché nessuno guardi.';

  @override
  String get whyKryfoRoutedThroughTor => 'Instradato attraverso Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Di default ogni messaggio viaggia attraverso Tor, una catena di relay. Nessuno, né noi né la tua rete, può vedere con chi parli o dove ti trovi.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Cifrato end-to-end';

  @override
  String get whyKryfoMessagesAreSealedWith => 'I messaggi sono sigillati con chiavi che avete solo tu e la persona con cui parli. Non possiamo leggerli.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Nessun server che custodisce la tua vita';

  @override
  String get whyKryfoNoAccountNoPhone => 'Nessun account, nessun numero di telefono, nessun server centrale che conserva le tue chat. Vivono su questo telefono, cifrate a riposo.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Nessun account, nessun numero di telefono, nessun server centrale che conserva le tue chat. Vivono su questo computer, cifrate a riposo.';

  @override
  String get whyKryfoNothingLeaks => 'Non trapela niente';

  @override
  String get whyKryfoNoReceiptsTyping => 'Nessuna conferma di lettura, nessuna rubrica caricata. Che stai scrivendo lo vede solo la persona a cui scrivi, direttamente via Tor, mai attraverso un server. La maggior parte delle app lascia trapelare metadati. Kryfo è fatto per non farlo.';

  @override
  String get whyKryfoVerifyItIsReally => 'Verifica che sia davvero chi dice';

  @override
  String get whyKryfoCompareASafetyNumber => 'Confronta un numero di sicurezza di persona o su un canale di cui ti fidi, così sai che nessuno si sta spacciando per il tuo contatto.';

  @override
  String get whyKryfoTheHonestPart => 'La parte onesta';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo è in alpha e non è stato sottoposto ad audit. La crittografia è vera, ma nessun esperto esterno l\'ha ancora controllata, quindi non farci ancora affidamento se ne dipende la tua sicurezza.';

  @override
  String get cleanerLocation => 'Posizione';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'già azzerata da Android';

  @override
  String get cleanerPhoneModel => 'Modello telefono';

  @override
  String get cleanerTimeTaken => 'Ora dello scatto';

  @override
  String get cleanerSerialNumber => 'Numero di serie';

  @override
  String get cleanerOwnerName => 'Nome proprietario';

  @override
  String get cleanerHiddenThumbnail => 'Miniatura nascosta';

  @override
  String get cleanerContentCredentials => 'Credenziali del contenuto';

  @override
  String get cleanerHdrLayer => 'Livello HDR';

  @override
  String get cleanerDataAfterThePicture => 'Dati dopo l\'immagine';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString altri campi',
      one: '$countString altro campo',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Quattro parole a caso battono una parola astuta.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Troppo corta. Almeno $countString caratteri.',
      one: 'Troppo corta. Almeno $countString carattere.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Debole. Chi ottiene il file può tentare alla velocità che vuole.';

  @override
  String get lockWordsFairLongerIsStronger => 'Discreta. Più è lunga, più è forte.';

  @override
  String get lockWordsStrongFourRandomWords => 'Forte. Quattro parole a caso battono una parola astuta.';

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
      other: '$countString metri',
      one: '$countString metro',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Lontano da ogni paese';

  @override
  String photoStoryNear(Object where) {
    return 'Vicino a $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'A circa $near km da $where';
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
  String get photoStoryNotAKindKryfo => 'Non è un tipo di file che Kryfo sa leggere.';

  @override
  String get photoStorySoItWillNot => 'Quindi non tira a indovinare.';

  @override
  String get photoStoryThisFileIsDamaged => 'Questo file è danneggiato o incompleto.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo non è riuscito a leggerlo fino in fondo.';

  @override
  String get photoStoryWhereItWasRecorded => 'Dove è stato registrato';

  @override
  String get photoStoryWhereItWasTaken => 'Dove è stata scattata';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Posizione: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Altezza sul livello del mare: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Posizione nascosta da Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android la azzera quando una foto viene scelta in questo modo. Se la condividi con Kryfo dalla galleria, spesso resta. Quella nella tua galleria potrebbe averla ancora.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Posizione: azzerata da Android prima che Kryfo la vedesse';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Dispositivo usato';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Telefono o fotocamera: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Quando è stato registrato';

  @override
  String get photoStoryToTheSecondWith => 'Al secondo, con il fuso orario';

  @override
  String get photoStoryToTheSecond => 'Al secondo';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Ora: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Obiettivo';

  @override
  String photoStoryLens2(Object lens) {
    return 'Obiettivo: $lens';
  }

  @override
  String get photoStorySoftware => 'Software';

  @override
  String photoStorySoftware2(Object software) {
    return 'Software: $software';
  }

  @override
  String get photoStorySerialNumber => 'Numero di serie';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Numero di serie: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Nome proprietario';

  @override
  String photoStoryOwner(Object r) {
    return 'Proprietario: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Miniatura nascosta';

  @override
  String get photoStoryASmallCopyOf => 'Una piccola copia dell\'immagine dentro il file. Può mostrare ciò che un ritaglio ha tolto';

  @override
  String get photoStoryMakerNotes => 'Note del produttore';

  @override
  String get photoStoryMakerNotesABlock => 'Note del produttore: un blocco che solo il produttore sa leggere';

  @override
  String get photoStoryEditingHistory => 'Cronologia modifiche';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: cronologia delle modifiche e tag';

  @override
  String get photoStoryCaptions => 'Didascalie';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: didascalie e crediti';

  @override
  String get photoStoryComment => 'Commento';

  @override
  String get photoStoryAWrittenComment => 'Un commento scritto';

  @override
  String get photoStoryContentCredentials => 'Credenziali del contenuto';

  @override
  String get photoStorySecondPicture => 'Seconda immagine';

  @override
  String get photoStoryASecondPictureInside => 'Una seconda immagine dentro il file';

  @override
  String get photoStoryMotionVideo => 'Video del movimento';

  @override
  String get photoStoryAShortVideoInside => 'Un breve video dentro il file';

  @override
  String get photoStorySaveTime => 'Ora salvataggio';

  @override
  String get photoStoryTheTimeItWas => 'L\'ora dell\'ultimo salvataggio';

  @override
  String get photoStoryTimeStamps => 'Date e ore';

  @override
  String get photoStoryCreationTimeStamps => 'Date e ore di creazione';

  @override
  String get photoStoryDataAfterThePicture => 'Dati dopo l\'immagine';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dati dopo la fine dell\'immagine: $countString byte',
      one: 'Dati dopo la fine dell\'immagine: $countString byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Campo di testo: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Tag video: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Inoltre: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString impostazioni della fotocamera (flash, messa a fuoco, esposizione)',
      one: '$countString impostazione della fotocamera (flash, messa a fuoco, esposizione)',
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
      other: '$countString altri campi',
      one: '$countString altro campo',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Impostazioni fotocamera';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Precisa a circa $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Basta per trovare la porta.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Basta per trovare la via.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Basta per trovare la zona.';

  @override
  String get photoStoryItKnowsWhereYou => 'Sa dove eri.';

  @override
  String get photoStoryDownToTheBuilding => 'Fino all\'edificio.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android ha nascosto la posizione.';

  @override
  String get photoStoryTheOriginalMayStill => 'L\'originale potrebbe ancora contenerla.';

  @override
  String get photoStoryNoLocationInThis => 'Qui non c\'è nessuna posizione.';

  @override
  String get photoStoryItStillSaysPlenty => 'Dice comunque parecchio.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Questo file non sa niente.';

  @override
  String get photoStoryNothingToRemove => 'Niente da rimuovere.';

  @override
  String get qrPayloadOpensALink => 'APRE UN LINK';

  @override
  String qrPayloadOpens(Object host) {
    return 'APRE $host';
  }

  @override
  String get qrPayloadShowsANote => 'MOSTRA UNA NOTA';

  @override
  String get qrPayloadScanToJoin => 'SCANSIONA PER CONNETTERTI';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'SCANSIONA PER CONNETTERTI · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Un nome di rete ha al massimo 32 caratteri.';

  @override
  String get qrPayloadAWiFiPassword => 'Una password Wi-Fi ha almeno 8 caratteri.';

  @override
  String get qrPayloadSavesAContact => 'SALVA UN CONTATTO';

  @override
  String get qrPayloadWritesAnEmail => 'SCRIVE UN\'EMAIL';

  @override
  String get qrPayloadThatDoesNotLook => 'Non sembra un indirizzo email.';

  @override
  String get qrPayloadCallsANumber => 'CHIAMA UN NUMERO';

  @override
  String get qrPayloadWritesAText => 'SCRIVE UN SMS';

  @override
  String get qrPayloadOpensAMap => 'APRE UNA MAPPA';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'La latitudine va da -90 a 90, la longitudine da -180 a 180.';

  @override
  String get qrPayloadPayThisAddress => 'PAGA QUESTO INDIRIZZO';

  @override
  String get qrPayloadABitcoinAddressIs => 'Un indirizzo bitcoin contiene solo lettere e cifre.';

  @override
  String get qrPayloadTheAmountIsIn => 'L\'importo è in BTC, con al massimo 8 decimali.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names e $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: 'altre $restString persone che conosci',
      one: '$restString altra persona che conosci',
    );
    return '$names, $names2 e $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Garantito da $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Presentato da $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Così condividi l\'indirizzo di $a con $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo non è riuscito ad avviarsi';

  @override
  String get bootFailedThisIsAFault => 'È un guasto su questo dispositivo, non della rete. Tor non c\'entra.';

  @override
  String get bootFailedKeysDidNotAnswer => 'L\'archivio delle chiavi del telefono non risponde più. Chiudere e riaprire Kryfo di solito risolve.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'L\'archivio delle chiavi di questo computer non risponde più. Chiudere e riaprire Kryfo di solito risolve.';

  @override
  String get bootFailedCloseAndReopen => 'Chiudi e riapri Kryfo';

  @override
  String get bootFailedStillStuck => 'Se riprovare non basta';

  @override
  String get bootFailedRestoreBackup => 'Ripristina un backup';

  @override
  String get bootFailedStartFresh => 'Ricomincia da zero';

  @override
  String get bootFailedStartFreshTitle => 'Ricominciare da zero?';

  @override
  String get bootFailedStartFreshLine => 'Questo cancella tutto ciò che Kryfo tiene su questo telefono: chat, contatti, media, chat nascoste e le tue tre parole. Un file di backup salvato altrove non viene toccato.';

  @override
  String get bootFailedStartFreshLineDesk => 'Questo cancella tutto ciò che Kryfo tiene su questo computer: chat, contatti, media, chat nascoste e le tue tre parole. Un file di backup salvato altrove non viene toccato.';

  @override
  String get bootFailedStartFreshNext => 'Continua';

  @override
  String get bootFailedStartFreshSure => 'Cancellare tutto su questo telefono?';

  @override
  String get bootFailedStartFreshSureDesk => 'Cancellare tutto su questo computer?';

  @override
  String get bootFailedStartFreshSureLine => 'Non si può annullare. Kryfo si chiude e si riapre come appena installato.';

  @override
  String get bootFailedStartFreshYes => 'Cancella e ricomincia';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Kryfo non sa leggere questo link';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Aggiungere $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Questo è un invito a parlare con $who. Aggiungi solo se sai da dove viene il link.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Aggiungi';

  @override
  String get kryfoLinkTextNotNow => 'Non ora';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'Hai già $who';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Chiami $who qualcuno delle tue chat. Questo link è di un’altra persona. Aggiungi solo se sai da dove viene.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Entra in $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Link Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Aggiungi $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Stanza effimera';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Questa stanza è chiusa';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Si chiude tra $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Si chiude tra $time · fino a $capString',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Entra';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Entri con una chiave creata per questa stanza. Nessuno lì dentro vede le tue tre parole.';

  @override
  String get linkStubFetchedOverTorBy => 'Scaricata via Tor · dal tuo dispositivo';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Scaricata via Tor · dal suo dispositivo';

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
  String get mediaBubblesFile => 'FILE';

  @override
  String get mediaBubblesAudioUnavailable => 'Audio non disponibile';

  @override
  String get mediaBubblesHidden => 'Nascosto';

  @override
  String get mediaBubblesPlaying => 'In riproduzione';

  @override
  String get mediaBubblesSendPhoto => 'Invia foto';

  @override
  String get mediaBubblesAddACaption => 'Aggiungi didascalia…';

  @override
  String get motionStandby => 'IN ATTESA';

  @override
  String get motionConnecting => 'CONNESSIONE';

  @override
  String get motionBuilding => 'COSTRUZIONE';

  @override
  String get motionPublishing => 'PUBBLICAZIONE';

  @override
  String get motionReady => 'PRONTO';

  @override
  String get motionPreparingToConnect => 'Preparazione alla connessione';

  @override
  String get motionFindingAPrivatePath => 'Ricerca di un percorso privato';

  @override
  String get motionCarvingThePath => 'Tracciamento del percorso';

  @override
  String get motionAnnouncingYourArrival => 'Annuncio del tuo arrivo';

  @override
  String get motionYouReAnonymous => 'Anonimato attivo';

  @override
  String get motionReadyToChat => 'Pronto a chattare';

  @override
  String get motionTorIsStartingIn => 'Tor si sta avviando in background. Questo grafico si illumina mentre la connessione prende forma.';

  @override
  String get motionMakingAFreshRoute => 'Creazione di un nuovo percorso attraverso relay anonimi.';

  @override
  String get motionBouncingThroughRelaysSo => 'Rimbalzo tra i relay perché nessuno possa risalire a te.';

  @override
  String get motionTellingTheNetworkYou => 'Comunico alla rete che sei online, senza rivelare dove.';

  @override
  String get motionYourIpIsHidden => 'Il tuo ip è nascosto. Solo chi ha il tuo Kryfo può raggiungerti.';

  @override
  String get motionAddressFinishing => 'I messaggi partono già tramite Tor. Il tuo indirizzo privato finisce di prepararsi in background.';

  @override
  String get motionBuilding2 => 'costruzione';

  @override
  String get motionOpen => 'aperto';

  @override
  String get motionLive => 'attivo';

  @override
  String motionCircuit(Object circuit) {
    return 'Circuito · *$circuit*';
  }

  @override
  String get motionDelivered => 'Consegnato';

  @override
  String get motionSent => 'Inviato';

  @override
  String get motion1Hop => '1 salto';

  @override
  String get motion3Hops => '3 salti';

  @override
  String get movedStripThisKryfoHasMoved => 'Questo Kryfo si è trasferito su un altro dispositivo. Niente di ciò che viene inviato da qui arriva a nessuno.';

  @override
  String get navBarChats => 'Chat';

  @override
  String get navBarTools => 'Strumenti';

  @override
  String get navBarSupport => 'Sostieni';

  @override
  String get navBarMe => 'Io';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Preparazione del tuo invito';

  @override
  String get pairCodePanelYourInviteIsNot => 'Il tuo invito non è ancora pronto';

  @override
  String get pairCodePanelWorking => 'In corso';

  @override
  String get pairCodePanelBurned => 'Quel codice è sparito. Creane uno nuovo quando sono pronti.';

  @override
  String get pairCodePanelCodeCopied => 'Codice copiato';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Sparisce tra $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'L\'altra persona tocca aggiungi, sceglie codice e scrive queste cifre.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Messaggi fissati · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Messaggi fissati';

  @override
  String get pinsPhoto => 'Foto';

  @override
  String get pinsVoiceMessage => 'Messaggio vocale';

  @override
  String get pinsMessage => 'Messaggio';

  @override
  String pinsToday(Object hm) {
    return 'Oggi · $hm';
  }

  @override
  String get pinsPinned => 'Fissato';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength di $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Ancora niente di fissato qui. Tieni premuto un messaggio e scegli Fissa: resterà qui per tutti nella chat.';

  @override
  String get pinsJump => 'Vai';

  @override
  String get pinsUnpin => 'Sfissa';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · scaricata via Tor';
  }

  @override
  String get previewStripDropThePreview => 'Togli l\'anteprima';

  @override
  String get previewStripAddPreview => 'Aggiungi anteprima';

  @override
  String get previewStripFetchingOverTor => 'Scaricamento via Tor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Niente scorciatoie, niente tracce';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'La rete che protegge la tua privacy si sta scaldando';

  @override
  String get torBootSplashMadeOnThisPhone => 'Creato su questo telefono. Non viene inviato niente da nessuna parte.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Creato su questo computer. Non viene inviato niente da nessuna parte.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'Il primo avvio richiede un momento · solo all\'accensione';

  @override
  String get torBootSplashTakingLonger => 'Ci sta mettendo più del solito';

  @override
  String get torBootSplashHopEntry => 'Ingresso';

  @override
  String get torBootSplashHopMiddle => 'Centro';

  @override
  String get torBootSplashHopExit => 'Uscita';

  @override
  String get videoBubbleNothingHereOpensThat => 'Qui niente può aprirlo · lo condivido';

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
  String get notificationsChannelName => 'Messaggi';

  @override
  String get cameraClose => 'Chiudi';

  @override
  String get cameraFlash => 'Flash';

  @override
  String get cameraPhoto => 'Foto';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Rifai';

  @override
  String get seenIntroductions => 'Presentazioni';

  @override
  String get donateAddress => 'Indirizzo';

  @override
  String get donateCopy => 'Copia';

  @override
  String get donateDone => 'Fatto';

  @override
  String get donateTierSupporter => 'Sostenitore';

  @override
  String get donateTierPatron => 'Mecenate';

  @override
  String get donateTierGuardian => 'Custode';

  @override
  String get chatBlock => 'Blocca';

  @override
  String get chatDecline => 'Rifiuta';

  @override
  String get chatAccept => 'Accetta';

  @override
  String get bridgesConnecting => 'In connessione';

  @override
  String get restoreMade => 'Creato';

  @override
  String get restoreContacts => 'Contatti';

  @override
  String get restoreMessages => 'Messaggi';

  @override
  String get restoreAttachments => 'Allegati';

  @override
  String get restoreHiddenChats => 'Chat nascoste';

  @override
  String get restoreHiddenFollow => 'Le tue chat nascoste, con un nuovo PIN delle chat nascoste che sceglierai alla fine.';

  @override
  String get restoreChooseHiddenPin => 'Questo backup contiene chat nascoste. Scegli un PIN delle chat nascoste per loro.';

  @override
  String get restoreHiddenLockFirst => 'Le chat nascoste hanno bisogno del blocco app, quindi prima Kryfo riceve un PIN tutto suo.';

  @override
  String get profileIdentity => 'Identità';

  @override
  String get avatarPickerShape => 'Forma';

  @override
  String get avatarPickerColour => 'Colore';

  @override
  String get avatarPickerTurn => 'Ruota';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString di $countString';
  }

  @override
  String get avatarPickerYourInitial => 'La tua iniziale';

  @override
  String get transportStatus => 'Stato';

  @override
  String get transportBootstrap => 'Avvio';

  @override
  String get transportNetwork => 'Rete';

  @override
  String get transportConnectivity => 'Connettività';

  @override
  String get transportRelays => 'Relay';

  @override
  String get transportTraffic => 'Traffico';

  @override
  String get transportContacts => 'Contatti';

  @override
  String get transportKnown => 'Noti';

  @override
  String get transportListening => 'In ascolto';

  @override
  String get transportMemory => 'Memoria';

  @override
  String get settingsConnected => 'Connesso';

  @override
  String get settingsOn => 'Attivo';

  @override
  String get settingsOff => 'Disattivato';

  @override
  String get settingsPaused => 'In pausa';

  @override
  String get settingsCoverFast => 'In pausa in modalità veloce';

  @override
  String get settingsCoverAlwaysOn => 'Richiede Sempre attivo';

  @override
  String get settingsCoverSaver => 'In pausa con Risparmio dati';

  @override
  String get settingsCoverPush => 'In pausa per un po’ dopo il push';

  @override
  String get settingsCoverOffline => 'In pausa offline';

  @override
  String get settingsCoverStarting => 'Avvio…';

  @override
  String get settingsCoverStartingLine => 'In attesa che i nostri server siano pronti';

  @override
  String get coverInfoLabel => 'Info sul traffico di copertura leggero';

  @override
  String get coverInfoBody => 'Invia piccoli messaggi fittizi alla tua casella di posta mentre usi Kryfo, così i tuoi messaggi veri sono più difficili da individuare.';

  @override
  String get coverInfoRunsWhen => 'Funziona quando:';

  @override
  String get coverInfoPrivate => 'La modalità Privato è attiva';

  @override
  String get coverInfoSaverOff => 'Risparmio dati è disattivato';

  @override
  String get coverInfoOpen => 'Kryfo è aperto (o nell’area di notifica su PC)';

  @override
  String get coverInfoGotIt => 'Ho capito';

  @override
  String get coverInfoMet => 'Sì';

  @override
  String get coverInfoNotMet => 'Non ora';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsSecurity => 'Sicurezza';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsProtectBackup => 'Backup';

  @override
  String get settingsBackupNotYet => 'Non ancora';

  @override
  String get settingsBackupToday => 'Oggi';

  @override
  String get settingsBackupYesterday => 'Ieri';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '$count giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Voce';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get wallpaperGradients => 'Sfumature';

  @override
  String get wallpaperPatterns => 'Motivi';

  @override
  String get wallpaperMoods => 'Umori';

  @override
  String get confirmSheetKeep => 'Tieni';

  @override
  String get confirmSheetSave => 'Salva';

  @override
  String get confirmSheetCancel => 'Annulla';

  @override
  String get bridgesFoundAVolunteer => 'Trovato un volontario, mi connetto';

  @override
  String get bridgesScanABridgeCode => 'Scansiona un codice bridge';

  @override
  String get settingsBridgesForNetworksThat => 'Bridge, per le reti che bloccano Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Il Progetto Tor non risponde';

  @override
  String get torBootSplashConnect => 'Connetti';

  @override
  String get bridgesOffline => 'Offline';

  @override
  String get bridgesNothingGotThrough => 'Non è passato niente';

  @override
  String get bridgesPasteABridge => 'Incolla un bridge';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo può chiedere un bridge al Progetto Tor per aggirare il blocco.';

  @override
  String get bridgesNotNeededRightNow => 'Non serve adesso';

  @override
  String get bridgesBuiltInBridges => 'Bridge integrati';

  @override
  String get bridgesKryfoCanGetAround => 'Ora Kryfo può aggirare i blocchi di Tor';

  @override
  String get bridgesThatSNotABridge => 'Questa non è una riga bridge';

  @override
  String get transportBridgeError => 'Ultimo errore';

  @override
  String get bridgesDirect => 'Diretto';

  @override
  String get bridgesAskingTheTorProject => 'Chiedo al Progetto Tor cosa funziona qui…';

  @override
  String get bridgesNoneOfTheseAre => 'Nessuna di queste è una riga bridge che Kryfo capisce.';

  @override
  String get bridgesAutomatic => 'Automatico';

  @override
  String get bridgesStraightToTor => 'Diretto a Tor, senza bisogno di bridge';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo si connette appena torni online.';

  @override
  String get bridgesMore => 'Altro';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Provo un\'altra strada… ($attempt di $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Cerco un volontario';

  @override
  String get bridgesFastestWhereTorIsnt => 'Più veloce dove Tor non è bloccato. Kryfo non si connette mai fuori da Tor.';

  @override
  String get transportBridgePhase => 'Fase';

  @override
  String get bridgesAsleepBetweenCheckIns => 'In pausa tra un controllo e l\'altro';

  @override
  String get bridgesThroughABridge => 'Tramite un bridge';

  @override
  String get bridgesAskingForAFreshBridge => 'Chiedo al Progetto Tor un nuovo bridge';

  @override
  String get bridgesBuiltIn => 'integrato';

  @override
  String get bridgesPasteOrScanALineDesk => 'Incolla una riga dal Progetto Tor o da una persona di fiducia.';

  @override
  String get bridgesDetails => 'Dettagli';

  @override
  String get transportBridgeMode => 'Bridge';

  @override
  String get bridgesYourBridgeCouldNot => 'Il tuo bridge non è partito';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo resta offline piuttosto che connettersi senza.';

  @override
  String get bridgesSignInToThisWifi => 'Accedi a questo Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'Questa rete chiede prima un accesso. Appena sei dentro, Kryfo si connette.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Questa rete chiede prima un accesso. Accedi dal browser, o controlla la connessione di rete del computer. Appena sei dentro, Kryfo si connette.';

  @override
  String get bridgesWaitingForWifiSignIn => 'In attesa dell’accesso al Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Apri impostazioni Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Tramite bridge integrati';

  @override
  String get bridgesUsingSnowflake => 'Tramite Snowflake';

  @override
  String get bridgesUsingTorProject => 'Tramite bridge del Progetto Tor';

  @override
  String get bridgesBridgeRemoved => 'Bridge rimosso';

  @override
  String get bridgesUndo => 'Annulla';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Rimuovi bridge $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Attiva Automatico';

  @override
  String get bridgesPasteABridgeLine => 'Incolla una riga bridge';

  @override
  String get bridgesInUse => 'In uso';

  @override
  String get bridgesPasteTheLineThey => 'Incolla una riga bridge o scansiona il suo codice. Prendi righe dal Progetto Tor o da persone che conosci.';

  @override
  String get bridgesYouReOnAMode => 'La tua modalità non usa Tor. Queste scelte valgono quando torni a Tor.';

  @override
  String get bridgesPasteOrScanALine => 'Incolla o scansiona una riga dal Progetto Tor o da una persona di fiducia.';

  @override
  String get bridgesNothingYet => 'Ancora niente';

  @override
  String get torBootSplashIfTorIsBlocked => 'Se dove ti trovi Tor è bloccato o sorvegliato, Kryfo può invece avviarsi tramite un bridge.';

  @override
  String get bridgesScanACode => 'Scansiona un codice';

  @override
  String get bridgesSwitchToAutomatic => 'Passa ad Automatico';

  @override
  String get bridgesClockWrong => 'La data o l\'ora del telefono sembrano sbagliate';

  @override
  String get bridgesClockWrongDesk => 'La data o l\'ora del computer sembrano sbagliate';

  @override
  String get bridgesClockWrongFix => 'Correggile nelle impostazioni del telefono.';

  @override
  String get bridgesClockWrongFixDesk => 'Correggile nelle impostazioni del computer.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Qui Tor è bloccato o sorvegliato';

  @override
  String get torBootSplashStartThroughABridge => 'Avvia tramite un bridge';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Qui Kryfo non prova mai Tor in chiaro. Trova da solo un bridge che funziona, oppure scegline uno tuo subito dopo.';

  @override
  String get bridgesTryingAnotherWay => 'Provo un\'altra strada…';

  @override
  String get bridgesFindingAWayIn => 'Cerco una strada…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Passa dal computer di un volontario. Difficile da bloccare, lento ad avviarsi.';

  @override
  String get bridgesTorSeemsBlocked => 'Tor sembra bloccato su questa rete';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor è bloccato su questa rete';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo non è riuscito a leggere $countString di queste righe',
      one: 'Kryfo non è riuscito a leggere $countString di queste righe',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, senza bridge';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo trova una strada che funziona dove ti trovi.';

  @override
  String get bridgesTorVpnLine => 'Dentro una VPN Tor come Orbot, Kryfo parte da un bridge.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Questo bridge non riesce a passare';

  @override
  String get bridgesBridgesTheTorProject => 'Bridge che il Progetto Tor ti ha dato in precedenza.';

  @override
  String get bridgesConnectingDots => 'Connessione…';

  @override
  String get bridgesNotNow => 'Non ora';

  @override
  String get bridgesObfs4BridgesThatCome => 'Bridge inclusi in Kryfo (obfs4). Veloci da provare, spesso bloccati.';

  @override
  String get bridgesYourNetworkMayBe => 'La tua rete potrebbe essere limitata';

  @override
  String get bridgesCheckingForMessages => 'Controllo i messaggi…';

  @override
  String get bridgesSavedLines => 'Righe salvate';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Incolla una riga bridge. Prendi righe dal Progetto Tor o da persone che conosci.';

  @override
  String get bridgesPastedLower => 'incollato';

  @override
  String get bridgesAlmostThere => 'Ci siamo quasi';

  @override
  String get bridgesUseThisBridge => 'Usa questo bridge';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usa questi $countString bridge',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Metodo';

  @override
  String get bridgesPointAtTheBridge => 'Inquadra il codice QR del bridge';

  @override
  String get bridgesConnectingThroughYourBridge => 'Mi connetto tramite il tuo bridge…';

  @override
  String get bridgesThisLineIsTooLong => 'Questa riga è troppo lunga per Tor.';

  @override
  String get bridgesAutomaticFindsAWay => 'Automatico trova da solo una strada quando Tor è bloccato. Per trovare un bridge, Kryfo può chiedere al Progetto Tor, se sei d’accordo.';

  @override
  String get bridgesFromTheTorProjectLower => 'dal Progetto Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'I bridge possono smettere di funzionare senza preavviso. Automatico può trovare un\'altra strada.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Quando Tor è bloccato, Automatico chiede al Progetto Tor cosa funziona nel tuo paese.';

  @override
  String get bridgesPlainAdvice => 'Kryfo sceglie i bridge in automatico. Snowflake e WebTunnel funzionano quasi ovunque. Se uno non si connette, provane un altro, prendi un bridge privato dal Progetto Tor o chiedi una riga bridge a un amico.';

  @override
  String get bridgesPrivateHint => 'Non si connette in automatico? Prendi un bridge privato dal Progetto Tor, poi incollalo qui sotto.';

  @override
  String get bridgesPrivateWebsite => 'Sito web';

  @override
  String get bridgesPrivateEmail => 'Posta';

  @override
  String get bridgesPrivateEmailFrom => 'Invialo da Gmail o Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Copia $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what copiato';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Apri $what';
  }

  @override
  String get bridgesWatchedTitle => 'La mia rete è sorvegliata';

  @override
  String get bridgesWatchedLine => 'Kryfo non prova mai Tor senza un bridge.';

  @override
  String get bridgesWatchedFastCost => 'La tua rete può vedere che usi Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'La tua rete può vedere che usi Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Ora su Automatico, così Tor parte sempre da un bridge';

  @override
  String get bridgesAskTorProject => 'Chiedi al Progetto Tor';

  @override
  String get bridgesTooLongForTor => 'Troppo lunga per Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo non può usare questa riga';

  @override
  String get bridgesTryAutomatic => 'Prova Automatico';

  @override
  String get bridgesNoInternet => 'Niente internet';

  @override
  String get bridgesConnection => 'Connessione';

  @override
  String get bridgesGetABridge => 'Ottieni un bridge';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageMatchPhone => 'Come il telefono';

  @override
  String get languageMatchPhoneDesk => 'Come il sistema';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Come il telefono ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Come il sistema ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo si ridisegna nella nuova lingua e si apre sulle tue chat.';

  @override
  String languageButton(Object language) {
    return 'Lingua: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo è attivo';

  @override
  String get androidServiceText => 'La tua linea cifrata resta aperta perché arrivino i messaggi';

  @override
  String get androidChannelName => 'Connessione attiva';

  @override
  String get androidChannelDescription => 'Tiene Kryfo connesso perché i messaggi cifrati arrivino mentre è chiuso. Se lo disattivi, la consegna si ferma.';

  @override
  String get videoViewerPlay => 'Riproduci';

  @override
  String get videoViewerPause => 'Pausa';

  @override
  String get videoViewerPlayAgain => 'Riproduci di nuovo';

  @override
  String get videoViewerCannotPlay => 'Questo telefono non riesce a riprodurre il video qui.';

  @override
  String get videoViewerCannotPlayDesk => 'Questo computer non riesce a riprodurre il video qui.';

  @override
  String get videoViewerOpenElsewhere => 'Apri in un’altra app';

  @override
  String get photoKnowsLookedFor => 'Cercato';

  @override
  String get photoKnowsNotInIt => 'Assente';

  @override
  String get languageNameEn => 'Inglese';

  @override
  String get languageNameDe => 'Tedesco';

  @override
  String get languageNameFr => 'Francese';

  @override
  String get languageNameEs => 'Spagnolo';

  @override
  String get languageNamePt => 'Portoghese (Brasile)';

  @override
  String get languageNameIt => 'Italiano';

  @override
  String get languageNameRu => 'Russo';

  @override
  String get languageNameUk => 'Ucraino';

  @override
  String get languageNameTr => 'Turco';

  @override
  String get languageNameZh => 'Cinese (semplificato)';

  @override
  String get languageNameZhHant => 'Cinese (tradizionale)';

  @override
  String get languageNameVi => 'Vietnamita';

  @override
  String get languageNameId => 'Indonesiano';

  @override
  String get languageNameFa => 'Persiano';

  @override
  String get languageNameAr => 'Arabo';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNamePl => 'Polacco';

  @override
  String get languageNameJa => 'Giapponese';

  @override
  String get languageNameKo => 'Coreano';

  @override
  String get languageNameBn => 'Bengalese';

  @override
  String get languageNameMy => 'Birmano';

  @override
  String get languageNameUr => 'Urdu';

  @override
  String get languageNameAm => 'Amarico';

  @override
  String get languageLaterLine => 'Puoi cambiarla quando vuoi nelle impostazioni.';

  @override
  String get plusAdd => 'Aggiungi alla chat';

  @override
  String get plusPhotos => 'Foto e video';

  @override
  String get plusFile => 'File';

  @override
  String get plusIntroduce => 'Presenta qualcuno';

  @override
  String get plusSendFile => 'Invia un file';

  @override
  String get pollAttach => 'Sondaggio';

  @override
  String get pollNewTitle => 'Nuovo sondaggio';

  @override
  String get pollQuestionHint => 'Chiedi qualcosa al gruppo';

  @override
  String get pollOptionsLabel => 'Opzioni';

  @override
  String pollOptionHint(Object n) {
    return 'Opzione $n';
  }

  @override
  String get pollAddOption => 'Aggiungi un’opzione';

  @override
  String get pollMaxLine => 'Al massimo dodici opzioni.';

  @override
  String get pollMultiple => 'Più risposte';

  @override
  String get pollMultipleLine => 'Si può sceglierne più di una.';

  @override
  String get pollSend => 'Invia sondaggio';

  @override
  String get pollKind => 'Sondaggio';

  @override
  String get pollKindMulti => 'Sondaggio · più risposte';

  @override
  String get pollKindClosed => 'Risultato finale';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voti',
      one: '$count voto',
      zero: 'Ancora nessun voto',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Vota';

  @override
  String get pollTakeBack => 'Ritira il mio voto';

  @override
  String get pollClose => 'Chiudi sondaggio';

  @override
  String get pollCloseTitle => 'Chiudere questo sondaggio?';

  @override
  String get pollCloseLine => 'Tutti vedono il risultato finale e nessuno potrà più votare.';

  @override
  String get pollCloseYes => 'Chiudilo';

  @override
  String pollPreview(Object question) {
    return 'Sondaggio: $question';
  }

  @override
  String get pollWhoVoted => 'Chi ha votato';

  @override
  String get pollNobody => 'Ancora nessuno';

  @override
  String get pollYou => 'Tu';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Scegline una';

  @override
  String get pollPickSeveral => 'Scegline una o più';

  @override
  String get searchHint => 'Cerca in chat e messaggi';

  @override
  String get searchFilterAll => 'Tutto';

  @override
  String get searchFilterPhotos => 'Foto';

  @override
  String get searchFilterVideos => 'Video';

  @override
  String get searchFilterFiles => 'File';

  @override
  String get searchFilterLinks => 'Link';

  @override
  String get searchChats => 'Chat';

  @override
  String get searchMessages => 'Messaggi';

  @override
  String get searchIntroTitle => 'Cerca nelle tue chat';

  @override
  String get searchIntroLine => 'Nomi, parole, foto, file e link. La ricerca avviene su questo telefono e non invia niente da nessuna parte.';

  @override
  String get searchIntroLineDesk => 'Nomi, parole, foto, file e link. La ricerca avviene su questo computer e non invia niente da nessuna parte.';

  @override
  String get searchNothing => 'Nessun risultato';

  @override
  String get searchNothingLine => 'Prova un’altra parola o un altro filtro.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '$count risultato',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altri $count',
      one: '$count altro',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Aggiungo i messaggi più vecchi · $share';
  }

  @override
  String get searchClear => 'Cancella';

  @override
  String get handleShowInSearch => 'Mostrami nella ricerca';

  @override
  String handleShownAs(Object name) {
    return 'Mostrato come $name';
  }

  @override
  String get handleNameInSearch => 'Nome nella ricerca';

  @override
  String get handleNameInSearchLine => 'Facoltativo. Appare accanto al tuo nome utente quando qualcuno cerca. Chiunque può trovare questo nome utente e scriverti.';

  @override
  String get handleNameHint => 'Il tuo nome, o lascia vuoto';

  @override
  String get handleShowMe => 'Mostrami';

  @override
  String get handleSearchOff => 'Non sei più nella ricerca';

  @override
  String handleSearchOn(Object handle) {
    return 'Sei nella ricerca come @$handle';
  }

  @override
  String get handleRegistryFailed => 'Il registro non ha risposto.\nRiprova tra un minuto.';

  @override
  String get handleStillReaching => 'Sto ancora raggiungendo il registro.\nVia Tor può volerci un po\'.';

  @override
  String get handleSearchNeedsTor => 'La ricerca per nome utente richiede Tor. Nel frattempo, aggiungi tramite QR o link.';

  @override
  String get handleNeedsTor => 'I nomi utente passano da Tor.\nFunzionano appena Tor si collega.';

  @override
  String get handleRegistryBusy => 'Il registro è occupato.\nRiprova tra un minuto.';

  @override
  String get handleRefusedFull => 'Il registro ha detto no: al momento è pieno.';

  @override
  String get handleRefusedOlder => 'Il registro ha detto no: ha già una modifica più recente.\nControlla l’ora e riprova.';

  @override
  String get handleRefusedBadInvite => 'Il registro ha detto no: non è riuscito a leggere il tuo invito.';

  @override
  String get handleRefusedNotYourInvite => 'Il registro ha detto no: l’invito non viene dalla tua chiave.';

  @override
  String get handleRefusedUpdate => 'Il registro ha detto no: questa versione di Kryfo è troppo vecchia.\nAggiorna Kryfo per usare i nomi utente.';

  @override
  String get handleRefused => 'Il registro ha detto no.';

  @override
  String get handleGetABridge => 'Ottieni un bridge';

  @override
  String get handleCheckClock => 'Controlla data e ora del telefono, poi riprova.';

  @override
  String get handleCheckClockDesk => 'Controlla data e ora del computer, poi riprova.';

  @override
  String get searchPeople => 'Persone';

  @override
  String searchPeopleAsk(Object query) {
    return 'Cerca «$query» tra i nomi utente pubblici';
  }

  @override
  String get searchPeopleLine => 'Chiesto tramite Tor. Il registro non ne tiene traccia.';

  @override
  String get searchPeopleNone => 'Nessun nome utente pubblico corrisponde';

  @override
  String get searchPeopleOffline => 'Tor non è ancora pronto';

  @override
  String get searchPeopleBusy => 'Troppe ricerche in questo momento. Riprova tra poco.';

  @override
  String get searchPeopleUnreachable => 'Il registro non ha risposto';

  @override
  String get peopleVerified => 'Nome utente verificato';

  @override
  String get peopleAdd => 'Aggiungi';

  @override
  String peopleFingerprint(Object fp) {
    return 'Impronta della chiave · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Controlla che corrisponda a quella che vede nella sua app.';

  @override
  String get peopleAdding => 'Aggiungo…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Nessuno ha registrato $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Quel nome utente è già preso';

  @override
  String get pinPickDifferent => 'Scegli un altro PIN';

  @override
  String get lockFingerAfterPin => 'Digita il PIN una volta per usare di nuovo l\'impronta.';

  @override
  String get lockFingerLockedOut => 'Troppi tentativi con l\'impronta. Usa il PIN, oppure sblocca una volta il telefono con il suo blocco schermo per usare di nuovo l\'impronta.';

  @override
  String get lockFingerRefused => 'Il telefono non ha mantenuto lo sblocco con l\'impronta per Kryfo, quindi è disattivato. Il PIN funziona ancora.';

  @override
  String get lockFingerTryAgain => 'Il telefono era occupato in quel momento. Riprova con l\'impronta o usa il PIN.';

  @override
  String get pinsFingerRefused => 'Il telefono non ha permesso di attivare lo sblocco con l\'impronta per Kryfo. Il PIN funziona ancora.';

  @override
  String get pinsAdvanced => 'Protezione avanzata';

  @override
  String get pinsAdvancedLine => 'Per quando qualcuno ti costringe a sbloccare il telefono.';

  @override
  String get pinsAdvancedLineDesk => 'Per quando qualcuno ti costringe a sbloccare il computer.';

  @override
  String get pinsWipeLine => 'Digitato nella schermata di blocco, cancella Kryfo da questo telefono.';

  @override
  String get pinsWipeLineDesk => 'Digitato nella schermata di blocco, cancella Kryfo da questo computer.';

  @override
  String get pinsDecoyPin => 'PIN esca';

  @override
  String get pinsDecoyLine => 'Apre un Kryfo vuoto, come appena installato.';

  @override
  String get pinsChangeDecoyPin => 'Cambia PIN esca';

  @override
  String get pinsRemoveTheDecoyPin => 'Rimuovere il PIN esca?';

  @override
  String get pinsTheDecoyGoes => 'Il Kryfo vuoto che apre se ne va con lui.';

  @override
  String get pinsTurnOffWithDecoy => 'Tutti i PIN vengono rimossi, e con loro l\'esca, il suo Kryfo e tutte le chat nascoste. Chiunque abbia in mano il tuo telefono apre Kryfo al posto tuo.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Tutti i PIN vengono rimossi, e con loro l\'esca, il suo Kryfo e tutte le chat nascoste. Chiunque usi il tuo computer apre Kryfo al posto tuo.';

  @override
  String get pinsHowThisWorks => 'Come funziona';

  @override
  String get flowEnterYourPin => 'Inserisci il tuo PIN';

  @override
  String get flowEnterYourPinLine => 'Quello che apre Kryfo.';

  @override
  String get flowWipeTitle => 'Un PIN di cancellazione';

  @override
  String get flowWipe1 => 'Digitato nella schermata di blocco al posto del tuo PIN, cancella Kryfo da questo telefono e lo chiude. Per chi guarda, l\'app si è semplicemente fermata.';

  @override
  String get flowWipe1Desk => 'Digitato nella schermata di blocco al posto del tuo PIN, cancella Kryfo da questo computer e lo chiude. Per chi guarda, l\'app si è semplicemente fermata.';

  @override
  String get flowWipe2 => 'Porta con sé ogni chat e la tua identità, e l\'esca se ce l\'hai.';

  @override
  String get flowWipeChoose => 'Scegli un PIN di cancellazione';

  @override
  String get flowWipeDone => 'PIN di cancellazione impostato';

  @override
  String get flowWipeDoneLine => 'Nulla nella schermata di blocco mostra che esiste.';

  @override
  String get flowDecoyTitle => 'Un PIN esca';

  @override
  String get flowDecoy1 => 'Apre un Kryfo vuoto, come appena installato.';

  @override
  String get flowDecoyFinger => 'Finché è impostato un PIN esca, questa app si apre solo con il tuo PIN. Se nell\'esca l\'impronta è attiva, un dito apre l\'esca, mai questa app.';

  @override
  String get flowDecoyDigits => 'Usa lo stesso numero di cifre del tuo PIN, perché chi guarda può contare i puntini.';

  @override
  String get flowDecoyShade => 'Le notifiche già nella tendina sono già state viste. Finché l\'esca è aperta, non ne compaiono di nuove.';

  @override
  String get flowDecoyShadeDesk => 'Le notifiche già sullo schermo sono già state viste. Finché l\'esca è aperta, non ne compaiono di nuove.';

  @override
  String get flowDecoyChoose => 'Scegli un PIN esca';

  @override
  String get flowDecoyDone => 'PIN esca impostato';

  @override
  String get flowDecoyDoneLine => 'Digitalo nella schermata di blocco per aprire il Kryfo vuoto. Per uscirne, passa a un\'altra app e inserisci il tuo PIN.';

  @override
  String get flowLaw => 'In alcuni paesi rifiutarsi di sbloccare un telefono o nascondere dati alle autorità è di per sé un reato. Informati sulla legge dei posti in cui viaggi.';

  @override
  String get flowLawDesk => 'In alcuni paesi rifiutarsi di sbloccare un dispositivo o nascondere dati alle autorità è di per sé un reato. Informati sulla legge dei posti in cui viaggi.';

  @override
  String get howWipe => 'Digitato nella schermata di blocco, il PIN di cancellazione cancella ogni chat, la tua identità e ogni esca, poi chiude Kryfo. Funziona anche mentre il tastierino è bloccato dopo tentativi sbagliati.';

  @override
  String get howDecoy => 'Il PIN esca apre un secondo Kryfo, vuoto, con tre parole sue. I messaggi al tuo vero Kryfo continuano ad arrivare sotto, in silenzio. Per uscire dall\'esca, passa a un\'altra app e inserisci il tuo PIN.';

  @override
  String get flowNotSet => 'Non è stato possibile impostarlo. Riprova.';

  @override
  String get pinsHiddenChats => 'Chat nascoste';

  @override
  String get pinsHiddenLine => 'Le chat scelte restano fuori vista finché non inserisci il PIN delle chat nascoste: non nell\'elenco, non nella ricerca, nessuna notifica.';

  @override
  String get pinsSetUp => 'Configura';

  @override
  String get pinsChangeHiddenPin => 'Cambia PIN delle chat nascoste';

  @override
  String get pinsHideMoreChats => 'Nascondi altre chat';

  @override
  String get pinsRemoveHiddenChats => 'Rimuovi chat nascoste';

  @override
  String get pinsRemoveHiddenTitle => 'Rimuovere le chat nascoste?';

  @override
  String get pinsRemoveHiddenLine => 'Tornano nel tuo elenco delle chat, e il PIN delle chat nascoste non apre più nulla.';

  @override
  String get pinsTurnOffHiddenFirst => 'Le chat nascoste hanno bisogno del blocco app. Rimuovile prima, e torneranno nel tuo elenco delle chat.';

  @override
  String get flowVaultTitle => 'Chat nascoste';

  @override
  String get flowVault1 => 'Scegli chat e gruppi da nascondere. Il tuo PIN apre Kryfo senza di loro. Un PIN delle chat nascoste apre tutto, chat nascoste comprese.';

  @override
  String get flowVault2 => 'Finché sono fuori vista, non mandano mai notifiche né mostrano contatori. I loro messaggi continuano ad arrivare e aspettano, sigillati, il tuo PIN delle chat nascoste.';

  @override
  String get flowVaultFinger => 'La tua impronta apre Kryfo senza le chat nascoste.';

  @override
  String get flowVaultDigits => 'Dai anche al tuo PIN sei cifre o più, perché chi guarda può contare i puntini.';

  @override
  String get flowVaultReplace => 'Già configurate? Apri Kryfo con il PIN delle chat nascoste e scegli Nascondi chat nel menu di una chat. Questo sostituisce tutte le chat nascoste che questo telefono ha già.';

  @override
  String get flowVaultReplaceDesk => 'Già configurate? Apri Kryfo con il PIN delle chat nascoste e scegli Nascondi chat nel menu di una chat. Questo sostituisce tutte le chat nascoste che questo computer ha già.';

  @override
  String get flowVaultChoose => 'Scegli un PIN delle chat nascoste';

  @override
  String get flowVaultChooseLine => 'Sei cifre o più.';

  @override
  String get flowEnterHiddenPinLine => 'Quello che apre le tue chat nascoste.';

  @override
  String get flowVaultForgetTitle => 'Ricorda questo PIN';

  @override
  String get flowVaultForget => 'Se dimentichi questo PIN, le tue chat nascoste sono perse per sempre. Nessuno può recuperarle.';

  @override
  String get flowVaultForgetOk => 'Ho capito';

  @override
  String get flowVaultPickTitle => 'Scegli le chat da nascondere';

  @override
  String get flowVaultPickLine => 'Lasciano ora il tuo elenco delle chat. Il tuo PIN delle chat nascoste le riporta in vista.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nascondi $countString chat',
      one: 'Nascondi $countString chat',
      zero: 'Non nascondere niente per ora',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Ancora nessuna chat da nascondere.';

  @override
  String get flowVaultBackupTitle => 'Fare un backup adesso?';

  @override
  String get flowBackupFirst => 'Fare prima un backup?';

  @override
  String get flowVaultBackupLine => 'Un backup fatto adesso contiene anche le tue chat nascoste, con una passphrase tutta sua. Se dimentichi il PIN delle chat nascoste, è l\'unico modo per ritrovarle.';

  @override
  String get flowVaultBackupNow => 'Fai un backup';

  @override
  String get flowVaultNotNow => 'Non ora';

  @override
  String get flowVaultDone => 'Chat nascoste configurate';

  @override
  String get flowVaultDoneLine => 'Digita il tuo PIN delle chat nascoste nella schermata di blocco per vederle. Passa a un\'altra app e tornano fuori vista. Per nascondere un\'altra chat più avanti, apri Kryfo con quel PIN e scegli Nascondi chat nel suo menu.';

  @override
  String get flowVaultChanged => 'PIN delle chat nascoste cambiato';

  @override
  String get flowVaultChangedLine => 'Le tue chat nascoste si aprono con il nuovo. Il vecchio ora non apre più nulla.';

  @override
  String get howVault => 'Il tuo PIN delle chat nascoste apre Kryfo con le chat nascoste; il tuo PIN e la tua impronta, senza. Per nascondere altre chat, apri Kryfo con quel PIN e scegli Nascondi chat. Configurare di nuovo le chat nascoste sostituisce quelle che questo telefono ha. Se dimentichi il PIN delle chat nascoste, sono perse per sempre.';

  @override
  String get howVaultDesk => 'Il tuo PIN delle chat nascoste apre Kryfo con le chat nascoste; il tuo PIN, senza. Per nascondere altre chat, apri Kryfo con quel PIN e scegli Nascondi chat. Configurare di nuovo le chat nascoste sostituisce quelle che questo computer ha. Se dimentichi il PIN delle chat nascoste, sono perse per sempre.';

  @override
  String get chatHide => 'Nascondi chat';

  @override
  String get groupHide => 'Nascondi gruppo';

  @override
  String get chatHidden => 'Nascosta';

  @override
  String get chatHiddenToast => 'Nascosta dal tuo elenco delle chat';

  @override
  String get chatShowInList => 'Mostra nell\'elenco delle chat';

  @override
  String get stickerOpen => 'Sticker';

  @override
  String get stickerRecent => 'Recenti';

  @override
  String stickerA11y(String emoji) {
    return 'Sticker $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Rimuovi dai recenti';

  @override
  String get stickerCouldNotLoad => 'Impossibile caricare gli sticker';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get timedMessageLabel => 'Messaggio a tempo';

  @override
  String get stickerNewer => 'Da un Kryfo più recente';

  @override
  String get devLinkMismatch => 'Questo link dice di essere Marios, ma la sua chiave non corrisponde. Non è stato aggiunto.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · ha creato Kryfo';

  @override
  String get devWelcome => 'Ciao, sono Marios, sviluppo Kryfo. Scrivimi di tutto: bug, idee, domande. Leggo tutto.';

  @override
  String get devPinned => 'Integrato in Kryfo';

  @override
  String get devAnonymous => 'Anonimo';

  @override
  String get devAboutLine => 'La chiave di Marios è integrata in Kryfo. Ogni suo messaggio viene controllato con essa, quindi nessun altro può scrivere al posto suo.';

  @override
  String get devKeyLabel => 'La sua chiave';

  @override
  String get devDeleteLine => 'Tutti i messaggi vengono eliminati, e la chat non tornerà.';

  @override
  String get devDeleteLineAnon => 'Tutti i messaggi e il nome creato per questa chat vengono eliminati, e la chat non tornerà.';

  @override
  String get devDeleteLineBack => 'Tutti i messaggi vengono eliminati, e la chat non tornerà. Anche ciò che hai inviato viene ritirato dal telefono di Marios.';

  @override
  String get devDeleteLineAnonBack => 'Tutti i messaggi e il nome creato per questa chat vengono eliminati, e la chat non tornerà. Anche ciò che hai inviato viene ritirato dal telefono di Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi non sono stati ritirati dal telefono di Marios',
      one: '$count messaggio non è stato ritirato dal telefono di Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Non è stato possibile eliminare la chat. Riprova.';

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
  String get settingsWriteToMarios => 'Scrivi a Marios';

  @override
  String get settingsWriteToMariosHint => 'Bug, idee, domande';

  @override
  String get seenDevChat => 'La chat con Marios';

  @override
  String get seenDevChatCell => 'Se scrivi';

  @override
  String get seenDevChatLine => 'Niente finché non scrivi. Poi quello che invii, e le tue tre parole, a meno che tu non scriva in forma anonima.';

  @override
  String get devWriteAnonymously => 'Scrivi in forma anonima';

  @override
  String get devUseMyWords => 'Usa le mie tre parole';

  @override
  String get devWhoSeesWhat => 'Come funziona';

  @override
  String get devWhoWords => 'Con le tue tre parole è una chat come le altre: Marios può risponderti, e il tuo volto e il tuo badge sostenitore restano con te.';

  @override
  String get devWhoAnon => 'Se scrivi in forma anonima, Kryfo crea un nuovo nome e nuove chiavi solo per questa chat. Restano su questo telefono e non vengono mai usati altrove.';

  @override
  String get devWhoAnonDesk => 'Se scrivi in forma anonima, Kryfo crea un nuovo nome e nuove chiavi solo per questa chat. Restano su questo computer e non vengono mai usati altrove.';

  @override
  String get devWhoNothingYet => 'Niente lascia il tuo telefono finché non invii il primo messaggio.';

  @override
  String get devWhoNothingYetDesk => 'Niente lascia il tuo computer finché non invii il primo messaggio.';

  @override
  String get devWhoChoiceStays => 'La tua scelta resta legata a questa chat.';

  @override
  String get devUpdateToWrite => 'Aggiorna Kryfo per scrivere a Marios.';

  @override
  String get devKeyCheckFailed => 'Impossibile verificare la chiave di Marios. Non è stato inviato nulla.';

  @override
  String get devLockLine => 'Marios li leggerà. Potrai scrivere ancora appena ti risponde.';

  @override
  String get devNewKey => 'Marios ha una nuova chiave';

  @override
  String get devStartNewChat => 'Inizia una nuova chat';

  @override
  String get devKeyRetired => 'Questa chiave è stata ritirata. Qui non si può più inviare né ricevere nulla.';

  @override
  String get devNamelessLine => 'Il nome creato per questa chat resta sul telefono dove è stato creato, quindi qui la chat si può solo leggere.';

  @override
  String get devNamelessLineDesk => 'Il nome creato per questa chat resta sul dispositivo dove è stato creato, quindi qui la chat si può solo leggere.';

  @override
  String get devStartNewLine => 'Tutti i messaggi qui vengono eliminati, e si apre una nuova chat.';

  @override
  String get devVoiceDisguised => 'La tua voce è camuffata in questa chat';

  @override
  String get devChatOptions => 'Opzioni della chat';

  @override
  String get requestsSomeoneNew => 'Qualcuno di nuovo';

  @override
  String get nameTakenTitle => 'Qualcun altro usa queste parole';

  @override
  String get nameTakenLine => 'Qualcuno qui ha avuto queste parole da una richiesta, una presentazione o un gruppo, con un\'altra chiave, e nessuno le ha verificate. Le parole si possono copiare. Se questo link viene dalla persona che conosci, usalo, poi confronta con lei il numero di sicurezza.';

  @override
  String get nameTakenChatLine => 'La tua chat con queste parole è arrivata da una richiesta, una presentazione o un gruppo, con un\'altra chiave, e nessuno l\'ha verificata. Le parole si possono copiare. Se questo link viene dalla persona che conosci, usalo: quella chat viene eliminata e confronti il numero di sicurezza in quella nuova. Non sei sicuro da dove arrivi il link? Tieni quello che hai.';

  @override
  String get nameTakenDeletedLine => 'Hai eliminato una chat con queste parole, che usava un\'altra chiave. Se questo link viene dalla persona che conosci, usalo e poi confronta con lei il numero di sicurezza.';

  @override
  String get nameTakenTombLine => 'Hai rimosso da questo telefono qualcuno con queste parole perché non era chi diceva di essere. Se questo link viene dalla persona che conosci, usalo e poi confronta con lei il numero di sicurezza.';

  @override
  String get nameTakenTombLineDesk => 'Hai rimosso da questo computer qualcuno con queste parole perché non era chi diceva di essere. Se questo link viene dalla persona che conosci, usalo e poi confronta con lei il numero di sicurezza.';

  @override
  String get nameTakenUse => 'Usa questo link';

  @override
  String get nameTakenKeep => 'Tengo quello che ho';

  @override
  String get appYourOwnInvite => 'È il tuo invito. Condividilo con qualcun altro per collegarvi.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id deve aggiornare Kryfo prima che possiate aggiungervi a vicenda.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Qui c\'è già qualcuno come $id, con un\'altra chiave. Confronta il numero di sicurezza con questa persona per capire chi è chi. Non è stato aggiunto nulla.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Hai verificato $id con un\'altra chiave. Non è stato aggiunto nulla.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'Hai bloccato $id. Sbloccalo da «Bloccati» nelle Impostazioni per aggiungerlo di nuovo.';
  }

  @override
  String get notThemNumbersDiffer => 'I numeri sono diversi';

  @override
  String get notThemLine => 'Se i numeri sono davvero diversi, forse qualcun altro sta usando il suo nome o si è messo tra voi.';

  @override
  String get notThemButton => 'Non è questa persona';

  @override
  String get notThemSheetTitle => 'Rimuovere questo contatto e bloccare la sua chiave?';

  @override
  String get notThemSheetLine => 'La chat, i suoi messaggi e i suoi file spariscono da questo telefono. Solo un link o un codice che aggiungi tu riprende le sue tre parole. Confronta il numero di sicurezza con chi aggiungi.';

  @override
  String get notThemSheetLineDesk => 'La chat, i suoi messaggi e i suoi file spariscono da questo computer. Solo un link o un codice che aggiungi tu riprende le sue tre parole. Confronta il numero di sicurezza con chi aggiungi.';

  @override
  String get notThemRemove => 'Rimuovi e blocca';

  @override
  String get notThemDone => 'Rimosso, e la sua chiave è bloccata';

  @override
  String get groupAdminGoneLine => 'Il suo admin è stato rimosso da questo telefono. Le modifiche al gruppo non ti arrivano più.';

  @override
  String get groupAdminGoneLineDesk => 'Il suo admin è stato rimosso da questo computer. Le modifiche al gruppo non ti arrivano più.';

  @override
  String get blockedKey => 'Chiave bloccata';

  @override
  String get appKeyBlocked => 'Hai bloccato questa chiave. Sbloccala da «Bloccati» nelle Impostazioni per aggiungerla.';

  @override
  String get devLinkGone => 'Hai eliminato la chat con Marios. Per iniziarne una nuova, tocca «Scrivi a Marios» nelle Impostazioni.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Troppi tentativi · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Riproduci la GIF';

  @override
  String get gifSentInside => 'Inviata dentro il tuo messaggio';

  @override
  String get gifOptInTitle => 'Cerca GIF, in privato';

  @override
  String get gifOptInLead => 'La ricerca di GIF ha bisogno di internet, quindi resta spenta finché non la vuoi.';

  @override
  String get gifOptInOverTor => 'Ricerca tramite Tor';

  @override
  String get gifOptInThroughKryfo => 'Ricerca tramite Kryfo';

  @override
  String get gifOptInAsksForYou => 'Il server di Kryfo chiede al servizio di GIF al posto tuo. Il servizio non ti vede mai, e il server non tiene traccia di ciò che hai cercato.';

  @override
  String get gifOptInAsksForYouFast => 'Il server di Kryfo chiede al servizio di GIF al posto tuo, così il servizio non ti vede mai. Su Veloce il nostro server vede il tuo indirizzo IP mentre cerchi, e non tiene traccia né di esso né di ciò che hai cercato.';

  @override
  String get gifOptInLikeAPhoto => 'La GIF viaggia cifrata, come una foto. Il telefono del tuo amico non scarica nulla.';

  @override
  String get gifOptInOffWhenever => 'Spegnila quando vuoi';

  @override
  String get gifOptInWhereToTurnOff => 'Impostazioni, Privacy, Ricerca GIF. Le GIF sul tuo telefono funzionano sempre anche senza.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Impostazioni, Privacy, Ricerca GIF. Le GIF sul tuo computer funzionano sempre anche senza.';

  @override
  String get gifTurnOn => 'Attiva la ricerca GIF';

  @override
  String get gifNotNow => 'Non ora';

  @override
  String gifAskOverTor(String brand) {
    return 'La ricerca GIF passa dal server di Kryfo tramite Tor. $brand non ti vede mai. La attivi?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'La ricerca GIF va dritta al server di Kryfo, che su Veloce vede il tuo indirizzo IP. $brand non ti vede mai. La attivi?';
  }

  @override
  String get gifAskTurnOn => 'Attiva';

  @override
  String get gifSearchOff => 'La ricerca GIF è disattivata';

  @override
  String get gifSavedOnPhone => 'Le GIF salvate sul telefono sono in *Su questo telefono*.';

  @override
  String get gifSavedOnPhoneDesk => 'Le GIF salvate sul computer sono in *Su questo computer*.';

  @override
  String get gifTab => 'GIF';

  @override
  String get gifPhoneTab => 'Su questo telefono';

  @override
  String get gifPhoneTabDesk => 'Su questo computer';

  @override
  String get gifSearchHint => 'Cerca GIF';

  @override
  String get gifClear => 'Cancella la ricerca';

  @override
  String get gifServiceNeverSeesYou => 'Il servizio di GIF non ti vede mai';

  @override
  String get gifTrending => 'Di tendenza';

  @override
  String get gifOffline => 'Tor si sta ancora collegando. Le GIF arrivano appena è pronto.';

  @override
  String get gifBusy => 'Troppe ricerche in questo momento. Riprova tra poco.';

  @override
  String get gifUnreachable => 'Il servizio GIF di Kryfo non ha risposto.';

  @override
  String get gifNothingFound => 'Nessuna GIF trovata. Prova altre parole.';

  @override
  String get gifCouldNotLoadMore => 'Impossibile caricarne altre';

  @override
  String get gifLoading => 'Caricamento delle GIF';

  @override
  String get gifCouldNotGet => 'Impossibile ottenere quella GIF. Riprova.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Cercata tramite Kryfo, $brand non ti vede mai.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'Le GIF salvate su questo telefono. Niente va online.';

  @override
  String get gifPhoneLineDesk => 'Le GIF salvate su questo computer. Niente va online.';

  @override
  String get gifPhoneChoose => 'Scegli una GIF';

  @override
  String get settingsGifSearch => 'Ricerca GIF';

  @override
  String get settingsGifSearchHint => 'Spenta finché non la attivi. Il server di Kryfo cerca per te, così il servizio di GIF non ti vede mai.';

  @override
  String get shareChooseChat => 'Scegli una chat';

  @override
  String get shareNoChats => 'Ancora nessuna chat';

  @override
  String get shareNoOne => 'Nessuno con cui condividere';

  @override
  String get shareCheckPhoto => 'Controlla questa foto';

  @override
  String get shareCheckVideo => 'Controlla questo video';

  @override
  String get shareSendCleanLine => 'Prima vengono tolti i dati nascosti';

  @override
  String get shareCheckLine => 'Guarda cosa contiene, qui sul telefono';

  @override
  String shareFileOverLimit(String max) {
    return 'I file possono arrivare a $max. Questo è più grande.';
  }

  @override
  String get shareSendFile => 'Inviare questo file?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inviare questi $count file?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Questa foto è di $size. Kryfo prepara foto fino a $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Ridotta, questa foto è ancora di $size. I file in questa chat possono arrivare a $max.';
  }

  @override
  String get valveStillConnecting => 'Ancora in connessione… I tuoi messaggi partono appena torna la connessione.';

  @override
  String get valveCouldNotReconnect => 'Kryfo non è riuscito a riconnettersi. Un riavvio risolve il problema e i tuoi messaggi restano.';

  @override
  String get valveRestartKryfo => 'Riavvia Kryfo';

  @override
  String get updateAvailable => 'Aggiornamento disponibile';

  @override
  String updateReady(String version) {
    return 'Kryfo $version è pronto da scaricare';
  }

  @override
  String get settingsCheckForUpdates => 'Controlla aggiornamenti';

  @override
  String get settingsCheckForUpdatesHint => 'Una volta al giorno tramite Tor. Chiede a kryfo.app l\'ultima versione e non invia nulla su di te.';

  @override
  String get settingsCheckNow => 'Controlla ora';

  @override
  String get settingsCheckNowBusy => 'Controllo…';

  @override
  String get updateOpenPage => 'Apri la pagina di download';

  @override
  String get updateNewest => 'Hai il Kryfo più recente';

  @override
  String get updateCouldNotCheck => 'Impossibile controllare. Riprova più tardi.';

  @override
  String get voiceDisguiseHere => 'Camuffa la mia voce qui';

  @override
  String get chatBlockScreenshots => 'Blocca screenshot';

  @override
  String get chatShotsWhenTheyUpdate => 'Disponibile quando usa l\'ultima versione di Kryfo su un telefono';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Disponibile in Kryfo per Android';

  @override
  String get chatShotsBothPhones => 'Kryfo blocca screenshot e registrazione dello schermo di questa chat su entrambi i telefoni, e anche copiare, inoltrare o salvare i messaggi dell\'altro.';

  @override
  String get chatShotsBlocksBoth => 'Blocca screenshot e registrazione dello schermo su entrambi i telefoni, e anche copiare, inoltrare o salvare i messaggi dell\'altro.';

  @override
  String get chatShotsBlockedHere => 'Kryfo blocca gli screenshot in questa chat';

  @override
  String get chatShotsMenuNote => 'Copiare, inoltrare e salvare i suoi messaggi è disattivato in questa chat';

  @override
  String get chatShotsKeptOpen => 'Aprire i suoi file in altre app è disattivato in questa chat';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString risultati · apri la chat per vederli',
      one: '$countString risultato · apri la chat per vederlo',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Salvato da una chat che blocca gli screenshot · apri la chat per vederlo';

  @override
  String get roomShotsMenuNote => 'Copiare, inoltrare e salvare i messaggi degli altri è disattivato in questa stanza';

  @override
  String get roomShotsKeptOpen => 'Aprire i file degli altri in altre app è disattivato in questa stanza';

  @override
  String get chatShotsYouTurnedOn => 'Hai attivato il blocco degli screenshot. Anche copiare, inoltrare e salvare i messaggi dell\'altro è disattivato.';

  @override
  String get chatShotsYouTurnedOff => 'Hai disattivato il blocco degli screenshot';

  @override
  String get chatNowPostQuantum => 'I messaggi di questa chat ora usano la cifratura post-quantistica';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name ha attivato il blocco degli screenshot. Anche copiare, inoltrare e salvare i messaggi dell\'altro è disattivato.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name ha disattivato il blocco degli screenshot';
  }

  @override
  String get roomShotsBlocked => 'Kryfo blocca screenshot e registrazione dello schermo di questa stanza su ogni telefono, e anche copiare, inoltrare o salvare i messaggi degli altri.';

  @override
  String get roomShotsBlockedDesk => 'Copiare, inoltrare e salvare i messaggi degli altri è disattivato in questa stanza. Kryfo per Android blocca anche screenshot e registrazione dello schermo.';

  @override
  String get roomShotsAlwaysOn => 'Sempre attivo in una stanza, su ogni telefono';

  @override
  String get roomShotsAlwaysOnDesk => 'Sempre attivo in una stanza, in Kryfo per Android';

  @override
  String get homeShotsPerChat => 'Il blocco degli screenshot ora è per chat.';

  @override
  String get homeShotsTurnOnForAll => 'Attivarlo in tutte le tue chat?';

  @override
  String get homeShotsTurnOn => 'Attiva per tutte';

  @override
  String get homeShotsLeaveOff => 'Lascia disattivato';

  @override
  String get homeShotsTheySeeIt => 'Kryfo li blocca anche sull\'altro telefono, e copiare, inoltrare e salvare i messaggi dell\'altro si disattiva. L\'altra persona vedrà che l\'hai attivato.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo ora blocca gli screenshot in $countString chat',
      one: 'Kryfo ora blocca gli screenshot in $countString chat',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'La tua voce è camuffata in questa chat';

  @override
  String get voiceSlideUpToLock => 'Scorri in alto per bloccare';

  @override
  String get voiceStopRecording => 'Interrompi la registrazione';

  @override
  String get voiceDeleteNote => 'Elimina la nota vocale';

  @override
  String get voiceDisguised => 'Camuffata';

  @override
  String get voiceYourVoice => 'La tua voce';

  @override
  String get voiceDisguiseThisNote => 'Camuffa questa nota';

  @override
  String get voiceNotDisguised => 'Non è stato possibile camuffare questa nota, quindi non è stata inviata';

  @override
  String get voiceNoRoom => 'Non c\'è abbastanza spazio libero su questo telefono. Libera un po\' di spazio e riprova.';

  @override
  String get voiceNoRoomDesk => 'Non c\'è abbastanza spazio libero su questo computer. Libera un po\' di spazio e riprova.';

  @override
  String get voiceNoRoomNotSent => 'Non c\'era abbastanza spazio per camuffare questa nota, quindi non è stata inviata';

  @override
  String get voiceDisguising => 'Camuffamento in corso';

  @override
  String get voiceLockedNotSent => 'Kryfo si è bloccato prima che il tuo messaggio vocale partisse, quindi non è stato inviato';

  @override
  String get voiceNotSent => 'Il tuo messaggio vocale non è stato inviato';

  @override
  String get settingsDisguiseByDefault => 'Camuffa la mia voce di default';

  @override
  String get settingsDisguiseByDefaultHint => 'Ogni chat può cambiarlo nel suo menu';

  @override
  String get fileInstallerLine => 'Questo è il file di installazione di un\'app. Installa app solo da persone di cui ti fidi.';

  @override
  String get fileAppInstaller => 'File di installazione di un\'app';

  @override
  String get fileSaveToDevice => 'Salva sul dispositivo';

  @override
  String get fileOpenHint => 'Si apre in un\'altra app';

  @override
  String get fileSaved => 'Salvato';

  @override
  String fileSavedIn(String place) {
    return 'Salvato in $place';
  }

  @override
  String get fileSavedUnchecked => 'Salvato, ma Kryfo non ha potuto verificare la copia';

  @override
  String get fileNotSaved => 'Impossibile salvare il file';

  @override
  String get fileNotSavedNoSpace => 'Non salvato: lì non c\'è abbastanza spazio';

  @override
  String fileTooBig(String size, String max) {
    return 'Questo file pesa $size. I file possono arrivare a $max.';
  }

  @override
  String get fileGoesAsItIs => 'Questo file parte così com\'è. Kryfo ripulisce foto, video, file PDF, Office e OpenDocument, e audio.';

  @override
  String get fileSomeGoAsTheyAre => 'Foto, video, documenti e audio vengono ripuliti. Gli altri file partono così come sono.';

  @override
  String get voiceStoppedAtLimit => 'I messaggi vocali si fermano a 30 minuti. Ascoltalo, poi invialo.';

  @override
  String get gettingMessagesHelperBody => 'Il suo server vede il tuo indirizzo IP e quando arrivano i messaggi.\nMai cosa dicono. Immediato e leggero.';

  @override
  String get gettingMessagesHelperUseOnion => 'Passa a Privato';

  @override
  String get gettingMessagesHelperSetUp => 'Configura';

  @override
  String get gettingMessagesHelperNote => 'Vengono mescolati falsi risvegli, così per il server dell\'app di supporto è più difficile capire quando arrivano i messaggi veri. Un server di supporto tuo rivela il suo indirizzo al nostro relay. Le chat nascoste, le stanze oltre le prime e, ogni tanto, un contatto normale, circa un mese su cinque, aspettano il controllo che Kryfo fa comunque ogni 15 minuti.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Richiede Privato';

  @override
  String get gettingMessagesHelperChecking => 'Controllo…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Il nostro relay non lo offre ancora';

  @override
  String get helperSheetNeedTitle => 'Ti serve un\'app di supporto';

  @override
  String get helperSheetNeedLine => 'Un\'app di supporto tiene una connessione leggera per tutte le tue app e sveglia Kryfo quando arriva qualcosa. Va bene qualsiasi app UnifiedPush, ntfy è un buon inizio.';

  @override
  String get helperSheetGetNtfy => 'Installa ntfy';

  @override
  String get helperSheetOtherApps => 'Altre app di supporto';

  @override
  String get helperSheetPickTitle => 'Scegli un\'app di supporto';

  @override
  String get helperSheetPickLine => 'Kryfo le chiede solo di svegliare l\'app. I tuoi messaggi non passano mai da lì.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name è pronto';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name non ha risposto. Riprova.';
  }

  @override
  String get homeHelperGoneTitle => 'La tua app di supporto non c\'è più';

  @override
  String get homeHelperGoneLine => 'Kryfo fa un controllo ogni 15 minuti finché non scegli un altro modo.';

  @override
  String get homeHelperGoneChoose => 'Scegli un altro modo';

  @override
  String get homeHelperRelayTitle => 'Il relay non sveglia più Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Il nostro relay al momento non accetta alcune registrazioni di questo telefono. Quelle chat arrivano con il controllo ogni 15 minuti, e Kryfo continua a provare. Anche scegliere un\'altra app di supporto o un altro server può aiutare.';

  @override
  String albumLabel(Object count) {
    return 'Album, $count elementi';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at di $total';
  }

  @override
  String albumMore(Object count) {
    return 'Altri $count';
  }

  @override
  String get albumOnItsWay => 'In arrivo';

  @override
  String get albumQuoted => 'Album';

  @override
  String get albumUnsendTitle => 'Ritirare questo album?';

  @override
  String get mediaSendAddMore => 'Aggiungi altri';

  @override
  String get mediaSendRemove => 'Rimuovi';

  @override
  String get mediaSendProtect => 'Proteggi dagli screenshot';

  @override
  String get mediaSendProtectedOn => 'Protette · gli screenshot sono bloccati';

  @override
  String mediaSendUpTo(Object count) {
    return 'Fino a $count alla volta';
  }

  @override
  String get mediaSendVideo => 'Invia video';

  @override
  String get requestSenderMediaLater => 'Foto e file si sbloccano quando ti accetta, per la sicurezza di entrambi.';

  @override
  String get requestReceiverMediaLater => 'Foto e file si sbloccano quando lo accetti, per la tua sicurezza.';

  @override
  String get groupEndedYou => 'Hai chiuso questo gruppo';

  @override
  String groupEndedBy(Object name) {
    return '$name ha chiuso questo gruppo';
  }

  @override
  String get groupEndedBar => 'Questo gruppo è stato chiuso';

  @override
  String get groupInfoEndGroup => 'Chiudi gruppo';

  @override
  String get groupInfoEndThisGroup => 'Chiudere questo gruppo per tutti?';

  @override
  String get groupInfoEndGroupLine => 'Viene eliminato per tutti: messaggi e media vengono rimossi dal telefono di ogni membro aggiornato.';

  @override
  String get groupInfoEndGroupLineDesk => 'Viene eliminato per tutti: messaggi e media vengono rimossi dal dispositivo di ogni membro aggiornato.';

  @override
  String get groupInfoDeleteGroup => 'Elimina gruppo';

  @override
  String get groupInfoDeleteThisGroup => 'Eliminare questo gruppo?';

  @override
  String get groupInfoDeleteGroupLine => 'Il gruppo chiuso sparisce dall\'elenco delle chat.';

  @override
  String get groupEndedOldNotice => 'Ho chiuso questo gruppo, quindi nessuno può più scriverci. Aggiorna Kryfo per vederlo chiuso.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo lo rimuove dal telefono di ogni membro che ha l\'aggiornamento.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo lo rimuove dal dispositivo di ogni membro che ha l\'aggiornamento.';

  @override
  String get translateAction => 'Traduci';

  @override
  String get translateShowOriginal => 'Mostra originale';

  @override
  String translateBarTo(Object language) {
    return 'Traduci · $language';
  }

  @override
  String get translateBarMore => 'Opzioni di traduzione';

  @override
  String translateBarNever(Object language) {
    return 'Non proporre più · $language';
  }

  @override
  String get translateBarHide => 'Nascondi in questa chat';

  @override
  String get translateWorking => 'Traduzione in corso…';

  @override
  String get translateFailed => 'Impossibile tradurre';

  @override
  String translateNotAvailable(String language) {
    return 'Traduzione non ancora disponibile per $language';
  }

  @override
  String translateFrom(Object language) {
    return 'Tradotto · $language';
  }

  @override
  String get translateViaEnglish => 'Tradotto tramite l\'inglese';

  @override
  String get translateLangZh => 'Cinese';

  @override
  String translatePackTitle(Object language) {
    return 'Traduzione su questo telefono: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Traduzione su questo computer: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'I messaggi vengono tradotti su questo telefono e non lo lasciano mai. Serve il pacchetto lingua $language, circa $size, scaricato una sola volta tramite Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'I messaggi vengono tradotti su questo computer e non lo lasciano mai. Serve il pacchetto lingua $language, circa $size, scaricato una sola volta tramite Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'I messaggi vengono tradotti su questo telefono e non lo lasciano mai. Serve il pacchetto lingua $language, circa $size, scaricato una sola volta dal nostro server.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'I messaggi vengono tradotti su questo computer e non lo lasciano mai. Serve il pacchetto lingua $language, circa $size, scaricato una sola volta dal nostro server.';
  }

  @override
  String get translatePackNoLib => 'La traduzione non funziona su questo telefono.';

  @override
  String get translatePackNoLibDesk => 'La traduzione non funziona su questo computer.';

  @override
  String translateDownload(Object size) {
    return 'Scarica · circa $size';
  }

  @override
  String get translateDownloadAnyway => 'Scarica comunque adesso';

  @override
  String get translateResume => 'Riprendi download';

  @override
  String translateProgress(Object done, Object total) {
    return '$done di $total';
  }

  @override
  String get translateFinishing => 'Controllo dei file…';

  @override
  String translateInstalled(Object size) {
    return 'Su questo telefono · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'Su questo computer · $size';
  }

  @override
  String get translateNeedsWifi => '«Solo Wi-Fi» è attivo e questo telefono non è connesso al Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => '«Solo Wi-Fi» è attivo e questo computer non è connesso al Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor non è ancora connesso. Riprova quando lo è.';

  @override
  String get translateFailNetwork => 'Il download si è interrotto. Riprova e ripartirà da dove si era fermato.';

  @override
  String get translateFailBadFile => 'Un file non corrispondeva a quanto Kryfo si aspetta ed è stato scartato. Riprova.';

  @override
  String get translateFailNoEngine => 'Su questo telefono non si possono scaricare pacchetti lingua.';

  @override
  String get translateFailNoEngineDesk => 'Su questo computer non si possono scaricare pacchetti lingua.';

  @override
  String translatePaused(Object size) {
    return 'In pausa · $size finora';
  }

  @override
  String get translateSettingsTitle => 'Traduzione';

  @override
  String get translateSettingsRow => 'Traduci i messaggi';

  @override
  String get translateSettingsHint => 'Su questo telefono, mai su un server';

  @override
  String get translateSettingsHintDesk => 'Su questo computer, mai su un server';

  @override
  String get translatePacksSection => 'Pacchetti lingua';

  @override
  String translateNotDownloaded(Object size) {
    return 'Non scaricato · circa $size';
  }

  @override
  String get translateDownloading => 'Download tramite Tor';

  @override
  String get translateDownloadingFast => 'Download in corso...';

  @override
  String get translateLanguagesSection => 'Lingue';

  @override
  String get translateMyLanguages => 'Lingue che leggo';

  @override
  String get translateMyLanguagesHint => 'I messaggi in queste lingue non vengono proposti per la traduzione.';

  @override
  String get translateInto => 'Traduci in';

  @override
  String get translateAppLanguage => 'La lingua dell\'app';

  @override
  String get translateBehaviourSection => 'Download e chat';

  @override
  String get translateAutoDefault => 'Traduci le chat automaticamente';

  @override
  String get translateAutoDefaultHint => 'Per le chat che non hai impostato tu. Ogni chat può attivarlo o disattivarlo.';

  @override
  String get translateWifiOnly => 'Scarica i pacchetti solo con Wi-Fi';

  @override
  String get translatePrivacyTitle => 'Cosa resta privato';

  @override
  String get translatePrivacyNote => 'La traduzione avviene su questo telefono. Nessun messaggio viene mandato da qualche parte per essere tradotto. Scaricare un pacchetto dice al server quale pacchetto è. Arriva tramite Tor, quindi il server non sa chi l\'ha chiesto.';

  @override
  String get translatePrivacyNoteDesk => 'La traduzione avviene su questo computer. Nessun messaggio viene mandato da qualche parte per essere tradotto. Scaricare un pacchetto dice al server quale pacchetto è. Arriva tramite Tor, quindi il server non sa chi l\'ha chiesto.';

  @override
  String get translatePrivacyNoteFast => 'La traduzione avviene su questo telefono. Nessun messaggio viene mandato da qualche parte per essere tradotto. Scaricare un pacchetto dice al server quale pacchetto è. Su Veloce, arriva direttamente dal nostro server. Vediamo quale pacchetto è, e non ne teniamo traccia.';

  @override
  String get translatePrivacyNoteFastDesk => 'La traduzione avviene su questo computer. Nessun messaggio viene mandato da qualche parte per essere tradotto. Scaricare un pacchetto dice al server quale pacchetto è. Su Veloce, arriva direttamente dal nostro server. Vediamo quale pacchetto è, e non ne teniamo traccia.';

  @override
  String get translateAutoInChat => 'Traduci automaticamente';

  @override
  String get translateAutoInChatHint => 'I messaggi in altre lingue appaiono tradotti. L\'originale è a un tocco.';

  @override
  String get translateAlwaysChat => 'Traduci sempre questa chat';

  @override
  String translateNeverDone(Object language) {
    return 'I messaggi restano come sono · $language';
  }

  @override
  String get translateUndo => 'Annulla';

  @override
  String get translateNeverSection => 'Mai proposte';

  @override
  String get translateOfferAllAgain => 'Proponi di nuovo tutte';

  @override
  String get translateOfferAgain => 'Proponi di nuovo';

  @override
  String get translateOnHint => 'Proposta sotto i messaggi in altre lingue';

  @override
  String get translatePrivacyKept => 'Le traduzioni restano cifrate con la loro chat su questo telefono e vengono eliminate con essa.';

  @override
  String get translatePrivacyKeptDesk => 'Le traduzioni restano cifrate con la loro chat su questo computer e vengono eliminate con essa.';

  @override
  String get translateOffDeletes => 'Se lo disattivi, le traduzioni salvate vengono eliminate.';

  @override
  String get bridgesNoneUntilOnion => 'Niente finché Onion non è attivo';

  @override
  String get bridgesRelayThisNetworkSees => 'Veloce passa dove Tor è bloccato, ma questa rete può vedere che ti connetti a Kryfo.';

  @override
  String get settingsLicences => 'Licenze';

  @override
  String get settingsLicencesValue => 'Di cosa è fatto Kryfo';

  @override
  String get licencesKryfoLine => 'Kryfo è software libero sotto la GNU General Public License, versione 3 o successiva. Chiunque può leggerne, modificarne e condividerne il codice.';

  @override
  String get licencesSourceCode => 'Codice sorgente';

  @override
  String get licencesSignalTitle => 'Protocollo Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo include libsignal $version, creato da Signal, sotto la GNU Affero General Public License, versione 3. Il suo codice sorgente è su github.com/signalapp/libsignal e accanto a ogni versione di Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, testo completo';

  @override
  String get licencesSignalSource => 'Codice sorgente di libsignal';

  @override
  String get licencesParts => 'Componenti open source';

  @override
  String get licencesInSignal => 'Nella libreria Signal';

  @override
  String get licencesInApp => 'Nell\'app';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString componenti',
      one: '$countString componente',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, testo completo';

  @override
  String get licencesInEngine => 'Nel motore di rete';

  @override
  String get licencesLoadFailed => 'Impossibile caricare';

  @override
  String get licencesInVoice => 'Nella trascrizione vocale';

  @override
  String get licencesInTranslation => 'Nella traduzione dei messaggi';

  @override
  String get settingsCopyLinkHint => 'Copia link';

  @override
  String get motionNoRelayYet => 'ANCORA NESSUN RELAY';

  @override
  String get motionTheRouteIsUp => 'Il percorso è aperto';

  @override
  String get motionMessagesGoOnceARelay => 'I messaggi partono appena un relay risponde lungo questo percorso.';

  @override
  String get motionOffline => 'OFFLINE';

  @override
  String get motionNoNetwork => 'Nessuna rete';

  @override
  String get motionTorPicksUpAgain => 'Senza rete non parte niente. Tor riprende appena torna la rete.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in attesa · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Icona e notifiche';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, notifiche neutre';
  }

  @override
  String get iconSectionTitle => 'Icona dell\'app';

  @override
  String get iconHint => 'La schermata Home e l\'elenco delle app mostrano questa icona e questo nome al posto di Kryfo.';

  @override
  String get iconHintKryfo => 'Scegli un\'icona e un nome comuni per la schermata Home e l\'elenco delle app.';

  @override
  String get iconWhatChanges => 'Cosa cambia';

  @override
  String iconConfirmTitle(String name) {
    return 'Cambiare l\'icona in $name?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo si chiude e si riapre. Se l\'icona sparisce dalla schermata Home, cerca $name tra le tue app e rimettila al suo posto.';
  }

  @override
  String get iconConfirmButton => 'Cambia icona';

  @override
  String get iconNoPinLine => 'Chi la tocca vede Kryfo. Con un PIN per l\'app, vede invece un tastierino del PIN.';

  @override
  String get iconSetPin => 'Imposta un PIN';

  @override
  String iconChanged(String name) {
    return 'Icona cambiata in $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'La schermata Home mostrerà $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, icona dell\'app';
  }

  @override
  String get notifShowAll => 'Nome e messaggio';

  @override
  String get notifShowNew => 'Solo «Nuovo messaggio»';

  @override
  String get notifShowPlain => 'Neutre';

  @override
  String get notifPlainHint => 'Nessun nome, nessun messaggio, nessun colore di Kryfo. Un\'icona neutra e una riga.';

  @override
  String get notifPlainLine => 'Qualcosa di nuovo';

  @override
  String get notifPlainChannel => 'Avvisi';

  @override
  String get notifHeaderLimit => 'In cima a ogni notifica resta scritto Kryfo. Android non permette a un\'app di cambiarlo.';

  @override
  String get gettingMessagesWhatShows => 'Cosa mostrano le notifiche';

  @override
  String get iconSheetChangesTitle => 'Che cosa cambia';

  @override
  String get iconSheetChanges => 'L\'icona e il nome nella schermata Home e nell\'elenco delle app, il menu di condivisione e la vista delle app aperte. Con Neutre, anche ciò che mostrano le notifiche.';

  @override
  String get iconSheetStaysTitle => 'Cosa resta Kryfo';

  @override
  String get iconSheetStays => 'La prima riga di ogni notifica, le pagine delle impostazioni e della batteria del telefono, lo store delle app e Kryfo stesso quando qualcuno lo apre.';

  @override
  String get iconSheetGlance => 'Regge a un\'occhiata alla schermata Home. Non nasconde Kryfo a chi guarda nelle impostazioni del telefono.';

  @override
  String get iconSheetPrivateSpace => 'Il tuo telefono potrebbe avere un suo modo di nascondere le app: lo spazio privato, nelle impostazioni.';

  @override
  String get iconSheetSecureFolder => 'Il tuo telefono potrebbe avere un suo modo di nascondere le app: la Cartella protetta, nelle impostazioni.';

  @override
  String get iconSheetXiaomi => 'Il tuo telefono potrebbe avere un suo modo di nascondere le app: le app nascoste, nelle impostazioni.';

  @override
  String get androidIconNotes => 'Note';

  @override
  String get androidIconWeather => 'Meteo';

  @override
  String get androidIconTasks => 'Attività';

  @override
  String get androidIconNews => 'Notizie';

  @override
  String get androidServiceTitlePlain => 'Attivo';

  @override
  String get lockStateUnlockPlain => 'Sblocca';

  @override
  String get iconSheetSaves => 'Finché è attiva un\'icona neutra, le nuove foto, i video e i file vengono salvati con nomi comuni nelle cartelle abituali del telefono. Ciò che è già salvato resta dov\'è.';

  @override
  String get deliveryModeGooglePush => 'Push di Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Come arrivano i nuovi messaggi su questo telefono, come suonano e cosa mostrano. Puoi cambiarlo quando vuoi.';

  @override
  String get notificationsLeadDesk => 'Come arrivano i nuovi messaggi su questo computer, come suonano e cosa mostrano. Puoi cambiarlo quando vuoi.';

  @override
  String get notificationsHowTheyReachYou => 'Come ti arrivano i messaggi';

  @override
  String get notificationsRecommended => 'Consigliato';

  @override
  String get notificationsGoogleBody => 'Google vede quando il tuo telefono si sveglia.\nMai chi ha scritto o cosa è stato detto.\nImmediato e leggero sulla batteria.';

  @override
  String get notificationsGoogleOnFast => 'Su Veloce, i nostri server vedono il tuo IP mentre svegliano il telefono, ma non lo conserviamo mai.';

  @override
  String get notificationsGoogleStarting => 'Attivazione…';

  @override
  String get notificationsGoogleNoStart => 'Il push di Google non è partito. Controlla la connessione e riprova.';

  @override
  String get notificationsGoogleNote => 'Vengono mescolati falsi risvegli, così per Google è più difficile capire quando arrivano i messaggi veri. Il nostro relay conserva solo indirizzi che non può collegare tra loro. Il servizio push gira sul nostro secondo server. I due server insieme potrebbero collegarli, e con l\'aiuto di Google al tuo account Google. Sequestrarne uno solo non basta, ma li gestiamo entrambi, quindi noi potremmo. Se per te conta, scegli un altro modo. Le chat nascoste, le stanze oltre le prime e, ogni tanto, un contatto normale, circa un mese su cinque, aspettano il controllo che Kryfo fa comunque ogni 15 minuti.';

  @override
  String get notificationsGoogleRefused => 'Il nostro relay al momento non accetta alcune registrazioni di questo telefono. Quelle chat arrivano con il controllo ogni 15 minuti, e Kryfo continua a provare.';

  @override
  String get notificationsSoundAndVibration => 'Suono e vibrazione';

  @override
  String get notificationsSoundHint => 'Nelle impostazioni di Android';

  @override
  String get notificationsEachShows => 'Ogni notifica mostra';

  @override
  String get notificationsBatteryTips => 'Consigli per la batteria';

  @override
  String get notificationsBatteryAllowed => 'Consentito';

  @override
  String get notificationsBatteryNotYet => 'Non consentito';

  @override
  String get notificationsMakerSwitch => 'L’interruttore del produttore';

  @override
  String get onboardingHowYourMessages => 'Come *viaggiano* i tuoi messaggi.';

  @override
  String get onboardingRouteLead => 'Puoi cambiarlo quando vuoi in Impostazioni.';

  @override
  String get onboardingRoutePrivateCost => 'Via Tor. Un messaggio impiega qualche secondo.';

  @override
  String get onboardingRoutePrivateGain => 'Nessuno scopre il tuo indirizzo IP, nemmeno i nostri server.';

  @override
  String get onboardingRouteFastCost => 'I nostri server vedono il tuo indirizzo IP mentre sei connesso.\nLa tua rete può vedere che usi Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Salta Tor: più veloce e consuma meno batteria.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo resta su Tor, tramite un bridge quando occorre.\nVeloce è in Impostazioni, se ti serve.';

  @override
  String get onboardingRouteBlockedGain => 'Trova da solo un modo per aggirare i blocchi.';

  @override
  String get onboardingDeliveryHeadline => 'Quando *arrivano* i messaggi.';

  @override
  String get onboardingDeliveryLead => 'Puoi cambiarlo quando vuoi in Notifiche.';

  @override
  String get homeGoogleTitle => 'È arrivato il push di Google';

  @override
  String get homeGoogleLine => 'Immediato e leggero sulla batteria. Google può vedere quando il tuo telefono viene svegliato, mai chi ha scritto o cosa è stato detto.';

  @override
  String get homeGoogleUse => 'Usalo';

  @override
  String get homeGoogleOn => 'Il push di Google è attivo';

  @override
  String get homeGoogleGoneTitle => 'Il push di Google non è disponibile';

  @override
  String get appNotificationsLink => 'Notifiche →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Push di Google $got · declassati $low';
  }

  @override
  String get passFieldLabel => 'Passphrase';

  @override
  String get padUseLetters => 'Usa le lettere';

  @override
  String get padUseDigits => 'Usa le cifre';

  @override
  String get passWeak => 'Debole';

  @override
  String get passFair => 'Discreta';

  @override
  String get passStrong => 'Forte';

  @override
  String passStrengthIs(Object level) {
    return 'Forza: $level';
  }

  @override
  String get lockKeyBusy => 'Il chip di sicurezza del telefono è occupato. Riprova tra un momento.';

  @override
  String get lockKeyLocked => 'Sblocca una volta il telefono con il suo PIN, poi riprova.';

  @override
  String get lockKeyWaiting => 'Il chip di sicurezza del telefono sta ancora controllando';

  @override
  String get lockKeyLost => 'Questo telefono ha perso la chiave che controlla i tuoi PIN, quindi alcuni PIN potrebbero non aprire. Puoi reimpostare Kryfo e ripristinare un backup.';

  @override
  String get lockKeyReset => 'Reimposta Kryfo';

  @override
  String get lockKeyResetTitle => 'Reimpostare Kryfo?';

  @override
  String get lockKeyResetLine => 'Tutto ciò che Kryfo ha su questo telefono viene eliminato e Kryfo si chiude. Poi puoi ripristinare un backup. Le chat nascoste tornano solo da un backup fatto mentre erano aperte.';

  @override
  String get lockKeyResetSureTitle => 'Non si può annullare';

  @override
  String get lockKeyResetSureLine => 'Tutte le chat, le chiavi e le impostazioni di Kryfo su questo telefono spariscono adesso.';

  @override
  String get lockKeyResetSure => 'Elimina tutto';

  @override
  String get flowVaultPassLine => 'Almeno 12 caratteri. La tastiera del telefono vede ciò che scrivi, quindi usane una che non impara e non sincronizza le parole.';

  @override
  String get flowVaultPassLineDesk => 'Almeno 12 caratteri. Usane una che non usi da nessun’altra parte.';

  @override
  String get flowVaultPassAgain => 'La stessa passphrase di nuovo';

  @override
  String get cardTitle => 'Completa l’aggiornamento di sicurezza';

  @override
  String get cardLine => 'Se usi altri PIN, scrivili qui una volta.';

  @override
  String get cardType => 'Scrivi un PIN';

  @override
  String get cardAnswer => 'Fatto. Scrivine un altro, o tocca Fatto quando hai finito.';

  @override
  String get keyLine => 'I tuoi PIN funzionano solo su questo telefono. Se il telefono perde la chiave che li controlla, dovrai reimpostare Kryfo e ripristinare un backup. Le chat nascoste tornano solo da un backup fatto mentre erano aperte.';

  @override
  String get keyLineUnlocked => 'I tuoi PIN funzionano solo su questo telefono, e solo mentre è sbloccato. Se il telefono perde la chiave che li controlla, dovrai reimpostare Kryfo e ripristinare un backup. Le chat nascoste tornano solo da un backup fatto mentre erano aperte.';

  @override
  String get keyLineScreenLock => 'Imposta un blocco schermo sul telefono, così questa protezione regge anche quando è bloccato.';

  @override
  String get fileServerTryLater => 'Il server dei file è pieno al momento. Riprova tra un po\'.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Questo file pesa $size. In questa chat i file possono arrivare a $max finché tutti non aggiornano Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'In questa chat i file possono arrivare a $max finché tutti non aggiornano Kryfo. Questo è più grande.';
  }

  @override
  String get fileDayLimit => 'Oggi hai già inviato molti file grandi. Riprova domani.';

  @override
  String get groupShotsBlocksAll => 'Blocca screenshot e registrazione dello schermo su ogni telefono di questo gruppo, e anche copiare, inoltrare o salvare i messaggi degli altri.';

  @override
  String get groupShotsBlocksAllDesk => 'Disattiva qui copiare, inoltrare e salvare i messaggi degli altri. Kryfo per Android blocca anche screenshot e registrazione dello schermo.';

  @override
  String get groupShotsStartsWhenAll => 'In attesa che tutti qui possano bloccare gli screenshot sul proprio dispositivo';

  @override
  String get groupShotsOnForAll => 'Attivo per tutti qui';

  @override
  String get groupShotsOnForAllDesk => 'Attivo in Kryfo per Android';

  @override
  String get groupShotsOffAdminOnly => 'Disattivato. Solo l\'admin può cambiarlo';

  @override
  String get groupShotsWaitAdminOnly => 'In attesa che tutti qui possano bloccare gli screenshot sul proprio dispositivo. Solo l\'admin può cambiarlo';

  @override
  String get groupShotsOnAdminOnly => 'Attivo per tutti qui. Solo l\'admin può cambiarlo';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Attivo in Kryfo per Android. Solo l\'admin può cambiarlo';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In attesa di $countString persone',
      one: 'In attesa di $countString persona',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Non ancora coperti';

  @override
  String get groupShotsWaitingHint => 'Il blocco degli screenshot copre tutti quando i dispositivi di queste persone potranno bloccare gli screenshot. Tocca qualcuno per toglierlo dal gruppo.';

  @override
  String get groupShotsNeedsUpdate => 'Non può ancora bloccare gli screenshot sul suo dispositivo, o non è più stato online da allora';

  @override
  String get groupShotsBlockedByYou => 'Bloccato da te';

  @override
  String get groupShotsYouTurnedOnWait => 'Hai attivato il blocco degli screenshot. Copre tutti quando tutti qui potranno bloccare gli screenshot sul proprio dispositivo.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name ha attivato il blocco degli screenshot. Copre tutti quando tutti qui potranno bloccare gli screenshot sul proprio dispositivo.';
  }

  @override
  String get groupShotsStarted => 'Il blocco degli screenshot è attivo per tutti qui. Anche copiare, inoltrare e salvare i messaggi degli altri è disattivato.';

  @override
  String get groupShotsStartedDesk => 'Il blocco degli screenshot è attivo in Kryfo per Android. Anche copiare, inoltrare e salvare i messaggi degli altri è disattivato.';

  @override
  String get groupShotsPaused => 'Qualcuno qui non può ancora bloccare gli screenshot sul suo dispositivo. Copre di nuovo tutti quando potrà farlo.';

  @override
  String get groupShotsCantYet => 'Non può ancora bloccare gli screenshot';

  @override
  String get groupShotsAddTitle => 'Aggiungere comunque?';

  @override
  String get groupShotsAddPauses => 'Il blocco degli screenshot non coprirà tutti qui finché non potranno bloccare gli screenshot sul proprio dispositivo.';

  @override
  String get groupShotsLeaveStays => 'Il blocco degli screenshot resta com\'è.';

  @override
  String get groupShotsBlockedHere => 'Kryfo blocca gli screenshot in questo gruppo';

  @override
  String get groupShotsBlockedHereDesk => 'Copiare, inoltrare e salvare è disattivato in questo gruppo';

  @override
  String get groupShotsMenuNote => 'Copiare, inoltrare e salvare i messaggi degli altri è disattivato in questo gruppo';

  @override
  String get groupShotsKeptOpen => 'Aprire i file degli altri in altre app è disattivato in questo gruppo';

  @override
  String get groupShotsOldNotice => 'Ho attivato il blocco degli screenshot in questo gruppo. Il tuo Kryfo non può ancora farlo, quindi aggiornalo, per favore.';

  @override
  String get captureShotTaken => 'Screenshot fatto. Nessun altro è stato avvisato.';

  @override
  String get captureRecording => 'Questo schermo è in registrazione. Nessun altro è stato avvisato.';

  @override
  String get settingsDevices => 'Dispositivi';

  @override
  String get devicesLinkedDevices => 'Dispositivi collegati';

  @override
  String get devicesThisPhoneOnly => 'Solo questo telefono';

  @override
  String get devicesThisPhoneOnlyDesk => 'Solo questo computer';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Questo telefono';

  @override
  String get devicesThisPhoneDesk => 'Questo computer';

  @override
  String get devicesOnlyThisPhone => 'Solo questo telefono può collegare o rimuovere dispositivi';

  @override
  String get devicesOnlyThisPhoneDesk => 'Solo questo computer può collegare o rimuovere dispositivi';

  @override
  String devicesLinkedOn(Object date) {
    return 'Collegato il $date';
  }

  @override
  String get devicesUsedToday => 'Usato oggi';

  @override
  String get devicesUsedThisWeek => 'Usato questa settimana';

  @override
  String get devicesUsedThisMonth => 'Usato questo mese';

  @override
  String get devicesNotUsedYet => 'Non ancora usato';

  @override
  String get devicesUnlinksToday => 'Si scollega oggi se non lo apri';

  @override
  String get devicesUnlinksTomorrow => 'Si scollega domani se non lo apri';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Si scollega tra $daysString giorni se non lo apri',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo sul tuo computer';

  @override
  String get devicesEmptyLine => 'Collega un computer per leggere e mandare lì i tuoi messaggi.';

  @override
  String get devicesContactsSeeNothing => 'Le app dei tuoi contatti non mostrano i tuoi dispositivi.';

  @override
  String get devicesUnusedRule => 'Un dispositivo che non apri per 30 giorni si scollega da solo e cancella le tue chat.';

  @override
  String get devicesFull => 'Tutti i posti per i tuoi dispositivi sono occupati. Rimuovine uno per collegarne un altro.';

  @override
  String get devicesLinkADevice => 'Collega un dispositivo';

  @override
  String get devicesRemoveAll => 'Rimuovi tutti gli altri dispositivi';

  @override
  String get devicesRemoveAllTitle => 'Rimuovere tutti gli altri dispositivi?';

  @override
  String get devicesRemoveAllLine => 'Quando le app dei tuoi contatti ricevono la modifica, smettono di ricevere nuovi messaggi e non possono inviare a nome tuo. Questo telefono tiene tutto.';

  @override
  String get devicesRemoveAllYes => 'Rimuovi tutti';

  @override
  String get devicesRemovedAll => 'Ora solo questo telefono';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Rimuovere $name?';
  }

  @override
  String get devicesRemoveLine => 'Quando le app dei tuoi contatti ricevono la modifica, smette di ricevere nuovi messaggi e non può inviare a nome tuo. Cancella le tue chat la prossima volta che è online.';

  @override
  String get devicesRemove => 'Rimuovi';

  @override
  String devicesRemoved(Object name) {
    return '$name rimosso';
  }

  @override
  String get devicesRename => 'Rinomina';

  @override
  String devicesRenameTitle(Object name) {
    return 'Rinomina $name';
  }

  @override
  String get devicesRenameLine => 'Solo tu vedi questo nome. I tuoi contatti mai.';

  @override
  String get devicesNameComputer => 'Computer';

  @override
  String get devicesDeviceCode => 'Codice del dispositivo';

  @override
  String get devicesDeviceCodeLine => 'Lo stesso codice compare sul dispositivo stesso, in Impostazioni.';

  @override
  String get devicesLinkStep1 => 'Apri Kryfo sul tuo computer. Mostra un codice.';

  @override
  String get devicesLinkStep2 => 'Scansiona il codice con questo telefono.';

  @override
  String get devicesLinkStep3 => 'Controlla che i due schermi mostrino gli stessi sei numeri.';

  @override
  String get devicesHistory => 'Cronologia';

  @override
  String get devicesHistoryCopy => 'Copia le mie chat';

  @override
  String get devicesHistoryCopyHint => 'I tuoi messaggi, con foto, video e messaggi vocali degli ultimi 30 giorni.';

  @override
  String get devicesHistoryNone => 'Solo contatti e gruppi';

  @override
  String get devicesHistoryNoneHint => 'Arrivano senza alcun messaggio.';

  @override
  String get devicesSkipMedia => 'Salta foto e video';

  @override
  String get devicesSkipMediaHint => 'Arriva solo il testo. Più veloce, e meno da tenere sul dispositivo.';

  @override
  String get devicesHiddenStay => 'Le chat nascoste e l’esca restano su questo telefono.';

  @override
  String get devicesHiddenStayDesk => 'Le chat nascoste e l’esca restano su questo computer.';

  @override
  String get devicesScanCode => 'Scansiona il codice';

  @override
  String get devicesLinkReaching => 'Ricerca del dispositivo';

  @override
  String get devicesLinkReachingLine => 'Tieni Kryfo aperto su entrambi. Con Tor può volerci un minuto.';

  @override
  String get devicesLinkCompare => 'I numeri coincidono?';

  @override
  String get devicesLinkCompareLine => 'Anche il nuovo dispositivo mostra sei numeri. Collegalo solo se sono uguali.';

  @override
  String get devicesLinkMatch => 'Coincidono';

  @override
  String get devicesLinkNoMatch => 'Non coincidono';

  @override
  String get devicesLinkLinking => 'Collegamento in corso';

  @override
  String get devicesLinkLinkingLine => 'Preparo il nuovo dispositivo. Tienili aperti entrambi.';

  @override
  String get devicesLinkDone => 'Dispositivo collegato';

  @override
  String get devicesLinkDoneLine => 'Lo trovi in Dispositivi collegati, dove puoi rinominarlo o rimuoverlo.';

  @override
  String get devicesLinkUnreached => 'Impossibile raggiungere il dispositivo';

  @override
  String get devicesLinkUnreachedLine => 'Controlla che Kryfo sia aperto sul nuovo dispositivo e mostri il suo codice, poi riprova.';

  @override
  String get devicesLinkStopped => 'Nessun collegamento';

  @override
  String get devicesLinkStoppedLine => 'I numeri devono coincidere. Ricomincia con un nuovo codice.';

  @override
  String get devicesLinkInterruptedLine => 'Qualcosa ha interrotto il collegamento. Ricomincia con un nuovo codice.';

  @override
  String get devicesLinkAlreadyLine => 'Questo computer è già collegato. Rimuovilo in Dispositivi collegati, poi collegalo di nuovo.';

  @override
  String get scanLinkTitle => 'Scansiona il codice del dispositivo';

  @override
  String get scanLinkPoint => 'Inquadra il codice sul nuovo dispositivo';

  @override
  String get scanLinkNotOne => 'Questo non è un codice di collegamento';

  @override
  String get onboardingLinkToMyPhone => 'Collega al mio telefono';

  @override
  String get joinTitle => 'Collega al tuo telefono';

  @override
  String get joinStep1 => 'Apri Kryfo sul tuo telefono.';

  @override
  String get joinStep2 => 'Vai su Impostazioni, poi Dispositivi collegati, poi Collega un dispositivo.';

  @override
  String get joinStep3 => 'Scansiona questo codice con il tuo telefono.';

  @override
  String get joinWaiting => 'In attesa del tuo telefono';

  @override
  String get joinPreparing => 'Preparo il tuo codice';

  @override
  String get joinPreparingLine => 'Kryfo si sta collegando. Il codice compare appena questo computer è online.';

  @override
  String get joinPreparingSlow => 'Il primo avvio può richiedere un paio di minuti, il tempo che Tor si colleghi.';

  @override
  String get homeLinkedChatsComing => 'Le tue chat stanno ancora arrivando dal telefono.';

  @override
  String get joinCodeLife => 'Il codice vale dieci minuti.';

  @override
  String get joinCompareLine => 'Anche il tuo telefono mostra sei numeri. Vai avanti solo se sono uguali.';

  @override
  String get joinLinking => 'Collegamento al tuo telefono';

  @override
  String get joinLinkingLine => 'Tieni Kryfo aperto sul telefono finché non ha finito.';

  @override
  String get joinDone => 'Collegato al tuo telefono';

  @override
  String get joinDoneLine => 'I nuovi messaggi arrivano anche su questo dispositivo. Il numero della chiave del tuo account:';

  @override
  String get joinOpen => 'Apri Kryfo';

  @override
  String get joinUnreached => 'Impossibile raggiungere il tuo telefono';

  @override
  String get joinUnreachedLine => 'Controlla che il telefono sia online con Kryfo aperto, poi prova con un nuovo codice.';

  @override
  String get devicesNewNotice => 'Nuovo dispositivo collegato';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name è stato collegato al tuo account il $date. Apri Dispositivi collegati per vederlo.';
  }

  @override
  String get devicesNewNoticeMany => 'Nuovi dispositivi collegati';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names sono stati collegati al tuo account. Apri Dispositivi collegati per vederli.';
  }

  @override
  String get devicesNewNoticeOpen => 'Apri';

  @override
  String get settingsLinkedToLine => 'Collegato al tuo telefono. Backup e inviti restano sul telefono.';

  @override
  String get devicesYourPhone => 'Il tuo telefono';

  @override
  String get desktopLockTitle => 'Kryfo è bloccato';

  @override
  String get desktopLockBody => 'Scrivi la passphrase di questo computer.';

  @override
  String get desktopLockNewTitle => 'Blocca Kryfo su questo computer';

  @override
  String get desktopLockNewBody => 'Kryfo ti chiederà questa passphrase a ogni avvio. Blocca i tuoi messaggi, foto, messaggi vocali, file, contatti e chiavi su questo computer.';

  @override
  String get desktopLockHonest => 'Chi copia la cartella di Kryfo può provare passphrase sul proprio computer, alla velocità che questo consente. Quattro o più parole casuali reggono. Una passphrase corta no.';

  @override
  String get desktopLockForgot => 'Senza la passphrase nessuno dei tuoi messaggi, file o chiavi qui si può aprire, nemmeno per noi.';

  @override
  String get desktopLockField => 'Passphrase';

  @override
  String get desktopLockRepeat => 'La stessa passphrase di nuovo';

  @override
  String get desktopLockSet => 'Blocca con questa passphrase';

  @override
  String get desktopLockOpen => 'Apri Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Almeno $countString caratteri';
  }

  @override
  String get desktopLockMismatch => 'Le due passphrase non coincidono';

  @override
  String get desktopLockWrong => 'Non è la passphrase giusta';

  @override
  String get desktopLockFailed => 'Kryfo non è riuscito ad aprire il suo blocco qui. Prova ad avviarlo di nuovo.';

  @override
  String get desktopTrayQuit => 'Esci da Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo è attivo e riceve messaggi';

  @override
  String get desktopTrayLockedTip => 'Apri Kryfo per iniziare a ricevere messaggi';

  @override
  String get desktopTrayStillRunning => 'Kryfo resta attivo nell\'area di notifica. Per uscire, usa la sua icona nell\'area di notifica.';

  @override
  String get desktopRunSection => 'Su questo computer';

  @override
  String get desktopTrayHint => 'I messaggi continuano ad arrivare a finestra chiusa.';

  @override
  String get desktopTrayOffLine => 'Chiudendo la finestra Kryfo si chiude.\nI messaggi arrivano quando lo riapri.';

  @override
  String get desktopTrayNoneLine => 'Questo desktop non ha un\'icona nell\'area di notifica.\nChiudendo la finestra Kryfo si chiude.';

  @override
  String get desktopStartRow => 'Avvia insieme al computer';

  @override
  String get desktopStartHint => 'Kryfo si avvia nell\'area di notifica quando accedi a questo computer.';

  @override
  String get desktopStartRefused => 'Questo computer non ha permesso a Kryfo di avviarsi con lui.\nKryfo si apre quando lo avvii tu.';

  @override
  String get desktopStartHeldOff => 'Windows ha disattivato Kryfo nelle app di avvio.\nAttivalo in Impostazioni di Windows, App, Avvio.';

  @override
  String get desktopMicBlocked => 'Kryfo può registrare quando Windows consente alle app desktop di usare il microfono, in Impostazioni, Privacy e sicurezza, Microfono.';

  @override
  String get desktopMicNone => 'Collega un microfono per registrare una nota vocale.';

  @override
  String get desktopNoCamera => 'Kryfo non può ancora usare una fotocamera su questo computer. Usa il link o il codice.';

  @override
  String get desktopAlreadyOpen => 'Kryfo è già aperto su questo computer.';

  @override
  String get desktopFolderNotYours => 'La cartella di Kryfo appartiene a un altro account di questo computer, quindi Kryfo non la apre.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo non è riuscito a rendere la sua cartella privata per te, quindi non si apre.';

  @override
  String get desktopLockOtherVersion => 'Questo blocco è stato creato da un\'altra versione di Kryfo, che questa non sa leggere.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo ha bisogno di una cartella privata in memoria mentre è in uso, e questo computer non ne offre, quindi non si apre.';

  @override
  String get inviteNotYet => 'Questo invito non è ancora valido. Controlla l\'ora del telefono.';

  @override
  String get inviteNotYetDesk => 'Questo invito non è ancora valido. Controlla l\'ora del computer.';

  @override
  String get inviteExpired => 'Questo invito è scaduto. Chiedine uno nuovo.';

  @override
  String get inviteDamaged => 'Questo invito è danneggiato. Chiedine uno nuovo.';

  @override
  String get helloSent => 'Richiesta inviata. La vedrà quando sarà online.';

  @override
  String get inviteNeeds06 => 'Richiede Kryfo 0.6 o successivo.';

  @override
  String get helloSentOld => 'Richiesta inviata. Se usa una versione precedente di Kryfo, dovrà prima aggiornarla.';

  @override
  String get modesPickHow => 'Scegli come viaggiano i tuoi messaggi. Puoi cambiarlo quando vuoi.';

  @override
  String get modesPrivate => 'Privato';

  @override
  String get modesPrivateTag => 'Tor · bridge se servono';

  @override
  String get modesPrivateLine => 'Nessuno scopre il tuo indirizzo IP o chi sei, nemmeno i nostri server. Trova da solo un modo per aggirare i blocchi.';

  @override
  String get modesDefault => 'Predefinito';

  @override
  String get modesFastTag => 'Dritto ai nostri server';

  @override
  String get modesFastLine => 'Salta Tor, così i messaggi arrivano prima e consumano meno batteria. I nostri server vedono il tuo indirizzo IP solo mentre sei connesso, e non lo registrano né lo conservano mai. I tuoi contatti non lo vedono mai. La tua rete può vedere che ti connetti a Kryfo.';

  @override
  String get modesFastConnected => 'Veloce · connesso';

  @override
  String get modesFastConnecting => 'Veloce · connessione';

  @override
  String get modesFastDown => 'Veloce · i nostri server non rispondono';

  @override
  String get modesBackupReady => 'Una riserva è sempre pronta, così resti connesso anche se uno si ferma.';

  @override
  String get modesDetails => 'Dettagli';

  @override
  String get modesBothLine => 'Entrambi cifrano ogni messaggio end-to-end. Cambia solo chi può vedere il tuo indirizzo IP.';

  @override
  String get modesConnectionBridges => 'Connessione e bridge';

  @override
  String get modesWhatServersSee => 'Cosa possono vedere i nostri server';

  @override
  String get serversTitle => 'Server di Veloce';

  @override
  String get serversLine => 'Ogni messaggio va a entrambi i server insieme. Lo porta quello che risponde per primo, e l\'altro subentra se uno si ferma.';

  @override
  String get serversOne => 'Server 1';

  @override
  String get serversTwo => 'Server 2 · secondo fornitore';

  @override
  String get serversConnected => 'Connesso';

  @override
  String get serversConnecting => 'Connessione';

  @override
  String get serversNotAnswering => 'Non risponde';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Più veloce';

  @override
  String get serversBackups => 'Relay pubblici';

  @override
  String get serversBackupsLine => 'Usati mentre il Server 1 è fermo, e solo tramite Tor, così non vedono mai il tuo indirizzo IP.';

  @override
  String get serversStandingBy => 'In attesa';

  @override
  String get serversInUse => 'In uso';

  @override
  String get homeMergedTitle => 'Relay e Veloce ora sono uno';

  @override
  String get homeMergedLine => 'Sei su Veloce. Un server di riserva è sempre pronto, così resti connesso anche se uno si ferma. I nostri server vedono il tuo indirizzo IP, mai quello che dici.';

  @override
  String get homeMergedGotIt => 'Ho capito';

  @override
  String get homeMergedUsePrivate => 'Usa Privato invece';

  @override
  String get homeOursDownTitle => 'I nostri server non rispondono';

  @override
  String get homeOursDownLine => 'Dopo qualche minuto, quando Tor passa, i messaggi passano anche da relay pubblici, e tornano ai nostri server appena uno risponde.';

  @override
  String get homeUsePrivate => 'Usa Privato';

  @override
  String get homeSwitchedToPrivate => 'Passato a Privato';

  @override
  String get homeUseFast => 'Usa Veloce';

  @override
  String get homeSwitchedToFastRoute => 'Passato a Veloce';

  @override
  String get bridgesBridgeFirstFastSeen => 'Lascia che Kryfo trovi un bridge che passa. Veloce funziona anche, ma questa rete può vedere che ti connetti a Kryfo.';

  @override
  String get appServersNotAnswering => 'Server non rispondono';

  @override
  String get settingsPrivateTor => 'Privato · Tor';

  @override
  String get seenOurServers => 'I nostri server';

  @override
  String get seenOurServersCould => 'I nostri server potrebbero';

  @override
  String get seenIpWhy => 'Su Privato tutto esce tramite Tor e i nostri server vedono un nodo di uscita, mai te. Su Veloce la connessione va dritta ai nostri due server: vedono il tuo indirizzo IP mentre sei connesso e non ne tengono traccia. Mentre il primo è fermo, Veloce usa anche relay pubblici, solo tramite Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Viene eliminato per tutti.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Viene eliminato per tutti.';

  @override
  String get homeInviteSomeone => 'Invita un amico su Kryfo';

  @override
  String get onboardingInviteHeadline => 'Ora *invita qualcuno*.';

  @override
  String get onboardingInviteLead => 'Manda un link in qualsiasi app di messaggi.\nApre Kryfo, o mostra dove scaricarlo.';

  @override
  String get onboardingInviteSomeone => 'Invita qualcuno →';

  @override
  String get onboardingInviteGettingReady => 'Preparo il tuo link…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Aggiungimi su Kryfo. Lì mi chiamo $myId\n\nTocca per aggiungermi:\n$link\n\nNon hai ancora Kryfo? Scaricalo qui:\n$download\n\nKryfo è un messenger privato. Niente numero di telefono, niente email.';
  }

  @override
  String get inviteNotReady => 'Il tuo link è quasi pronto. Riprova tra un momento.';

  @override
  String get photoCropTitle => 'Sposta e ridimensiona';

  @override
  String get photoCropUse => 'Usa la foto';

  @override
  String get photoCropLabel => 'La tua foto nel cerchio. Pizzica per ingrandire, trascina per spostare';

  @override
  String get photoCouldNotUse => 'Prova un\'altra foto. Questa non si è potuta leggere.';

  @override
  String get photoTake => 'Scatta una foto';

  @override
  String get photoChoose => 'Scegli dalla galleria';

  @override
  String get photoPickFace => 'Scegli un volto';

  @override
  String get photoView => 'Vedi la foto';

  @override
  String get photoRemove => 'Rimuovi la foto';

  @override
  String get photoYourPhoto => 'La tua foto';

  @override
  String get photoYourPhotoLine => 'La vedono solo i tuoi contatti, cifrata end-to-end.';

  @override
  String get photoSetTheirs => 'Imposta una foto';

  @override
  String get photoChangeTheirs => 'Cambia la foto';

  @override
  String get photoOnlyHere => 'Solo su questo telefono';

  @override
  String get photoOnlyHereDesk => 'Solo su questo computer';

  @override
  String photoForThem(Object name) {
    return 'Una foto per $name';
  }

  @override
  String get photoOnlyHereLine => 'La vedi solo tu. Resta su questo telefono.';

  @override
  String get photoOnlyHereLineDesk => 'La vedi solo tu. Resta su questo computer.';

  @override
  String photoOf(Object name) {
    return 'Foto di $name';
  }

  @override
  String get groupPhotoTitle => 'Foto del gruppo';

  @override
  String get groupPhotoLine => 'La vedono tutti nel gruppo, cifrata end-to-end.';

  @override
  String get historyChatStaysShots => 'Questa chat resta sul tuo telefono perché qui gli screenshot sono bloccati.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name usa una versione precedente di Kryfo. Rispondi dal tuo telefono finché non aggiorna.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name non può ancora ricevere messaggi da questo computer. Rispondi dal tuo telefono.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'In attesa che l\'app di $name veda questo computer. Per ora rispondi dal tuo telefono.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name non scrive da un po\'. Per ora rispondi dal tuo telefono.';
  }

  @override
  String get linkedClearHereOnly => 'Ogni messaggio qui viene cancellato solo da questo computer. Il tuo telefono li conserva.';

  @override
  String get linkedDeleteHereOnly => 'Tutti i messaggi e il contatto vanno via solo da questo computer. Il tuo telefono conserva la chat.';

  @override
  String get linkedBlockHereOnly => 'I suoi messaggi non arrivano più su questo computer. Non riceve nessun avviso. Bloccalo sul telefono perché smettano di arrivare anche lì.';

  @override
  String get historyCopyTitle => 'Cronologia chat';

  @override
  String get historyCopyMaking => 'Preparazione delle tue chat';

  @override
  String get historyCopyMakingLine => 'Il telefono raccoglie cosa copiare. Si parte tra un attimo.';

  @override
  String get historyCopyGoing => 'Copia delle tue chat';

  @override
  String get historyCopyGoingLine => 'Tieni online entrambi i dispositivi finché non è finita.';

  @override
  String historyCopySize(Object size) {
    return '$size in tutto';
  }

  @override
  String get historyCopyWaiting => 'In attesa dell’altro dispositivo';

  @override
  String get historyCopyWaitingLine => 'La copia riprende da sola quando entrambi i dispositivi sono online.';

  @override
  String get historyCopyPaused => 'La copia fa una breve pausa';

  @override
  String get historyCopyPausedLine => 'Riprende tra un minuto.';

  @override
  String get historyCopyWhole => 'Sono arrivati tutti i messaggi e i file';

  @override
  String get historyCopyWholeLine => 'Non manca nulla.';

  @override
  String get historyCopyRows => 'Sono arrivati i tuoi contatti e gruppi';

  @override
  String get historyCopyRowsLine => 'Sono arrivati senza alcun messaggio. I nuovi messaggi si vedono sul dispositivo da ora in poi.';

  @override
  String get historyCopyGaps => 'Sono arrivate quasi tutte le tue chat';

  @override
  String get historyCopyGapsLine => 'Queste chat hanno meno sul nuovo dispositivo che sul tuo telefono.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Messaggi: $got di $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'File: $got di $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi sono rimasti sul tuo telefono',
      one: '1 elemento è rimasto sul tuo telefono',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Troppo grandi o illeggibili da copiare.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chat sono rimaste sul tuo telefono',
      one: '1 chat è rimasta sul tuo telefono',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'La copia si è fermata';

  @override
  String get historyCopyEndedLine => 'Non arriva altro. Collega di nuovo il dispositivo per una nuova copia.';

  @override
  String get historyCopyFailed => 'La copia non è riuscita a finire';

  @override
  String get historyCopyFailedLine => 'Collega di nuovo il dispositivo per una nuova copia.';

  @override
  String get historyCopyStays => 'Rimasto sul tuo telefono';

  @override
  String get historyCopySee => 'Vedi la copia';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cifre',
      one: '1 cifra',
      zero: 'Nessuna cifra',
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
      other: '$countString caratteri',
      one: '1 carattere',
      zero: 'Nessun carattere',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Avanzamento del backup';

  @override
  String get a11yRestoreProgress => 'Avanzamento del ripristino';

  @override
  String get a11yExportProgress => 'Avanzamento dell’esportazione';

  @override
  String get a11yLockFileProgress => 'Avanzamento della protezione';

  @override
  String get a11yCleanProgress => 'Avanzamento della pulizia';

  @override
  String get a11yMessageActions => 'Azioni sul messaggio';

  @override
  String get a11yRecordVoiceNote => 'Registra un messaggio vocale';

  @override
  String get a11yRecording => 'Registrazione in corso';

  @override
  String a11yPhotoOn(String date) {
    return 'Foto, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Foto da $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Video da $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi',
      one: 'Nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Scegli una chat';

  @override
  String get wideSelectChatLine => 'Scegli una chat dall\'elenco per iniziare a scrivere.';

  @override
  String get wideListWidth => 'Larghezza dell\'elenco chat';

  @override
  String transferDoneOf(String done, String total) {
    return '$done di $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'manca meno di un minuto';

  @override
  String transferLeftMinutes(String n) {
    return 'mancano circa $n min';
  }

  @override
  String transferLeftHours(String n) {
    return 'mancano circa $n h';
  }

  @override
  String transferSending(String detail) {
    return 'Invio · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Ricezione · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Invio e ricezione · $detail';
  }

  @override
  String get transferPause => 'Pausa';

  @override
  String get transferPauseDownload => 'Metti in pausa il download';

  @override
  String get transferDownload => 'Scarica';

  @override
  String get transferResume => 'Riprendi';

  @override
  String get transferOnWifi => 'Si scarica con Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'In pausa · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'In attesa del Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Tocca per riceverlo';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Trasferimento file';

  @override
  String get transferChannel => 'Trasferimenti di file';

  @override
  String get transferChannelLine => 'Appare mentre i file si inviano o si scaricano. Non nomina mai una chat o un file.';

  @override
  String get autoGetTitle => 'Download automatico';

  @override
  String get autoGetLine => 'I file arrivano senza toccare, come scegli qui. Uno in attesa resta per te sul server dei file, al massimo una settimana.';

  @override
  String get autoGetPhotos => 'Foto';

  @override
  String get autoGetVideos => 'Video';

  @override
  String get autoGetFiles => 'File';

  @override
  String get autoGetAlways => 'Con Wi-Fi e dati mobili';

  @override
  String get autoGetWifi => 'Solo con Wi-Fi';

  @override
  String get autoGetNever => 'Mai, tocco per scaricare';

  @override
  String get autoGetVoice => 'I messaggi vocali si scaricano sempre.';

  @override
  String get settingsFiles => 'File';

  @override
  String get desktopLockAccountBody => 'Tutto ciò che Kryfo conserva su questo computer è cifrato. Si apre con il tuo account utente.';

  @override
  String get desktopLockAddPassphrase => 'Aggiungi una passphrase';

  @override
  String get desktopLockWithoutPassphrase => 'Senza di essa, chiunque usi il tuo account utente può aprire Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo non è riuscito a conservare la sua chiave nel portachiavi di questo computer. Aggiungi invece una passphrase.';

  @override
  String get desktopKeyMissing => 'Questo account utente non ha la chiave dei dati di Kryfo. Un backup di Kryfo riporta tutto. Se hai spostato la cartella di Kryfo, aggiungi una passphrase nell’account utente da cui proviene, poi copiala di nuovo.';

  @override
  String get desktopKeyUnreachable => 'Kryfo al momento non riesce a raggiungere la sua chiave su questo computer. Sblocca il portachiavi se il computer lo chiede, poi riprova.';

  @override
  String get desktopPassRow => 'Passphrase su questo computer';

  @override
  String get desktopPassWindowsAccount => 'Bloccato con il tuo account Windows';

  @override
  String get desktopPassKeyring => 'Bloccato con il tuo portachiavi';

  @override
  String get desktopPassOffBody => 'Kryfo si apre con il tuo account utente.';

  @override
  String get desktopPassOnBody => 'Kryfo chiede questa passphrase a ogni avvio.';

  @override
  String get desktopPassChange => 'Cambia la passphrase';

  @override
  String get desktopPassRemove => 'Rimuovi la passphrase';

  @override
  String get desktopPassCurrent => 'Passphrase attuale';

  @override
  String get desktopPassNew => 'Nuova passphrase';

  @override
  String get desktopPassStays => 'Questo computer non ha un portachiavi che Kryfo possa usare, quindi la passphrase resta.';

  @override
  String get desktopPassAdded => 'Passphrase aggiunta';

  @override
  String get desktopPassRemoved => 'Passphrase rimossa';

  @override
  String get desktopPassChanged => 'Passphrase cambiata';

  @override
  String get desktopPassRemoveBody => 'Scrivi la tua passphrase per rimuoverla. Poi Kryfo si aprirà con il tuo account utente.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo al momento non riesce a raggiungere la sua chiave nel chip di sicurezza di questo computer. Riprova tra un momento.';

  @override
  String get desktopLockAccountRefused => 'Kryfo non è riuscito a conservare la sua chiave con il tuo account Windows. Aggiungi invece una passphrase.';

  @override
  String get desktopPassStaysWindows => 'Kryfo non è riuscito a conservare la sua chiave con il tuo account Windows, quindi la passphrase resta.';

  @override
  String get desktopBackupCardTitle => 'Un backup ogni tanto';

  @override
  String get desktopBackupCardLine => 'Se succede qualcosa, un backup riporta tutto.';

  @override
  String get desktopBackupHint => 'Riporta tutto se questo computer viene ripristinato.';

  @override
  String chatHealRestored(Object name) {
    return '$name ha configurato di nuovo Kryfo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'Il dispositivo di $name ha avviato una nuova sessione sicura';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Avevi già verificato $name. Non parte niente finché non controlli il numero o continui a chattare. I suoi messaggi continuano ad arrivare.';
  }

  @override
  String get chatKeepChatting => 'Continua a chattare';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name deve aggiornare Kryfo per continuare a chattare';
  }

  @override
  String get restoreOlderTitle => 'Alcune chat andranno in pausa';

  @override
  String restoreOlderOne(Object name) {
    return '$name usa una versione precedente di Kryfo. La vostra chat resterà in pausa finché non aggiorna.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first e $second usano una versione precedente di Kryfo. Le chat con loro resteranno in pausa finché non aggiornano.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altre $count persone',
      one: '1 altra persona',
    );
    return '$first, $second e $_temp0 usano una versione precedente di Kryfo. Le chat con loro resteranno in pausa finché non aggiornano.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alpha';
  }

  @override
  String get settingsDeskInTray => 'Attivo nell\'area di notifica';

  @override
  String get settingsDeskWhileOpen => 'Finché Kryfo è aperto';

  @override
  String get onboardingDeskRunTitle => 'Kryfo resta *attivo*.';

  @override
  String get onboardingDeskRunLead => 'Chiudi la finestra e Kryfo aspetta nell\'area di notifica.\nI messaggi continuano ad arrivare.\nPuoi cambiare entrambe le cose in Impostazioni, Notifiche.';

  @override
  String get savedLongPressAnyMessageDesk => 'Fai clic destro su un messaggio e scegli salva per tenerlo qui.';

  @override
  String get chatFailedTapToRetryDesk => 'Non inviato · fai clic per riprovare';

  @override
  String get groupChatTapToRetryDesk => '! Fai clic per riprovare';

  @override
  String get chatDropHereToSend => 'Rilascia qui per inviare';

  @override
  String get chatDropHereToAdd => 'Rilascia qui per aggiungere';

  @override
  String trayRemove(String name) {
    return 'Rimuovi $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Pronti da inviare: $count';
  }

  @override
  String get trayPastedPicture => 'Immagine incollata';

  @override
  String get voiceSeeTranscription => 'Vedi trascrizione';

  @override
  String get voiceTranscribing => 'Trascrizione in corso…';

  @override
  String get voiceHideTranscription => 'Nascondi';

  @override
  String get voiceShowOriginalOnly => 'Mostra solo l’originale';

  @override
  String get voiceCouldNotTranscribe => 'Parole non riconoscibili';

  @override
  String get voiceNoSpeech => 'Nessuno parla in questo messaggio';

  @override
  String get voiceTxNoMemory => 'Al momento non c\'è abbastanza memoria libera';

  @override
  String get voiceTranscriptLabel => 'Trascrizione';

  @override
  String get voiceSettingsTitle => 'Trascrizione vocale';

  @override
  String get voiceOnRow => 'Trascrivi i messaggi vocali';

  @override
  String get voiceOnHint => 'Proposta sotto ogni messaggio vocale';

  @override
  String get voiceOffDeletes => 'Se lo disattivi, le trascrizioni salvate vengono eliminate.';

  @override
  String get voiceModelTitle => 'Modello vocale';

  @override
  String voiceModelLine(Object size) {
    return 'Un solo download di circa $size, per tutte le lingue.';
  }

  @override
  String get voiceModelPrivacy => 'Scaricato tramite Tor e tenuto su questo telefono. I tuoi messaggi vocali non lo lasciano mai.';

  @override
  String get voiceModelPrivacyDesk => 'Scaricato tramite Tor e tenuto su questo computer. I tuoi messaggi vocali non lo lasciano mai.';

  @override
  String get voiceModelFailNoTor => 'Tor non è ancora connesso. Il modello si scarica solo tramite Tor, quindi riprova quando lo è.';

  @override
  String get voiceModelRemoveTitle => 'Rimuovere il modello vocale?';

  @override
  String get voiceModelRemoveLine => 'Le trascrizioni già fatte restano. Per le nuove serve di nuovo il modello.';

  @override
  String get voiceKeptNote => 'Le trascrizioni restano cifrate con la loro chat su questo telefono e vengono eliminate con essa.';

  @override
  String get voiceKeptNoteDesk => 'Le trascrizioni restano cifrate con la loro chat su questo computer e vengono eliminate con essa.';

  @override
  String get voiceNotNow => 'Non ora';

  @override
  String get linkCheckWaitLine => 'L’invio attende la conferma che questo computer è collegato.';

  @override
  String get unlinkedTitle => 'Questo dispositivo è scollegato';

  @override
  String get unlinkedRemovedLine => 'Il tuo telefono l’ha rimosso dal tuo account, quindi Kryfo ha cancellato tutto ciò che teneva qui.';

  @override
  String get unlinkedUnusedLine => 'Non è stato aperto per 30 giorni, quindi Kryfo ha cancellato tutto ciò che teneva qui.';

  @override
  String get unlinkedSilentLine => 'Non ha ricevuto nulla dal tuo telefono per 30 giorni, quindi Kryfo ha cancellato tutto ciò che teneva qui.';

  @override
  String get unlinkedClockLine => 'Il suo orologio è stato spostato indietro, quindi Kryfo ha cancellato tutto ciò che teneva qui per proteggere le tue chat.';

  @override
  String get unlinkedBrokenLine => 'Kryfo non è riuscito a capire quando è stato aperto l’ultima volta, quindi ha cancellato tutto ciò che teneva qui per proteggere le tue chat.';

  @override
  String get unlinkedSelfLine => 'L’hai scollegato, quindi Kryfo ha cancellato tutto ciò che teneva qui.';

  @override
  String get unlinkedAgainLine => 'Il tuo telefono conserva le tue chat. Per usare di nuovo Kryfo qui, collega questo dispositivo al tuo telefono.';

  @override
  String get unlinkedClose => 'Chiudi Kryfo';

  @override
  String get devicesLeave => 'Scollega questo dispositivo';

  @override
  String get devicesLeaveTitle => 'Scollegare questo dispositivo?';

  @override
  String get devicesLeaveLine => 'Kryfo lo dice al tuo telefono e cancella tutto ciò che tiene qui. Il tuo telefono conserva le tue chat.';

  @override
  String get devicesLeaveYes => 'Scollega e cancella';

  @override
  String get devicesGoneNotice => 'Dispositivo rimosso';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name è stato rimosso dal tuo account il $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name non è stato usato per 30 giorni, quindi è stato rimosso dal tuo account il $date.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name si è scollegato da solo il $date e ha cancellato ciò che teneva.';
  }

  @override
  String get devicesChangedNotice => 'I tuoi dispositivi sono cambiati';

  @override
  String get devicesChangedLine => 'Apri Dispositivi collegati per vedere cosa è cambiato.';

  @override
  String get devicesUnknownNotice => 'Dispositivo collegato altrove';

  @override
  String get devicesUnknownLine => 'Un’altra copia di Kryfo ha collegato un dispositivo al tuo account. Questo telefono l’ha tolto dalla tua lista.';

  @override
  String get albumPrevious => 'Precedente';

  @override
  String get albumNext => 'Successivo';

  @override
  String get notesHoldHintDesk => 'Fai clic destro su una nota per copiarla o eliminarla.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Ancora niente di fissato qui. Fai clic destro su un messaggio e scegli Fissa: resterà qui per tutti nella chat.';

  @override
  String get chatGalleryDesk => 'Immagini';

  @override
  String get groupChatGalleryDesk => 'Immagini';

  @override
  String get photoChooseDesk => 'Scegli un file immagine';

  @override
  String get wallpaperFromYourPhotosDesk => 'Da un file immagine';

  @override
  String get notificationsSoundAndVibrationDesk => 'Suono';

  @override
  String get notificationsDeskSound => 'Suono delle notifiche';

  @override
  String get notificationsDeskSoundKryfo => 'Suoni di Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Suono di sistema';

  @override
  String get notificationsPlaySoundHint => 'A ogni notifica su questo computer';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Condividi bridge $n';
  }

  @override
  String get bridgesShareThisBridge => 'Condividi questo bridge';

  @override
  String get bridgesShareItPrivately => 'Condividilo in privato, con persone di cui ti fidi. Un bridge che resta fuori dalle pagine pubbliche funziona più a lungo.';

  @override
  String get bridgesCopyBridge => 'Copia bridge';

  @override
  String get bridgesBridgeCopied => 'Bridge copiato';

  @override
  String get bridgesSendBridgeTo => 'Invia il bridge a';

  @override
  String get linkedAddOnPhone => 'Aggiungi persone dal tuo telefono. Compaiono anche qui.';

  @override
  String get linkedGroupOnPhone => 'Crea i gruppi dal tuo telefono. Compaiono anche qui.';

  @override
  String get linkedLinkOnPhone => 'Apri questo link sul tuo telefono.';

  @override
  String get linkedDoOnPhone => 'Fallo dal tuo telefono.';

  @override
  String get linkedAskSent => 'Inviato al tuo telefono. Compare qui appena il telefono lo aggiunge.';

  @override
  String linkedAskAdded(String name) {
    return '$name è ora nei tuoi contatti.';
  }

  @override
  String get linkedGroupAskSent => 'Inviato al tuo telefono. Il gruppo compare qui appena il telefono lo crea.';

  @override
  String get linkedChangeAskSent => 'Inviato al tuo telefono. La modifica compare qui appena il telefono la fa.';

  @override
  String linkedGroupMade(String name) {
    return '$name ora è tra i tuoi gruppi.';
  }

  @override
  String get linkedRemoveOnPhone => 'Rimuovi le persone dal tuo telefono.';

  @override
  String get groupMadeFromComputer => 'Creato dal tuo computer.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Creato da $name.';
  }

  @override
  String get tipsTitle => 'Sostieni Kryfo';

  @override
  String get tipsHeadline => 'Mantieni Kryfo *gratis per tutti*';

  @override
  String get tipsLine => 'Niente pubblicità, niente investitori, niente account. Una mancia aiuta a pagare i server e il lavoro su Kryfo.';

  @override
  String get tipsLeave => 'Lascia una mancia';

  @override
  String get tipsYours => 'Tuo';

  @override
  String get tipsAsking => 'Chiedo i prezzi a Google Play';

  @override
  String get tipsBadgeOnly => 'Una mancia ti dà un badge sostenitore e nient’altro. Tutto in Kryfo resta gratis per tutti, con o senza.';

  @override
  String get tipsThroughPlay => 'Il pagamento passa da Google Play. Non vediamo mai i dati della tua carta né il tuo nome.';

  @override
  String get tipsBadgeStays => 'Il badge resta su questo telefono. In Io scegli se mostrarlo e se i tuoi contatti lo vedono.';

  @override
  String get tipsRestore => 'Recupera il mio badge';

  @override
  String get tipsRestoreLine => 'Hai già lasciato una mancia? Il tuo badge torna su qualsiasi telefono con lo stesso account Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Il tuo badge sostenitore è tornato',
        'patron': 'Il tuo badge mecenate è tornato',
        'guardian': 'Il tuo badge custode è tornato',
        'other': 'Il tuo badge sostenitore è tornato',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Questo account Google non ha ancora lasciato mance';

  @override
  String get tipsUnavailable => 'Le mance passano da Google Play. Compaiono qui appena Google Play funziona su questo telefono.';

  @override
  String get tipsSoon => 'Le mance arrivano qui presto.';

  @override
  String get tipsPending => 'Google Play sta ancora completando il pagamento. Il badge arriva appena va a buon fine.';

  @override
  String get tipsFailed => 'Google Play non ha completato il pagamento. Riprova tra un momento.';

  @override
  String get tipsThanks => 'Grazie';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Ora hai il badge sostenitore. Non sblocca nient’altro: tutto in Kryfo resta gratis per tutti.',
        'patron': 'Ora hai il badge mecenate. Non sblocca nient’altro: tutto in Kryfo resta gratis per tutti.',
        'guardian': 'Ora hai il badge custode. Non sblocca nient’altro: tutto in Kryfo resta gratis per tutti.',
        'other': 'Ora hai il badge sostenitore. Non sblocca nient’altro: tutto in Kryfo resta gratis per tutti.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Grazie per la mancia. Tieni il tuo badge sostenitore, quello più alto.',
        'patron': 'Grazie per la mancia. Tieni il tuo badge mecenate, quello più alto.',
        'guardian': 'Grazie per la mancia. Tieni il tuo badge custode, quello più alto.',
        'other': 'Grazie per la mancia. Tieni il tuo badge sostenitore, quello più alto.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Lascia una mancia per mantenere Kryfo indipendente';

  @override
  String chatDeviceLinked(Object name) {
    return '$name ha collegato un nuovo dispositivo';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name ha rimosso un dispositivo';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Non è stato possibile verificare l’elenco dei dispositivi di $name';
  }

  @override
  String get notesDropToKeep => 'Rilascia qui per tenerlo';

  @override
  String get notesKeepAnything => 'Tieni qui testi, foto e file. Compaiono su tutti i tuoi dispositivi.';

  @override
  String get notesGoneEverywhere => 'Viene cancellata da tutti i tuoi dispositivi per sempre.';

  @override
  String get notesDeleteAllEverywhere => 'Tutte le note vengono cancellate da tutti i tuoi dispositivi per sempre.';

  @override
  String get notesDeleteAllHereOnly => 'Tutte le note vengono cancellate solo da questo dispositivo. Il tuo telefono le tiene.';

  @override
  String get notesAddItem => 'Aggiungi una foto o un file';

  @override
  String get notesVoiceNotKept => 'Il tuo messaggio vocale non è stato salvato';

  @override
  String get handleOlderKryfo => 'Usa una versione precedente di Kryfo. Chiedigli di aggiornarla, poi aggiungilo.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name usa una versione precedente di Kryfo. Dovrà aggiornarla per ricevere i messaggi qui.';
  }

  @override
  String get groupMembersNeedUpdate => 'Alcuni membri usano una versione precedente di Kryfo. Dovranno aggiornarla per ricevere i messaggi qui.';

  @override
  String get onboardingAlwaysOnNotice => 'Android richiede una notifica silenziosa fissa perché i messaggi arrivino anche con Kryfo chiuso.';

  @override
  String get toolsSendToAChat => 'Invia a una chat';

  @override
  String get toolsOneFileAtATime => 'Un file alla volta';

  @override
  String get toolsLockThisFile => 'Proteggi questo file';

  @override
  String get toolsLockThisFileLine => 'Kryfo può proteggerlo con una password, così solo chi la conosce può aprirlo.';

  @override
  String get toolsDropHere => 'Rilascia qui un file per aprirlo in uno strumento';

  @override
  String get toolsCopyPicture => 'Copia immagine';

  @override
  String get toolsPictureCopied => 'Immagine copiata';

  @override
  String get toolsCouldNotCopy => 'Impossibile copiare l\'immagine';

  @override
  String get cleanNotYetHere => 'Questa immagine non si può ancora ripulire qui';

  @override
  String get cleanNotYetHereLine => 'Un prossimo aggiornamento ripulisce immagini come questa sul computer. La tua immagine è rimasta com\'era.';

  @override
  String get deskLinkRowHint => 'Usa qui il Kryfo del tuo telefono';

  @override
  String get deskLinkHead => 'Usa qui il Kryfo del tuo telefono';

  @override
  String get deskLinkLine => 'Questo computer mostrerà le chat e i contatti del tuo telefono e invierà come te.';

  @override
  String get deskLinkGoesTitle => 'Prima questo computer viene cancellato';

  @override
  String get deskLinkGoesLine => 'La sua identità, le sue chat e i suoi contatti su questo computer vengono rimossi. Anche le chat nascoste, l’esca e Note se ne vanno. I file salvati nelle tue cartelle restano.';

  @override
  String get deskLinkBackupRow => 'Fai prima un backup';

  @override
  String get deskLinkBackupHint => 'Tiene le chat di questo computer in un file, con una passphrase di 12 caratteri o più';

  @override
  String get deskLinkConfirmLine => 'L’identità e le chat di questo computer vengono cancellate. Poi Kryfo si riapre con il codice da scansionare.';

  @override
  String get deskLinkConfirmYes => 'Cancella e collega';

  @override
  String get deskLinkReplace => 'Sostituisci l’identità di questo computer';

  @override
  String get deskLinkErasing => 'Cancellazione di questo computer';

  @override
  String get deskLinkErasingLine => 'Kryfo si riapre tra un momento con il codice da scansionare.';

  @override
  String get deskLinkNotStarted => 'Impossibile avviare il collegamento. Riprova più tardi.';

  @override
  String get settingsLinkedToYourPhone => 'Collegato al tuo telefono';

  @override
  String get settingsLinkedPhoneHint => 'Backup e inviti restano sul telefono';

  @override
  String get settingsUnlinkComputer => 'Scollega questo computer';

  @override
  String get settingsUnlinkComputerTitle => 'Scollegare questo computer?';

  @override
  String get settingsUnlinkComputerLine => 'Le chat su questo computer vengono rimosse. Il tuo telefono conserva tutto.';

  @override
  String get metaReaderColourProfileName => 'nome del profilo colore';

  @override
  String get cleanPixelMarksStay => 'I segni nascosti nei pixel stessi, come le filigrane nascoste dei generatori di immagini, e tutto ciò che si vede nell\'immagine restano come sono.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Scaricare · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Download in corso · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'In attesa del Wi-Fi · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Traduzione dei messaggi non ancora disponibile · $language';
  }

  @override
  String get translateWaitsWifi => 'In attesa del Wi-Fi. Il download parte da solo appena questo telefono è connesso al Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'In attesa del Wi-Fi. Il download parte da solo appena questo computer è connesso al Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'In attesa del Wi-Fi';

  @override
  String get translateWaitingTor => 'In attesa di Tor';

  @override
  String get translateStalled => 'Non arriva nulla da un minuto. Sto ancora provando.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'I messaggi vengono tradotti su questo telefono e non lo lasciano mai. Servono i pacchetti lingua $language e $other, circa $size in tutto, scaricati una volta tramite Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'I messaggi vengono tradotti su questo computer e non lo lasciano mai. Servono i pacchetti lingua $language e $other, circa $size in tutto, scaricati una volta tramite Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'I messaggi vengono tradotti su questo telefono e non lo lasciano mai. Servono i pacchetti lingua $language e $other, circa $size in tutto, scaricati una volta dal nostro server.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'I messaggi vengono tradotti su questo computer e non lo lasciano mai. Servono i pacchetti lingua $language e $other, circa $size in tutto, scaricati una volta dal nostro server.';
  }

  @override
  String get translateLanguagesHint => 'Ognuna si scarica una volta, poi traduce su questo telefono';

  @override
  String get translateLanguagesHintDesk => 'Ognuna si scarica una volta, poi traduce su questo computer';

  @override
  String get translateSuggested => 'Suggerite';

  @override
  String get translateMoreLanguages => 'Altre lingue';

  @override
  String get translateWaysBoth => 'Da e verso l’inglese';

  @override
  String get translateWaysInto => 'Traduce solo verso l’inglese';

  @override
  String get translateWaysFrom => 'Traduce solo dall’inglese';

  @override
  String get translateGet => 'Scarica';

  @override
  String get translateRemove => 'Rimuovi';

  @override
  String translateRemoveTitle(Object language) {
    return 'Rimuovere · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Così si liberano $size. Anche le traduzioni salvate con questo pacchetto vengono eliminate. Puoi scaricarlo di nuovo quando vuoi.';
  }

  @override
  String get translateResumeShort => 'Riprendi';

  @override
  String get translateTagApp => 'Lingua dell’app';

  @override
  String get translateTagRead => 'La leggi';

  @override
  String get chatInboxAnswerFromPhone => 'Rispondi a questa chat dal tuo telefono.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Parte quando il tuo telefono è online.';

  @override
  String get chatInboxFilesFromPhone => 'Invia i file dal tuo telefono.';

  @override
  String get devicesManyAnswersNotice => 'Controlla il tuo computer';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name ha provato a inviare più di $count risposte in un’ora. Se non sei stato tu, rimuovilo.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name ha provato a eliminare più di $count tuoi messaggi in un’ora. Se non sei stato tu, rimuovilo.';
  }

  @override
  String get fileViewInKryfo => 'Vedi in Kryfo';

  @override
  String get fileOpenWith => 'Apri con…';

  @override
  String get fileOpenWithNote => 'L’altra app può vedere questo file. Fino ad allora Kryfo lo tiene cifrato.';

  @override
  String get fileOtherAppKeepsCopy => 'L’altra app ne tiene una copia.';

  @override
  String fileFrom(String name) {
    return 'Da $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n righe',
      one: '$n riga',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Questo file non è testo. Puoi salvarlo o aprirlo con un’altra app.';

  @override
  String fileShowsFirst(String size) {
    return 'Qui vedi i primi $size. Salva il file per leggerlo tutto.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n pagine',
      one: '$n pagina',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Pagina $page';
  }

  @override
  String get fileSearchIn => 'Cerca nel file';

  @override
  String get fileSearchHint => 'Trova parole in questo PDF';

  @override
  String get fileCopyOutside => 'Una copia viene salvata fuori da Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fogli',
      one: '$n foglio',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n diapositive',
      one: '$n diapositiva',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Cerca in questo file';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n righe',
      one: '$n riga',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Mostra come tabella';

  @override
  String get fileShowText => 'Mostra come testo';

  @override
  String fileTableRow(String n) {
    return 'Riga $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Qui vedi le prime $n righe. Un’altra app può aprirle tutte.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Qui vedi le prime $n colonne. Un’altra app può aprirle tutte.';
  }

  @override
  String get filePictureNotHere => 'Kryfo non riesce a mostrare questa immagine qui. Puoi salvarla o aprirla con un’altra app.';

  @override
  String get fileSvgSimple => 'Mostrata in forma semplice. Un’altra app mostra ogni dettaglio.';

  @override
  String get fileZoomIn => 'Ingrandisci';

  @override
  String get fileZoomOut => 'Riduci';

  @override
  String get filePdfLocked => 'Questo PDF ha una password. Aprilo con un’altra app per leggerlo.';

  @override
  String get filePdfUnreadable => 'Kryfo non riesce a mostrare questo PDF. Puoi salvarlo o aprirlo con un’altra app.';

  @override
  String get soundOpenPlayer => 'Apre il lettore';

  @override
  String get soundSpeed => 'Velocità di riproduzione';

  @override
  String get soundClosePlayer => 'Chiudi il lettore';

  @override
  String get soundPlayingInKryfo => 'In riproduzione in Kryfo';

  @override
  String get soundBack15 => 'Indietro di 15 secondi';

  @override
  String get soundForward15 => 'Avanti di 15 secondi';

  @override
  String get soundRepeat => 'Ripeti';

  @override
  String get soundUpNext => 'Prossimo';

  @override
  String soundVoiceFrom(String name) {
    return 'Messaggio vocale da $name';
  }

  @override
  String get sendSheetTo => 'Invia a';

  @override
  String get sendSheetCleaned => 'Ripulito prima dell’invio';

  @override
  String get sendSheetCleanedSome => 'Foto e video vengono ripuliti';

  @override
  String get sendSheetFiles => 'File';

  @override
  String get sendSheetRecent => 'Recenti';

  @override
  String get sendSheetChoosePhotos => 'Scegli foto e video';

  @override
  String get sendSheetBrowseFiles => 'Sfoglia tutti i file del telefono';

  @override
  String get sendSheetNoRecent => 'Qui compaiono i file che invii e ricevi nelle chat.';

  @override
  String sendSheetChosen(String n) {
    return 'Scelto, numero $n';
  }

  @override
  String get sendSheetAsFile => 'Invia come file';

  @override
  String get sendSheetAsFileLine => 'Qualità originale, senza compressione';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Condiviso con $name';
  }

  @override
  String sharedIn(String name) {
    return 'Condiviso in $name';
  }

  @override
  String get sharedTabMedia => 'Media';

  @override
  String get sharedTabFiles => 'File';

  @override
  String get sharedTabVoice => 'Vocali';

  @override
  String get sharedTabLinks => 'Link';

  @override
  String get sharedNoPhotos => 'Qui compaiono le foto inviate in questa chat.';

  @override
  String get sharedNoFiles => 'Qui compaiono i file inviati in questa chat.';

  @override
  String get sharedNoVoice => 'Qui compaiono i messaggi vocali di questa chat.';

  @override
  String get sharedNoLinks => 'Qui compaiono i link inviati in questa chat.';

  @override
  String get sharedYourVoice => 'Il tuo messaggio vocale';

  @override
  String get sharedOpensLink => 'Apre il link in un\'altra app';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Velocità di riproduzione $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at di $total';
  }

  @override
  String get chatReactHeart => 'Reagisci con un cuore';

  @override
  String get homeDraftLabel => 'Bozza:';

  @override
  String homeDraftA11y(String text) {
    return 'Bozza: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle è libero, usalo';
  }

  @override
  String get notifRequestsChannel => 'Richieste di messaggi';

  @override
  String get notifRequestsChannelLine => 'Primi messaggi da persone che non hai ancora aggiunto';

  @override
  String get notifRequestPopups => 'Pop-up per le richieste di messaggi';

  @override
  String get notifRequestPopupsHint => 'Attivo, una nuova richiesta compare con un suono. Disattivo, aspetta in silenzio tra le notifiche.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Apri la chat';

  @override
  String bannerOpenWith(String name) {
    return 'Apri la chat con $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi',
      one: '$countString nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Invia senza suono';

  @override
  String get composerSendHoldHint => 'Tieni premuto per altre opzioni';

  @override
  String get homeGroupShotsLine => 'Messaggio';

  @override
  String get autoGetFilesWait => 'I file si scaricano quando li tocchi.';

  @override
  String fileSetGetAll(String size) {
    return 'Scarica tutto · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Scaricati $done di $total';
  }

  @override
  String fileUntil(String date) {
    return 'fino al $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n da inviare',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Tieni premuto un file per rinominarlo. Ogni file viene ripulito prima dell\'invio.';

  @override
  String get trayHintSome => 'Tieni premuto un file per rinominarlo. Foto e video vengono ripuliti. Gli altri file partono così come sono.';

  @override
  String get trayTimeSoon => 'Meno di un minuto via Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Circa $n min via Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Meno di un minuto';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Circa $n min';
  }

  @override
  String get torNeedsTrying => 'Serve una connessione Tor, sto provando…';

  @override
  String trayMost(String size) {
    return 'fino a $size per file';
  }

  @override
  String get trayRenameHint => 'Tieni premuto per rinominare';

  @override
  String get trayRenameTitle => 'Rinomina file';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Cerca file per nome';

  @override
  String get filesClearSearch => 'Cancella ricerca';

  @override
  String get filesAllTypes => 'Tutti i tipi';

  @override
  String get filesTypeTitle => 'Mostra file di tipo';

  @override
  String get filesTypeDocs => 'Documenti';

  @override
  String get filesTypeCode => 'Codice e testo';

  @override
  String get filesTypeAudio => 'Audio';

  @override
  String get filesTypeVideo => 'Video';

  @override
  String get filesTypeArchives => 'Archivi';

  @override
  String get filesTypeOther => 'Altri file';

  @override
  String get filesFromAnyone => 'Da chiunque';

  @override
  String filesFrom(String name) {
    return 'Da: $name';
  }

  @override
  String get filesFromTitle => 'Mostra file di';

  @override
  String get filesSomeone => 'Un membro';

  @override
  String get filesNewest => 'Più recenti';

  @override
  String get filesOldest => 'Meno recenti';

  @override
  String get filesLargest => 'Più grandi';

  @override
  String get filesOrderTitle => 'Ordina i file per';

  @override
  String get filesOnPhone => 'Su questo telefono';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n file',
      one: '$n file',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Prova un altro nome o filtro.';

  @override
  String get filesOpen => 'Apri';

  @override
  String get filesShowInChat => 'Mostra nella chat';

  @override
  String get spoilerLabel => 'Foto spoiler';

  @override
  String get spoilerTapToSee => 'Tocca per vedere';

  @override
  String get selectStart => 'Seleziona';

  @override
  String get selectDone => 'Termina selezione';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n selezionati',
      one: '$n selezionato',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Rimuovi download';

  @override
  String get filesRemoveDownloadLine => 'Libera il suo spazio su questo telefono. Il messaggio resta. Il file non si può riscaricare: chiedi di rinviarlo se ti serve.';

  @override
  String get filesRemoveDownloadYes => 'Rimuovi';

  @override
  String get fileNotHere => 'Rimosso da questo telefono';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scartare $n file?',
      one: 'Scartare 1 file?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Non è stato ancora inviato nulla.';

  @override
  String get sendSheetDiscard => 'Scarta';

  @override
  String get sendSheetKeep => 'Tienili';

  @override
  String get fileDocUnreadable => 'Questo documento non si può mostrare qui. Puoi salvarlo o aprirlo con un\'altra app.';

  @override
  String get fileDocCut => 'Il resto del documento è troppo lungo da mostrare qui.';

  @override
  String get mediaProgressPreparingNow => 'Preparazione';

  @override
  String get mediaProgressFinishing => 'Completamento';

  @override
  String archiveMore(String n) {
    return '+ altri $n';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size decompresso';
  }

  @override
  String get archiveProtected => 'Protetto';

  @override
  String get settingsShareMenu => 'Mostra le chat nel menu di condivisione';

  @override
  String get settingsShareMenuHint => 'Le tue chat più recenti compaiono per nome quando condividi da un\'altra app.';

  @override
  String get settingsShareMenuHintLocked => 'Le tue chat più recenti compaiono per nome nel menu di condivisione delle altre app solo mentre Kryfo è sbloccato.';

  @override
  String get settingsShareMenuDisguised => 'Le tue chat restano fuori dal menu di condivisione finché Kryfo usa un\'altra icona.';

  @override
  String get connCheckTitle => 'Controlla la mia connessione';

  @override
  String get connCheckLine => 'Questo è tutto ciò che verrebbe condiviso: come Tor esce da qui, quanto ci ha messo e cosa non è passato. Nessun indirizzo IP, nessuna posizione, nessuna riga di bridge, nessun identificativo del dispositivo. Non esce nulla finché non lo copi o lo invii.';

  @override
  String get connCheckEnglish => 'Il controllo è in inglese, così si legge allo stesso modo ovunque.';

  @override
  String get connCheckAgain => 'Controlla di nuovo';

  @override
  String get connCheckSend => 'Invia a Marios';

  @override
  String get storyRow => 'Racconta la tua storia';

  @override
  String get storyHint => 'Perché usi Kryfo, con parole tue. Le storie si condividono solo con il tuo consenso.';

  @override
  String get storyHintAnon => 'Perché usi Kryfo, con parole tue. Puoi scrivere in modo anonimo, e le storie si condividono solo con il tuo consenso.';

  @override
  String get storyTemplate => 'Perché uso Kryfo:\n\nCosa è bloccato dove vivo:\n\nRegione (facoltativo):\n';

  @override
  String get chatFindingMessage => 'Ricerca del messaggio';

  @override
  String get chatMessageGone => 'Quel messaggio non c’è più.';

  @override
  String get gifFavTab => 'Preferiti';

  @override
  String get gifFavAdd => 'Aggiungi ai preferiti';

  @override
  String get gifFavAdded => 'Aggiunto ai preferiti';

  @override
  String get gifFavCouldNotAdd => 'Impossibile aggiungerlo ai preferiti. Riprova.';

  @override
  String get gifFavRemove => 'Rimuovi dai preferiti';

  @override
  String get gifFavRemoved => 'Rimosso dai preferiti';

  @override
  String get gifFavEdit => 'Modifica preferiti';

  @override
  String get gifFavEditTitle => 'I tuoi *preferiti*';

  @override
  String get gifFavEditHint => 'Tieni premuto e trascina per riordinare. Tocca la croce per rimuovere.';

  @override
  String get gifFavKept => 'Tenuti su questo telefono, cifrati. Funziona senza la ricerca GIF.';

  @override
  String get gifFavKeptDesk => 'Tenuti su questo computer, cifrati. Funziona senza la ricerca GIF.';

  @override
  String get gifFavEmptyTitle => 'Ancora nessun preferito';

  @override
  String get gifFavEmptyLine => 'Tieni premuta una GIF in una chat o in GIF per aggiungerla qui.';

  @override
  String get gifFavMoveEarlier => 'Sposta prima';

  @override
  String get gifFavMoveLater => 'Sposta dopo';

  @override
  String gifFavTileA11y(String number) {
    return 'GIF preferita $number';
  }

  @override
  String get groupPhotoRowHint => 'La vedono tutti nel gruppo';

  @override
  String get groupPhotoYouChanged => 'Hai cambiato la foto del gruppo';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name ha cambiato la foto del gruppo';
  }

  @override
  String get groupPhotoYouRemoved => 'Hai tolto la foto del gruppo';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name ha tolto la foto del gruppo';
  }

  @override
  String get docTraceNames => 'nomi dell\'autore';

  @override
  String get docTraceDates => 'date';

  @override
  String get docTraceApp => 'nomi di app e dispositivo';

  @override
  String get docTraceHistory => 'cronologia delle modifiche';

  @override
  String get docTracePaths => 'percorsi delle cartelle';

  @override
  String get docTracePreview => 'anteprima';

  @override
  String get docTraceTags => 'dati del brano';

  @override
  String get docTracePhotoDetails => 'dati delle foto';

  @override
  String get docTraceOther => 'altri dati nascosti';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Ripulito prima dell\'invio: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Inviarlo così com\'è?';

  @override
  String get docCantCleanLine => 'Kryfo non può ripulire questo file. Parte così com\'è.';

  @override
  String get docCantCleanLocked => 'È protetto da password, quindi Kryfo non può ripulirlo. Parte così com\'è.';

  @override
  String get docCantCleanSigned => 'È firmato, e ripulirlo romperebbe la firma. Parte così com\'è.';

  @override
  String get docCantCleanPhoto => 'Kryfo non può ripulire questa foto. Parte così com\'è.';

  @override
  String get docSendAsItIs => 'Invia così com\'è';

  @override
  String get deskBarMinimize => 'Riduci a icona';

  @override
  String get deskBarMaximize => 'Ingrandisci';

  @override
  String get deskBarRestore => 'Ripristina';

  @override
  String get appearanceSystemBar => 'Usa la barra del titolo di sistema';

  @override
  String get appearanceSystemBarHint => 'Vale dal prossimo avvio di Kryfo';

  @override
  String get reactHeart => 'Cuore';

  @override
  String get reactThumbsUp => 'Pollice in su';

  @override
  String get reactLaughing => 'Risata';

  @override
  String get reactSurprised => 'Stupore';

  @override
  String get reactSad => 'Tristezza';

  @override
  String get reactFire => 'Fuoco';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, la tua';
  }

  @override
  String get reactHoldHint => 'Riproduci l’effetto grande';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, c’è anche la tua. Tocca per toglierla';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Tocca per aggiungere la tua';
  }

  @override
  String get fmtBarLabel => 'Formattazione';

  @override
  String get fmtBold => 'Grassetto';

  @override
  String get fmtItalic => 'Corsivo';

  @override
  String get fmtUnderline => 'Sottolineato';

  @override
  String get fmtStrike => 'Barrato';

  @override
  String get fmtCode => 'Codice';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Link';

  @override
  String get fmtQuote => 'Citazione';

  @override
  String get fmtList => 'Elenco';

  @override
  String get fmtLinkHint => 'Incolla o scrivi un link';

  @override
  String get fmtLinkAdd => 'Aggiungi link';

  @override
  String get fmtLinkCancel => 'Lascia le parole come sono';

  @override
  String get fmtLinkSheetTitle => 'Aprire questo link?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'Il testo dice «$words». Ecco dove porta davvero:';
  }

  @override
  String get fmtLinkOpen => 'Apri';

  @override
  String get fmtLinkCopy => 'Copia l’indirizzo';

  @override
  String get fmtLinkCopied => 'Indirizzo copiato';

  @override
  String get fmtSpoilerHidden => 'Parole nascoste, tocca per vederle';

  @override
  String get fmtCodeLabel => 'Codice';

  @override
  String get fmtCopy => 'Copia';

  @override
  String get fmtCopied => 'Copiato';

  @override
  String get fmtCopyCode => 'Copia il codice';

  @override
  String get reactHoldPill => 'Tieni premuto ❤️ 🔥 😂 o Fokia per l’effetto grande';

  @override
  String get fmtTipLead => 'Seleziona il testo per formattarlo, o scrivi';

  @override
  String get fmtTipSamples => '**grassetto** _corsivo_ ||spoiler||';

  @override
  String get backupTipPill => 'Fai un backup ogni tanto, nel caso succeda qualcosa';

  @override
  String get linkCheckPillChecking => 'Verifica del collegamento…';

  @override
  String get linkCheckPillRetrying => 'Verifica non riuscita, nuovo tentativo';

  @override
  String get sendSheetOpenInGallery => 'Apri nella galleria';

  @override
  String get pickNotOnPhone => 'Non è arrivata nessuna foto. Se è solo nel cloud, aprila prima in Google Foto.';

  @override
  String get settingsBlockAi => 'Blocca IA e screenshot';

  @override
  String get settingsBlockAiLine => 'Blocca gli screenshot e impedisce a Gemini e agli altri assistenti di leggere Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Blocca screenshot e registrazione dello schermo della finestra di Kryfo e la tiene fuori da Windows Recall.';

  @override
  String get shareOfflineRow => 'Condividi Kryfo offline';

  @override
  String get shareOfflineRowHint => 'Senza internet';

  @override
  String get shareNoKryfoYet => 'Non hanno ancora Kryfo?';

  @override
  String get shareGiveOffline => 'Passalo offline, da telefono a telefono';

  @override
  String get sharePickTitle => 'Condividi Kryfo';

  @override
  String get sharePickHead => 'Niente internet?\n*Passalo.*';

  @override
  String get sharePickLine => 'Dai Kryfo a chi ti sta accanto. Niente app store, niente internet, nessuno in mezzo.';

  @override
  String get shareHow => 'Come';

  @override
  String get sharePhoneToPhone => 'Da telefono a telefono';

  @override
  String get shareBest => 'Meglio';

  @override
  String get sharePhoneHint => 'Il tuo telefono crea un piccolo Wi-Fi. Scansionano e scaricano.';

  @override
  String get sharePhoneHintOwn => 'Attiva il tuo hotspot. Scansionano e scaricano.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth o qualsiasi app';

  @override
  String get shareUsb => 'Salva su chiavetta USB o scheda SD';

  @override
  String get shareUsbHint => 'Per qualcuno che vedrai più tardi';

  @override
  String get shareYourWords => 'Le 4 parole del tuo Kryfo';

  @override
  String get shareTheirsShowSame => 'Il loro Kryfo mostra le stesse 4 parole una volta installato.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · per telefoni Android. Gli iPhone installano solo dall’App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Passo 1 di 2 · il loro telefono';

  @override
  String get shareMakingWifi => 'Creo un piccolo Wi-Fi';

  @override
  String get shareMakingWifiLine => 'Solo per questo telefono e il loro. Pochi secondi.';

  @override
  String get shareScanToJoin => 'Scansiona per entrare nel mio Wi-Fi';

  @override
  String get shareQrJoinLabel => 'Codice QR per entrare nel Wi-Fi';

  @override
  String get shareNetwork => 'Rete';

  @override
  String get sharePassword => 'Password';

  @override
  String get shareOnlyTheseTwo => 'Solo per questo telefono e il loro. Non è collegato a internet.';

  @override
  String get shareLeftWifi => 'Il tuo telefono ha lasciato il suo Wi-Fi per questo. Kryfo usa i dati mobili finché non smetti di condividere.';

  @override
  String get shareTheyreConnected => 'Si sono collegati';

  @override
  String get shareStepOneHotspot => 'Passo 1 di 2 · il tuo hotspot';

  @override
  String get shareTurnOnHotspot => 'Attiva il tuo hotspot';

  @override
  String get shareOwnLine => 'Su questa versione di Android, Kryfo non può creare il Wi-Fi da solo. Basta un interruttore nelle impostazioni.';

  @override
  String get shareOpenHotspotSettings => 'Apri le impostazioni dell’hotspot';

  @override
  String get shareOwnStep2 => 'Attiva l’hotspot Wi-Fi';

  @override
  String get shareOwnStep3 => 'Torna su Kryfo';

  @override
  String get shareHotspotOn => 'Il tuo hotspot è attivo';

  @override
  String get shareWaitingHotspot => 'In attesa del tuo hotspot';

  @override
  String get shareOwnJoinLine => 'Si collegano dalle loro impostazioni Wi-Fi, con il nome e la password che mostrano le tue impostazioni. Se i tuoi dati mobili sono attivi, possono usarli finché sono collegati.';

  @override
  String get shareStepTwo => 'Passo 2 di 2 · la loro fotocamera';

  @override
  String get shareScanToDownload => 'Scansiona per scaricare';

  @override
  String get shareQrPageLabel => 'Codice QR per scaricare Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Oppure apri $link';
  }

  @override
  String get shareWhileOpen => 'Questo codice funziona finché questa schermata è aperta.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'download completati',
      one: 'download completato',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Download · $doneString di $totalString MB';
  }

  @override
  String get shareReadyNext => 'Pronto per la prossima persona';

  @override
  String get shareWaitingThem => 'In attesa';

  @override
  String get shareTheirsWillShow => 'Il loro Kryfo mostrerà';

  @override
  String get shareCheckTogether => 'Controlla insieme';

  @override
  String get shareKeepOpen => 'Tieni aperta questa schermata finché non hanno finito.';

  @override
  String get shareStop => 'Smetti di condividere';

  @override
  String get shareCheckTitle => 'Controlla le 4 parole';

  @override
  String get shareSameWords => 'Le stesse *4 parole?*';

  @override
  String get shareSameOk => 'Le 4 parole ti aiutano a notare uno scambio. Per essere certo che la copia sia autentica, condividila con il tuo Wi-Fi o con un cavo.';

  @override
  String get shareSameBad => 'Parole diverse: di’ di non usarla e di eliminarla.';

  @override
  String get shareBackToSharing => 'Torna a condividere';

  @override
  String get shareDoneHead => 'Kryfo *passato*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString persone l’hanno ricevuto da te.',
      one: '1 persona l’ha ricevuto da te.',
    );
    return '$_temp0 Chiedi di controllare le 4 parole prima di usarlo.';
  }

  @override
  String get shareDoneOwn => 'La condivisione è finita. Il tuo hotspot è ancora attivo, spegnilo quando hai finito.';

  @override
  String get shareNothingKept => 'Non si conserva nulla su chi ha scaricato.';

  @override
  String get shareWifiOffKept => 'Il piccolo Wi-Fi è di nuovo spento. Non si conserva nulla su chi ha scaricato.';

  @override
  String shareCheckVersionLine(String version) {
    return 'Anche il suo deve indicare Kryfo $version. Una versione più vecchia? Chiedi di eliminarla.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Questa copia è Kryfo $version. Lo schermo del tuo amico deve mostrare la stessa versione.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Questo è Kryfo $version. Alla prima apertura mostra la stessa versione.';
  }

  @override
  String get sharePageAfter => 'Dopo l’installazione, elimina il file scaricato e dimentica questo Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Non ancora confrontato con la versione pubblicata. Kryfo lo controlla appena Tor è connesso.';

  @override
  String get shareDeskOwnOther => 'Non corrisponde alla versione pubblicata, quindi Kryfo non lo passa.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo passa solo installer che ha controllato';

  @override
  String get shareWifiOffKryfoKept => 'Il piccolo Wi-Fi è di nuovo spento. Kryfo non conserva nulla su chi ha scaricato.';

  @override
  String get shareShowMyQr => 'Mostra il mio QR per aggiungermi';

  @override
  String get shareStopped => 'Condivisione interrotta';

  @override
  String get shareStoppedZero => 'Stavolta nessuno ha scaricato. Il piccolo Wi-Fi è di nuovo spento.';

  @override
  String get shareStoppedZeroOwn => 'Stavolta nessuno ha scaricato. Il tuo hotspot è ancora attivo, spegnilo nelle impostazioni quando vuoi.';

  @override
  String get shareStoppedLeft => 'Hai lasciato la schermata di condivisione, quindi Kryfo ha smesso di condividere. Un download in corso ha avuto 2 minuti per finire.';

  @override
  String get shareStoppedLock => 'Kryfo si è bloccato, quindi la condivisione si è fermata. Un download in corso ha avuto 2 minuti per finire.';

  @override
  String get shareStoppedGuess => 'Qualcuno ha provato troppi link sbagliati, quindi Kryfo si è fermato per sicurezza. Ricomincia per un nuovo codice.';

  @override
  String get shareStartAgain => 'Ricomincia';

  @override
  String get shareFailedHead => 'Il tuo telefono non ha avviato il Wi-Fi';

  @override
  String get shareFailedLine => 'Succede quando il tuo hotspot o un’altra condivisione Wi-Fi è già attiva. Spegnila e riprova.';

  @override
  String get shareFileInstead => 'Invia invece il file dell’app';

  @override
  String shareSignedSize(String size) {
    return '$size · firmato da Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share e Bluetooth funzionano senza internet. Dopo l’installazione, controllate insieme le 4 parole.';

  @override
  String get shareChooseApp => 'Scegli un’app';

  @override
  String get shareUsbLine => 'Inserisci la chiavetta o la scheda, poi sceglila. Kryfo salva il file dell’app e una breve nota con le 4 parole.';

  @override
  String get shareUsbNoteHint => 'Le 4 parole e come controllarle';

  @override
  String get shareChooseWhere => 'Scegli dove';

  @override
  String get shareUsbPlace => 'la chiavetta o la scheda';

  @override
  String get shareSaveToUsb => 'Salva su USB';

  @override
  String shareCopyingTo(String place) {
    return 'Copio Kryfo su $place';
  }

  @override
  String get shareKeepPlugged => 'Lasciala inserita finché non ha finito.';

  @override
  String shareSavedTo(String place) {
    return 'Salvato su *$place*';
  }

  @override
  String get shareSavedLater => 'Per chi lo riceverà dopo: installa l’app, poi controlla che le sue 4 parole corrispondano alla nota.';

  @override
  String shareNoSpace(String place) {
    return 'Spazio insufficiente su $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo ha bisogno di $need lì. Liberi: $free.';
  }

  @override
  String get shareSaveFailed => 'Kryfo non è riuscito a salvare lì';

  @override
  String get shareSaveFailedLine => 'Forse la chiavetta o la scheda è stata tolta. Riprova o scegli un altro posto.';

  @override
  String get shareChooseAnother => 'Scegli un altro posto';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version per Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Installa $file, poi aprilo. Kryfo mostra 4 parole alla prima apertura. Devono essere:';
  }

  @override
  String get shareNoteSame => 'Ogni copia da F-Droid, GitHub e kryfo.app mostra queste stesse parole. Parole diverse? Non usarla. Eliminala.';

  @override
  String shareWordsSaid(String words) {
    return 'Le 4 parole: $words';
  }

  @override
  String get sharePageFriend => 'Qualcuno condivide Kryfo con te. Senza internet.';

  @override
  String sharePageDownload(String size) {
    return 'Scarica Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Per telefoni Android';

  @override
  String get sharePageForAndroidNewer => 'Per telefoni Android. Questo file è per telefoni più recenti. Se un telefono meno recente dice «App non installata», prendi Kryfo più tardi da kryfo.app o F-Droid.';

  @override
  String get sharePageThen => 'Poi';

  @override
  String get sharePageStep1 => 'Se il browser lo chiede, tocca Mantieni';

  @override
  String get sharePageStep2 => 'Apri il file e consenti le installazioni da questo browser';

  @override
  String get sharePageStep3 => 'Apri Kryfo e controlla le 4 parole con chi lo condivide';

  @override
  String get sharePageWordsLabel => 'Il Kryfo di chi lo condivide mostra queste 4 parole';

  @override
  String get sharePageWordsLine => 'Kryfo le mostra alla prima apertura. Parole diverse? Non usarlo. Eliminalo.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Hai AppVerifier? L’impronta inizia con $start e finisce con $end.';
  }

  @override
  String get sharePageIosA => 'Questa pagina ha Kryfo per telefoni Android.';

  @override
  String get sharePageIosB => 'Gli iPhone installano app solo dall’App Store.';

  @override
  String get shareRxIsReal => 'È il vero Kryfo?';

  @override
  String get shareRxCompare => 'Confronta queste *4 parole*';

  @override
  String get shareRxLine => 'Chi l’ha condiviso vede le stesse 4 parole. Ti aiutano a notare uno scambio. Per essere certo che la copia sia autentica, prendila dal Wi-Fi di chi la condivide o con un cavo.';

  @override
  String get shareRxSigned => 'Le stesse parole su ogni copia Android da F-Droid, GitHub e kryfo.app';

  @override
  String get shareRxDifferent => 'Parole diverse? Non usarlo. Eliminalo e prendi di nuovo Kryfo.';

  @override
  String get shareRxTheyDont => 'Non corrispondono';

  @override
  String get shareRxTheyMatch => 'Corrispondono';

  @override
  String get shareRxWelcome => 'Benvenuto in *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Le parole corrispondono. Configuriamolo.';

  @override
  String get shareRxSetUp => 'Configura Kryfo';

  @override
  String get shareGiveOfflinePc => 'Daglielo offline, da questo computer';

  @override
  String get shareKryfoWindows => 'Kryfo per Windows';

  @override
  String get shareKryfoLinux => 'Kryfo per Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo per telefoni Android';

  @override
  String get shareDeskPickLine => 'Dai Kryfo alle persone vicino a te, direttamente da questo computer. Niente app store, nessuno in mezzo.';

  @override
  String get shareDeskSmallWifi => 'Crea un piccolo Wi-Fi';

  @override
  String get shareDeskSmallHintWin => 'Solo per questo computer e il loro, il modo più sicuro nei luoghi pubblici. Se Windows non ci riesce, apriamo le sue impostazioni dell’hotspot.';

  @override
  String get shareDeskSmallHintLinux => 'Solo per questo computer e il loro, il modo più sicuro nei luoghi pubblici.';

  @override
  String get shareDeskLan => 'Su questo Wi-Fi o rete';

  @override
  String get shareDeskLanHint => 'Per altri computer. Aprono un link, poi scaricano.';

  @override
  String get shareDeskLanPhones => 'I telefoni Android lo ricevono da un piccolo Wi-Fi o da una chiavetta USB, così nessuno su questa rete può scambiare il file.';

  @override
  String get shareDeskLanPhonesUsb => 'I telefoni Android lo ricevono da una chiavetta USB, così nessuno su questa rete può scambiare il file.';

  @override
  String get sharePageAndroidLan => 'Questo computer dà Kryfo per Android solo con il suo Wi-Fi o una chiavetta USB, così nessuno su una rete condivisa può scambiare il file. Chiedi al tuo amico uno dei due.';

  @override
  String get shareDeskReplaceHead => 'Sostituire i file con lo stesso nome?';

  @override
  String get shareDeskReplaceLine => 'In questa cartella ci sono già file con questi nomi. Le copie di Kryfo prendono il loro posto.';

  @override
  String get shareDeskReplace => 'Sostituisci';

  @override
  String get shareDeskUsb => 'Salva su chiavetta USB o in una cartella';

  @override
  String get shareDeskWhat => 'Cosa condivide questo computer';

  @override
  String get shareDeskReady => 'Pronto';

  @override
  String get shareDeskNoCopy => 'Ancora nessuna copia del suo installer su questo computer';

  @override
  String get shareDeskAndroidRow => 'Telefoni Android';

  @override
  String get shareDeskAndroidGet => 'Non ancora su questo computer. Scaricalo una volta, tramite Tor.';

  @override
  String get shareDeskMakingLine => 'Solo per questo computer e il loro telefono. Pochi secondi.';

  @override
  String get shareDeskOnlyTwo => 'Solo per questo computer e il loro telefono. Non è collegato a internet.';

  @override
  String get shareDeskOnlineLine => 'Solo per questo computer e il loro telefono. Finché sono collegati, possono usare l’internet di questo computer.';

  @override
  String get shareDeskLeftWifi => 'Questo computer ha lasciato il suo Wi-Fi per questo. Si ricollega quando smetti di condividere.';

  @override
  String get shareDeskStepWin => 'Passo 1 di 2 · hotspot di Windows';

  @override
  String get shareDeskTurnOnWin => 'Attiva l’hotspot mobile in Windows';

  @override
  String get shareDeskWinLine => 'Il Wi-Fi di questo computer non può crearne uno per Kryfo. Windows sì, con un interruttore.';

  @override
  String get shareDeskWinStep2 => 'Attiva l’hotspot mobile';

  @override
  String get shareDeskWinOn => 'L’hotspot mobile è attivo';

  @override
  String get shareDeskWinWaiting => 'In attesa dell’hotspot mobile';

  @override
  String get shareDeskWinJoin => 'Si collegano con il nome e la password che Windows mostra lì. Se questo computer è online, possono usare la sua internet mentre sono collegati.';

  @override
  String get shareDeskOnWifi => 'Su questo Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows chiede se Kryfo può raggiungere questa rete. Scegli le reti private.';

  @override
  String get shareDeskOnlyNetwork => 'Solo su questa rete. Non raggiungibile da internet.';

  @override
  String get shareDeskOnlySmall => 'Solo su questo piccolo Wi-Fi.';

  @override
  String get shareDeskNewLink => 'Il link è nuovo ogni volta che apri questa schermata.';

  @override
  String get shareDeskPublicHint => 'In un bar o in un altro Wi-Fi pubblico, crea piuttosto un piccolo Wi-Fi o usa una chiavetta USB.';

  @override
  String get shareDeskPublicHintUsb => 'In un bar o in un altro Wi-Fi pubblico, usa piuttosto una chiavetta USB.';

  @override
  String get shareDeskCanGet => 'Cosa possono avere · controllate le 4 parole';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command inizia con $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Le stesse parole su ogni copia Android da F-Droid, GitHub e kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'I telefoni che aprono il link vedono «Questo computer ha solo $name».';
  }

  @override
  String get shareDeskKeepOpen => 'Tieni aperta questa finestra finché non hanno finito.';

  @override
  String get shareDeskBlockedHead => 'L’altro dispositivo non raggiunge questo computer';

  @override
  String get shareDeskBlockedWin => 'Controllate di essere sullo stesso Wi-Fi. Se Windows ha chiesto di Kryfo, consentilo sulle reti private.';

  @override
  String get shareDeskBlockedLinux => 'Forse un firewall su questo computer blocca Kryfo. Consentilo, o usa una chiavetta USB.';

  @override
  String get shareDeskUseUsb => 'Usa piuttosto una chiavetta USB';

  @override
  String get shareDeskUseUsbShort => 'Usa una chiavetta USB';

  @override
  String get shareDeskPublicHead => 'Questa rete non si può usare per condividere';

  @override
  String get shareDeskPublicLine => 'Qui questo computer è raggiungibile da internet, quindi Kryfo non apre una pagina. Crea piuttosto un piccolo Wi-Fi o usa una chiavetta USB.';

  @override
  String get shareDeskPublicLineUsb => 'Qui questo computer è raggiungibile da internet, quindi Kryfo non apre una pagina. Usa piuttosto una chiavetta USB.';

  @override
  String get shareDeskOfflineHead => 'Questo computer non è su nessuna rete';

  @override
  String get shareDeskOfflineLine => 'Collegati a un Wi-Fi, crea un piccolo Wi-Fi o usa una chiavetta USB.';

  @override
  String get shareDeskOfflineLineUsb => 'Collegati a un Wi-Fi o a una rete, o usa una chiavetta USB.';

  @override
  String get shareDeskFailedHead => 'Questo computer non ha avviato il Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Il suo Wi-Fi potrebbe essere occupato o spento. Riprova, o condividi su questo Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'Kryfo non è riuscito ad aprire la sua pagina';

  @override
  String get shareDeskNoPageLine => 'Riprova. Se succede ancora, usa una chiavetta USB.';

  @override
  String get shareDeskPageOff => 'La pagina è spenta e la sua porta chiusa.';

  @override
  String get shareDeskWinOffLine => 'La pagina di Kryfo è spenta. Disattiva l’hotspot mobile nelle impostazioni di Windows quando hai finito.';

  @override
  String get shareDeskStoppedZero => 'Stavolta nessuno ha scaricato. La pagina è spenta e la sua porta chiusa.';

  @override
  String get shareDeskUsbLine => 'Scegli cosa salvare, poi la chiavetta o la cartella. Con loro va una breve nota con le 4 parole.';

  @override
  String get shareDeskNoteHint => 'Le 4 parole e i comandi per l’hash';

  @override
  String get shareDeskTotal => 'Totale';

  @override
  String get shareDeskChooseFolder => 'Scegli una cartella';

  @override
  String get shareDeskOpenFolder => 'Apri cartella';

  @override
  String get shareDeskSavedLater => 'Chi lo riceve dopo: confronti le 4 parole o l’hash del file con la nota prima di avviarlo.';

  @override
  String get shareDeskSpaceFewer => 'Togli la spunta a un file o scegli un altro posto.';

  @override
  String get shareDeskSpaceOther => 'Scegli un altro posto.';

  @override
  String get shareDeskPickFewer => 'Scegli meno file';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, passato offline';
  }

  @override
  String get shareDeskNoteCheck => 'Controlla un file prima di avviarlo o installarlo. L’hash SHA-256 di un file per computer inizia con gli stessi caratteri qui sotto. Un file Android mostra le sue 4 parole alla prima apertura di Kryfo.';

  @override
  String get shareDeskNoCopyHead => 'Questo computer non ha ancora una copia del suo installer';

  @override
  String get shareDeskNoCopyWin => 'Kryfo ne tiene una quando viene installato con il file di setup. Le installazioni zip e quelle più vecchie non ce l’hanno.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo ne tiene una quando install.sh riceve il tar.gz da cui è arrivato.';

  @override
  String get shareDeskStillAndroid => 'Può comunque passare Kryfo per telefoni Android.';

  @override
  String get shareDeskGetAndroidLine => 'Può passare Kryfo per telefoni Android dopo che l’hai scaricato, tramite Tor.';

  @override
  String get shareDeskGetAndroid => 'Scarica la versione Android';

  @override
  String get shareDeskOtherTitle => 'Scarica le altre versioni';

  @override
  String get shareDeskOtherHead => 'Scaricale *tramite Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Le scarico *tramite Tor*';

  @override
  String get shareDeskOtherLine => 'Dalla pagina delle versioni di Kryfo. Ogni file viene controllato con i checksum e la chiave di firma di Kryfo prima di essere tenuto.';

  @override
  String get shareDeskOtherKeep => 'Intanto puoi continuare a usare Kryfo.';

  @override
  String get shareDeskOtherTor => 'Solo i file di questa versione di Kryfo. Niente parte da solo.';

  @override
  String shareDeskAlready(String size) {
    return 'Già su questo computer · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · la maggior parte dei telefoni';

  @override
  String get shareDeskAndroidOlder => 'Android · telefoni più vecchi';

  @override
  String get shareDeskMostHint => 'Il file più piccolo, per la maggior parte dei telefoni';

  @override
  String get shareDeskChecked => 'Controllato';

  @override
  String get shareDeskNext => 'Il prossimo';

  @override
  String get shareDeskNotKept => 'Non tenuto';

  @override
  String get shareDeskConnecting => 'Connessione tramite Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done di $total';
  }

  @override
  String get shareDeskFetchSig => 'Non firmato da Kryfo, quindi eliminato';

  @override
  String get shareDeskFetchHash => 'Non corrispondeva ai checksum di Kryfo, quindi eliminato';

  @override
  String get shareDeskFetchSpace => 'Spazio insufficiente su questo computer';

  @override
  String get shareDeskFetchNet => 'La connessione è caduta. Riprova per continuare da dove si era fermato.';

  @override
  String get shareDeskStoppedGetting => 'Fermato. Riprova per continuare da dove si era fermato.';

  @override
  String get shareDeskGetThem => 'Scaricale';

  @override
  String get shareDeskStopGetting => 'Smetti di scaricarle';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Scarica $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Anche qui:';

  @override
  String get sharePageBeforeRun => 'Prima di avviarlo';

  @override
  String get sharePageCheckPs => 'Controlla il file in PowerShell:';

  @override
  String get sharePageCheckTerm => 'Controlla il file in un terminale:';

  @override
  String sharePageHashStarts(String hex) {
    return 'L’hash inizia con $hex. Lo schermo del tuo amico mostra lo stesso, con queste 4 parole:';
  }

  @override
  String get sharePageSmartScreen => 'Windows potrebbe dire di aver protetto il PC. Scegli «Ulteriori informazioni», poi «Esegui comunque».';

  @override
  String get sharePageDiffStart => 'Inizia diversamente? Non avviarlo. Eliminalo.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Questo computer ha solo $name.';
  }

  @override
  String get sharePageAskAndroid => 'Chiedi al tuo amico di scaricare prima la versione Android, o di mandarti il file dell’app in un altro modo.';

  @override
  String get shareRxBadHead => 'Non usare questa copia';

  @override
  String get shareRxBadLine => 'Eliminala ora. Poi prendi Kryfo da kryfo.app, F-Droid o da qualcuno di cui ti fidi.';

  @override
  String get shareRxDelete => 'Elimina questa app';

  @override
  String get shareRxCompareAgain => 'Confronta di nuovo';

  @override
  String get shareRxRedHead => 'Questa copia non è firmata da Kryfo';

  @override
  String get shareRxRedLine => 'Le sue 4 parole non sono quelle di Kryfo. Non usarla. Eliminala e prendi di nuovo Kryfo.';

  @override
  String shareRxRedCard(String words) {
    return 'Le parole di Kryfo sono $words, su ogni copia da F-Droid, GitHub e kryfo.app.';
  }

  @override
  String get shareAppFile => 'Invia il file dell’app';

  @override
  String get shareWordsAskLine => 'Chiedi di leggere ad alta voce le 4 parole che mostra il loro Kryfo. Queste sono le tue.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n foto salvate',
      one: '$n foto salvata',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n video salvati',
      one: '$n video salvato',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n foto e video salvati',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Salvati $saved su $total. Apri gli altri nel visualizzatore per salvarli.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'circa $size';
  }

  @override
  String get voiceHowTitle => 'Come funziona';

  @override
  String get voiceHowWhat => 'I messaggi vocali diventano testo da leggere subito sotto ciascuno.';

  @override
  String get voiceHowHere => 'Tutto avviene su questo telefono, anche senza internet. Niente di ciò che ascolti viene inviato altrove.';

  @override
  String get voiceHowHereDesk => 'Tutto avviene su questo computer, anche senza internet. Niente di ciò che ascolti viene inviato altrove.';

  @override
  String voiceHowSize(String size) {
    return 'Il modello vocale, Whisper, pesa circa $size. È questo che gli permette di capire molte lingue offline. Si scarica una volta, solo con Wi-Fi a meno che tu non lo cambi.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Per eliminarlo, tocca il cestino accanto a $model. Le trascrizioni già fatte restano.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n nuovi messaggi',
      one: '$n nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m nuovi messaggi in $c chat',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Quando chiudo la finestra';

  @override
  String get desktopCloseKeep => 'Resta attivo';

  @override
  String get desktopCloseQuit => 'Chiudi Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo resta nell’area di notifica e i messaggi continuano ad arrivare.';

  @override
  String get desktopCloseQuitLine => 'Kryfo si chiude. I messaggi arrivano quando lo riapri.';

  @override
  String get desktopStartRowWindows => 'Avvia Kryfo con Windows';

  @override
  String get shareInChat => 'Invia in una chat Kryfo';

  @override
  String get shareInChatHint => 'A un contatto con l’ultima versione di Kryfo, che può passarlo';

  @override
  String get shareChatLimit => 'I file arrivano fino a 50 MB. Solo il file dell’app di Kryfo può superarli.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version per Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo per Android';

  @override
  String get shareChatNeedsLatest => 'Serve l’ultima versione di Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return 'A $name serve l’ultima versione di Kryfo per riceverlo. Dopo l’aggiornamento, riprova.';
  }

  @override
  String get shareChatUnknown => 'Kryfo vede la sua versione appena ti scrive';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo vede quale versione ha $name appena ti scrive. Poi riprova.';
  }

  @override
  String get shareChatCantTake => 'Il suo Kryfo non può ricevere file dell’app';

  @override
  String get shareChatOnPhone => 'Aprilo sul tuo telefono';

  @override
  String get shareChatNotSent => 'Kryfo non ha potuto confermare la firma di questa copia, quindi resta qui.';

  @override
  String shareChatSending(int done, int total) {
    return 'Invio · $done di $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Scarica · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done di $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Spazio insufficiente. Servono $need, liberi $free.';
  }

  @override
  String shareChatWords(String words) {
    return 'Le sue 4 parole: $words';
  }

  @override
  String get shareChatSave => 'Salva';

  @override
  String get shareChatPass => 'Passalo';

  @override
  String get shareChatInstallLine => 'I file salvati si installano dall’app File.';

  @override
  String get shareChatRefused => 'Questo file non era firmato da Kryfo, quindi Kryfo l’ha eliminato.';

  @override
  String get linkConfirmTitle => 'Conferma dal tuo telefono';

  @override
  String get linkConfirmLine => 'Apri Kryfo sul tuo telefono. Appena conferma che questo computer è ancora collegato, i tuoi messaggi partono da qui.';

  @override
  String get devicesLinkOwnWarning => 'Collega solo un computer tuo e che hai davanti. Chiunque colleghi può leggere e inviare tutti i tuoi messaggi.';

  @override
  String get devicesNewComputerNotice => 'Nuovo computer collegato';

  @override
  String get devicesNewComputerShade => 'Può leggere e inviare i tuoi messaggi. Se non è tuo, apri Kryfo e rimuovilo.';

  @override
  String get notesSyncedWithDevices => 'Sincronizzato con i tuoi dispositivi';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version è pronto';
  }

  @override
  String get pcUpdateReadyLine => 'Scaricato e verificato. Kryfo si riavvia per aggiornarsi.';

  @override
  String get pcUpdateNow => 'Aggiorna';

  @override
  String get pcUpdateLater => 'Più tardi';

  @override
  String get pcUpdateRefused => 'Questo download non corrispondeva alla versione firmata, quindi non è stato installato nulla. Scarica Kryfo dalla pagina di download.';

  @override
  String get pcUpdateNoFolder => 'Kryfo non può aggiornare la sua cartella qui. La nuova versione è nella pagina di download.';

  @override
  String get pcUpdateCouldNotStart => 'Impossibile avviare l\'aggiornamento. Riprova tra un momento.';

  @override
  String get findNameRow => 'Trova per @name';

  @override
  String get findNameRowLine => 'Cerca qualcuno con il suo nome pubblico';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Scrivi almeno 3 lettere o cifre';

  @override
  String get settingsCantStop => 'Cosa Kryfo non può impedire';

  @override
  String get cantStopLede => 'Ogni funzione di Kryfo fa quello che dice. Qui c’è dove finisce ciascuna.';

  @override
  String get cantStopShotsHead => 'Il blocco degli screenshot in chat, gruppi e stanze';

  @override
  String get cantStopShotsA11y => 'Le app a cui hai permesso di leggere lo schermo (app di accessibilità) possono ancora leggere la chat.';

  @override
  String get cantStopShotsMod => 'Un telefono con root o modificato, o una copia di Kryfo cambiata per ignorare il blocco.';

  @override
  String get cantStopShotsDesk => 'Sui computer Linux gli screenshot non si possono bloccare. Su Windows ci pensa Blocca IA e screenshot.';

  @override
  String get cantStopAiHead => 'Blocca IA e screenshot';

  @override
  String get cantStopAiA11y => 'Su Android da 8 a 13, le app a cui hai dato accesso allo schermo (accessibilità) possono ancora leggere Kryfo. Da Android 14, possono farlo solo i veri strumenti di accessibilità come TalkBack.';

  @override
  String get cantStopAiGemini => 'La nuova automazione dello schermo di Gemini (Android 16, alcuni telefoni Pixel e Galaxy) funziona solo nelle app che scegli tu, e Kryfo non è tra queste. Non abbiamo ancora potuto provarla.';

  @override
  String get cantStopAiKeyboard => 'L’app della tastiera vede quello che scrivi, in Kryfo come in ogni app. Usa una tastiera di cui ti fidi.';

  @override
  String get cantStopAiDesk => 'Su Windows, Recall e la cattura dello schermo sono bloccati. Linux non può bloccarli.';

  @override
  String get cantStopIconHead => 'Nascondere l’icona dell’app';

  @override
  String get cantStopIconApps => 'Le altre app sul telefono possono ancora vedere che Kryfo è installato.';

  @override
  String get cantStopIconAndroid => 'Le finestre e le richieste di Android stesso possono mostrarne il nome.';

  @override
  String get cantStopDeviceHead => 'Rimuovere un dispositivo collegato';

  @override
  String get cantStopDeviceKept => 'Un dispositivo manomesso da qualcuno può tenere i messaggi che ha già.';

  @override
  String get cantStopCleanHead => 'Pulire foto e video';

  @override
  String get cantStopCleanMarks => 'Le filigrane invisibili e l’impronta propria del sensore della fotocamera restano nell’immagine.';

  @override
  String get cantStopCleanShown => 'Anche ciò che l’immagine mostra (volti, luoghi, riflessi) resta.';

  @override
  String get cantStopPassHead => 'La passphrase su un computer';

  @override
  String get cantStopPassGuess => 'Chi copia la cartella di Kryfo può provare passphrase sul proprio computer. Quattro o più parole a caso reggono; una passphrase corta no.';

  @override
  String get cantStopOnSite => 'Leggi su kryfo.app';

  @override
  String get trayVideoDeskLine => 'Dal computer i video partono in qualità piena.';

  @override
  String get fileNeedsTor => 'I file grandi passano da Tor. Toccalo per inviarlo appena Tor è connesso.';

  @override
  String get shareKryfoOlder => 'Kryfo per telefoni meno recenti';

  @override
  String get sharePickFirst => 'Scegli il primo. Se non si installa, prova l\'altro.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Prima scaricalo · $size';
  }

  @override
  String get shareOlderHint => 'Per i telefoni su cui il primo non si installa';

  @override
  String get shareFetchSpacePhone => 'Spazio insufficiente su questo telefono';

  @override
  String shareGetFirstAbout(String size) {
    return 'Prima scaricalo · circa $size';
  }

  @override
  String get nameOfferTitle => 'Prendi un @name';

  @override
  String get nameOfferLine => 'Così ti aggiungono per nome';

  @override
  String get nameOfferYours => 'Il tuo @name';

  @override
  String handleRemoveLock(Object handle) {
    return 'Nessuno può registrare @$handle per 30 giorni.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle rimosso';
  }

  @override
  String get handleListOff => 'No: possono ancora aggiungerti scrivendo il tuo @name esatto.';

  @override
  String get handleListOn => 'Sì: il tuo @name compare quando qualcuno ne scrive una parte nella ricerca.';

  @override
  String get handleTakeBack => 'L’hai lasciato da poco. Solo tu puoi riprenderlo.';

  @override
  String get contactWhoTheyAre => 'Chi è';

  @override
  String get contactWordsAreTheirs => 'Le sue tre parole. Il numero di sicurezza dimostra che è proprio questa persona.';
}
