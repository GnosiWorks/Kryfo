// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get atmosphereNone => 'Ninguna';

  @override
  String get atmosphereEmber => 'Brasa';

  @override
  String get atmosphereDusk => 'Ocaso';

  @override
  String get atmosphereMoss => 'Musgo';

  @override
  String get atmosphereRose => 'Rosa';

  @override
  String get atmosphereDots => 'Puntos';

  @override
  String get atmosphereGrid => 'Cuadrícula';

  @override
  String get atmosphereWaves => 'Olas';

  @override
  String get atmosphereDoodle => 'Garabatos';

  @override
  String get atmosphereRain => 'Lluvia';

  @override
  String get atmosphereLateNight => 'Madrugada';

  @override
  String get atmosphereWarmAfternoon => 'Tarde cálida';

  @override
  String get atmosphereSnow => 'Nieve';

  @override
  String get atmosphereDesert => 'Desierto';

  @override
  String get atmospherePaper => 'Papel';

  @override
  String get accentYellow => 'Amarillo';

  @override
  String get accentGrey => 'Gris';

  @override
  String get accentPurple => 'Morado';

  @override
  String get accentLime => 'Lima';

  @override
  String get accentVelvet => 'Terciopelo';

  @override
  String get accentBlue => 'Azul';

  @override
  String get appearancePreview => 'Vista previa de tus chats en este color';

  @override
  String get appearanceSampleIn => '¿Sigue en pie lo de esta noche?';

  @override
  String get appearanceSampleOut => 'Sí. A las ocho, donde siempre.';

  @override
  String get appearanceSampleButton => 'Responder';

  @override
  String get appearanceAccentHint => 'Los botones, tus propios mensajes y los enlaces lo llevan. El icono de la app sigue amarillo.';

  @override
  String get appearanceChatWallpaper => 'Fondo de chat';

  @override
  String get appearanceEveryChat => 'Todos los chats';

  @override
  String get appearanceWallpaperHint => 'El fondo propio de un chat, elegido desde su menú, va primero. Las fotos se quedan en este teléfono, cifradas con tus chats.';

  @override
  String get appearanceWallpaperHintDesk => 'El fondo propio de un chat, elegido desde su menú, va primero. Las fotos se quedan en este ordenador, cifradas con tus chats.';

  @override
  String get backupThatPassphraseDoesNot => 'Esa frase de contraseña no abre este archivo';

  @override
  String get backupThatFileIsNot => 'Ese archivo no es una copia de seguridad de Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Esta copia de seguridad es de un Kryfo más nuevo. Actualiza la app y vuelve a intentarlo';

  @override
  String get backupThisFileIsDamaged => 'Este archivo está dañado y no se puede leer';

  @override
  String get backupTheRestoreStoppedPartway => 'La restauración se detuvo a medias';

  @override
  String get backupCouldNotMakeThe => 'No se pudo crear la clave';

  @override
  String get contactCardMessageMeOn => 'Escríbeme en';

  @override
  String get contactCardScanToAdd => 'Escanéalo con Kryfo para añadirme.\nEsta tarjeta no sabe nada más de ti.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Escríbeme en Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Bloqueado';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Claves verificadas en persona';

  @override
  String get contactStatusWaitingInRequests => 'Esperando en solicitudes';

  @override
  String get deliveryModeAlwaysOn => 'Siempre activo';

  @override
  String get deliveryModeCheckIns => 'Consultas';

  @override
  String get deliveryModeThroughAHelperApp => 'Con una app auxiliar';

  @override
  String get deliveryModeNotYet => 'aún no';

  @override
  String get deliveryModeJustNow => 'ahora mismo';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $countString min',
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
      other: 'hace $countString horas',
      one: 'hace $countString hora',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'ayer';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $countString días',
      one: 'hace $countString día',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Conectado';

  @override
  String get deliveryModeConnecting => 'Conectando';

  @override
  String get deliveryModeNotConnected => 'Sin conexión';

  @override
  String get deliveryModeCheckingNow => 'Consultando ahora';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'última consulta $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'ninguna consulta aún';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Conectado ahora · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Conectando · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Ninguna consulta aún';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Última consulta $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'una app auxiliar';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Activado por $who · aún sin activaciones';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Activado por $who · última activación $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'mañana';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $countString días',
      one: 'en $countString día',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'en una hora';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $countString horas',
      one: 'en $countString hora',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'en unos minutos';

  @override
  String get lockStateUnlockKryfo => 'Desbloquear Kryfo';

  @override
  String get appInvalidUri => 'Uri no válida';

  @override
  String appBundleError(Object e) {
    return 'Error del paquete: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Ya guardado: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line ventana larga';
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
      other: '$pString páginas',
      one: '$pString página',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString eventos',
      one: '$eString evento',
    );
    return '$line ($heldString de $subsString, conexión ${c}s, $_temp0, $_temp1)';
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
      other: '$pString páginas',
      one: '$pString página',
    );
    String _temp1 = intl.Intl.pluralLogic(
      e,
      locale: localeName,
      other: '$eString eventos',
      one: '$eString evento',
    );
    return '$line (conexión ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host ${secs}s cortado';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host ${secs}s';
  }

  @override
  String get appTorWouldNotWake => 'Tor no arrancó';

  @override
  String get appCheckStarted => 'Iniciada';

  @override
  String get appTorNotReadyIn => 'Tor no estuvo listo en 75s';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, ningún repetidor empezó';

  @override
  String get appNoRelayReached => 'No se alcanzó ningún repetidor';

  @override
  String get appOkCapped => 'OK, al límite';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, ${secsString}s, por push',
        'other': '$how, ${secsString}s, por tarea',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'No se pudo guardar un adjunto en este teléfono';

  @override
  String get appAnAttachmentCouldNotDesk => 'No se pudo guardar un adjunto en este ordenador';

  @override
  String get appGroup2 => 'Grupo';

  @override
  String get appVoiceMessage => 'Mensaje de voz';

  @override
  String get appPhoto => 'Foto';

  @override
  String get appNewRequest => 'Nueva solicitud';

  @override
  String get appSomeoneYouHaveNot => 'Alguien que no has añadido te escribió';

  @override
  String appRequestFrom(String name) {
    return '$name te escribió';
  }

  @override
  String get appSettingUpYourKeys => 'Preparando tus claves';

  @override
  String get appOpeningYourChats => 'Abriendo tus chats';

  @override
  String get appStartingTor => 'Iniciando Tor';

  @override
  String get appTimedMessagesAreNot => 'Los mensajes temporales no están desapareciendo. Reinicia Kryfo';

  @override
  String get appVoiceMessage2 => 'Mensaje de voz';

  @override
  String appYou(Object body) {
    return 'Tú: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Esta sala ya expiró';

  @override
  String get appYouAreAlreadyIn => 'Ya estás en esta sala';

  @override
  String get appCouldNotMakeA => 'No se pudo crear una clave de sala';

  @override
  String appJoined(Object linkName) {
    return 'Te uniste a $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'Esperando para entrar';

  @override
  String get roomJoinNotAnswering => 'No responde';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Esperando a que $room te deje entrar…';
  }

  @override
  String get roomJoinWaitingLine => 'Podrás escribir aquí en cuanto entres.';

  @override
  String get roomJoinNoAnswer => 'Esta sala no responde.';

  @override
  String get roomJoinMayHaveEnded => 'Puede que haya terminado.';

  @override
  String get roomJoinFullShort => 'Sala llena';

  @override
  String get roomJoinFull => 'Esta sala está llena.';

  @override
  String get roomJoinFullLine => 'Ahora no queda sitio. Inténtalo más tarde o pregunta a quien compartió el enlace.';

  @override
  String get appBooting => 'Arrancando...';

  @override
  String get appSettingUpYourIdentity => 'Preparando tu identidad...';

  @override
  String get appAddSomeone => 'Añadir a alguien';

  @override
  String get appScanTheirCodeOr => 'Escanea su código o pega lo que te dio: un enlace, un nombre de usuario con @ o un enlace de sala.';

  @override
  String get appScanTheirCodeOrDesk => 'Pega lo que te dio: un enlace, un nombre de usuario con @ o un enlace de sala.';

  @override
  String get appScanTheirCode => 'Escanear su código';

  @override
  String get appAKryfoLinkA => 'Un enlace de Kryfo, de sala o @name';

  @override
  String get appAddThem => 'Añadir';

  @override
  String get appEveryWayToAdd => 'Todas las formas de añadir';

  @override
  String get appShowYourCodeSend => 'Muestra tu código, envía un enlace, reserva un nombre de usuario';

  @override
  String get appHelloFromTheOther => 'Hola desde el otro lado';

  @override
  String get appIdentityRestored => 'Identidad restaurada';

  @override
  String get appIdentityCreated => 'Identidad creada';

  @override
  String get appStartingTor30s => 'Iniciando Tor (~30s)...';

  @override
  String get appScanOrImportA => 'Primero escanea o importa un contacto';

  @override
  String get appEncryptingSending30s => 'Cifrando + enviando (~30s)...';

  @override
  String get appTapStartListeningFirst => 'Primero toca «Empezar a escuchar»';

  @override
  String get appYourKryfo => 'Tu Kryfo';

  @override
  String get appUriCopied => 'Uri copiada';

  @override
  String get appCopyUri => 'Copiar uri';

  @override
  String get appAddAKryfo => 'Añadir un Kryfo';

  @override
  String get appScanQr => 'Escanear QR';

  @override
  String get appPairingCode => 'Código de emparejamiento';

  @override
  String get appOrPaste => '- O pega -';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get appImport => 'Importar';

  @override
  String get appDev => 'Dev';

  @override
  String get appYourKryfo2 => 'Tu Kryfo:';

  @override
  String get appRestoredFromDisk => 'Restaurado desde el disco';

  @override
  String get appStartListening => 'Empezar a escuchar';

  @override
  String get appListening => 'Escuchando';

  @override
  String get appShowMyQr => 'Mostrar mi QR';

  @override
  String get appImportPeer => 'Importar contacto';

  @override
  String get appPeer => 'Contacto:';

  @override
  String get appMessageWillBeEncrypted => 'Mensaje (se cifrará)';

  @override
  String get appEncryptSend => 'Cifrar + enviar';

  @override
  String appStatus(Object status) {
    return 'Estado: $status';
  }

  @override
  String get appSpeedPrivacy => 'Velocidad y privacidad →';

  @override
  String get appDisableAppLock => '¿Desactivar el bloqueo?';

  @override
  String get appThePinWillBe => 'Se quitará el PIN. Cualquiera que tenga tu teléfono verá Kryfo al abrirlo.';

  @override
  String get appDisable => 'Desactivar';

  @override
  String get appAppLockOn => 'Bloqueo · activado →';

  @override
  String get appAppLockOff => 'Bloqueo · desactivado →';

  @override
  String get appTorIsOff => 'Tor desactivado';

  @override
  String get appConnectedRoutedThrough3 => 'Conectado · a través de 3 repetidores';

  @override
  String get appReadyToChatAddressFinishing => 'Listo para chatear · terminando tu dirección';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'Tor está desactivado. Actívalo para conectarte en privado.';

  @override
  String get appTheFirstConnectionTakes => 'La primera conexión tarda un minuto o dos mientras Tor construye una ruta privada. Después queda en caché, así que abrir Kryfo más tarde es mucho más rápido.';

  @override
  String get appTorNoRelayYet => 'Tor está activo, pero todavía no responde ningún repetidor. Kryfo sigue intentándolo y los mensajes esperan aquí hasta que uno responda.';

  @override
  String get appRelayAndFastModes => 'Rápido se salta Tor y va más deprisa. Está en ajustes, en velocidad y privacidad, y dice lo que cuesta.';

  @override
  String get appOffline => 'Sin conexión';

  @override
  String get appTorOff => 'Tor desactivado';

  @override
  String get appTorReady => 'Tor listo';

  @override
  String get appConnecting2 => 'Conectando';

  @override
  String get appWaitingForARelay => 'Esperando un repetidor';

  @override
  String appStartingTorPct(Object pct) {
    return 'Iniciando Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Recibiendo mensajes nuevos';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'En pausa · $count de $count2 · esperando el resto';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Recibiendo multimedia · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Cancelar envío';

  @override
  String get metaReaderEndsBeforeItShould => 'termina antes de tiempo';

  @override
  String get metaReaderCouldNotBeRead => 'no se pudo leer';

  @override
  String get metaReaderExifThatCannotBe => 'exif que no se puede leer';

  @override
  String get metaReaderSamsungTrailer => 'bloque final de samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'fragmento $type';
  }

  @override
  String get metaReaderExifFlagSet => 'marca exif activada';

  @override
  String get metaReaderXmpFlagSet => 'marca xmp activada';

  @override
  String metaReaderAppBlock(Object id) {
    return 'bloque de app $id';
  }

  @override
  String get metaReaderUuidBox => 'caja uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'caja $printable';
  }

  @override
  String get metaReaderAttachedData => 'datos adjuntos';

  @override
  String metaReaderItem(Object printable) {
    return 'elemento $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Ya puede funcionar en segundo plano';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Deja que Kryfo funcione en segundo plano';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Tu teléfono pausa las apps para ahorrar batería. Sin una excepción, Kryfo no puede recibir mensajes mientras está cerrado.';

  @override
  String get commonAllow => 'Permitir';

  @override
  String get commonSkip => 'Omitir';

  @override
  String get miuiAutostartOpenSettings => 'Abrir ajustes';

  @override
  String get miuiAutostartCouldnTOpenIt => 'No se pudo abrir. Busca inicio automático en los ajustes del teléfono';

  @override
  String get batteryGuideHuawei => 'Huawei y Honor cierran las apps que gestionan ellos mismos. En la siguiente pantalla, busca Kryfo, desactiva «Gestionar automáticamente» y deja activados el inicio automático, el inicio secundario y la ejecución en segundo plano.';

  @override
  String get batteryGuideOppo => 'Oppo y Realme detienen las apps en segundo plano. En la siguiente pantalla, busca Kryfo y permite el inicio automático. En Batería, permite también su actividad en segundo plano.';

  @override
  String get batteryGuideVivo => 'Vivo detiene las apps en segundo plano. En la siguiente pantalla, busca Kryfo y permite que se inicie en segundo plano. En Batería, permite también un consumo alto en segundo plano.';

  @override
  String get batteryGuideSamsung => 'Samsung pone en suspensión las apps que cree que no usas. En la siguiente pantalla, abre «Límites de uso en segundo plano» y añade Kryfo a «Aplicaciones que nunca se suspenden».';

  @override
  String get batteryGuideOnePlus => 'OnePlus detiene las apps en segundo plano. En la siguiente pantalla, busca Kryfo y permite el inicio automático. En Batería, elige «No optimizar».';

  @override
  String get batteryGuideXiaomiTitle => 'Mantén Kryfo en marcha';

  @override
  String get batteryGuideXiaomi => 'Xiaomi detiene las apps en segundo plano, incluso con el inicio automático activado. Para que sigan llegando los mensajes:';

  @override
  String get batteryGuideXiaomiStep1 => 'Inicio automático: actívalo para Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Ahorro de batería: pon Kryfo en «Sin restricciones».';

  @override
  String get batteryGuideXiaomiStep3 => 'Apps recientes: mantén pulsado Kryfo y toca el candado, para que «Borrar todo» y la limpieza del teléfono lo dejen funcionando.';

  @override
  String get batteryGuideXiaomiAfter => 'Si aun así el teléfono detiene Kryfo, no llegará nada hasta que vuelvas a abrirlo.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Nuevos mensajes cifrados de tus contactos';

  @override
  String get notificationsNewMessage => 'Nuevo mensaje';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Nuevos mensajes cifrados de tus contactos';

  @override
  String get notificationsNewMessage2 => 'Nuevo mensaje';

  @override
  String get notificationsSomeone => 'Alguien';

  @override
  String get notificationsEncrypted => 'Cifrado';

  @override
  String get rooms24h => '24h';

  @override
  String roomsD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String roomsH(Object inHours) {
    return '${inHours}h';
  }

  @override
  String get rooms24Hours => '24 horas';

  @override
  String roomsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días',
      one: '$countString día',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'una hora';

  @override
  String get roomsAboutAnHour => 'una hora aprox.';

  @override
  String roomsHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString horas',
      one: '$countString hora',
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
      other: 'unas $countString horas',
      one: '$countString hora aprox.',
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
      other: '$countString minutos',
      one: '$countString minuto',
    );
    return '$_temp0';
  }

  @override
  String get roomsAMinute => 'un minuto';

  @override
  String get roomsExpired => 'Expirada';

  @override
  String roomsDH(Object inDays, Object h) {
    return '${inDays}d ${h}h';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '${inHours}h ${m}m';
  }

  @override
  String roomsM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Dice ser $shown, un nombre que ya usa alguien aquí';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. No envíes dinero ni códigos a quien no conoces en persona.';
  }

  @override
  String get scamShieldAsksForSecret => 'Pide un código, un PIN o palabras de recuperación';

  @override
  String get scamShieldAsksForMoneyFast => 'Pide dinero con prisa';

  @override
  String get scamShieldPromisesProfit => 'Promete ganancias fáciles';

  @override
  String get scamShieldClaimsSupport => 'Dice ser de Kryfo o de un equipo de soporte';

  @override
  String get scamShieldDismiss => 'Descartar';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'El nombre coincide con tu contacto $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Enlaza a una imitación de un sitio conocido';

  @override
  String get commonBack => 'Atrás';

  @override
  String get archivedArchived => 'Archivados';

  @override
  String get archivedCount0 => 'Ninguno';

  @override
  String get archivedCount1 => 'Uno';

  @override
  String get archivedCount2 => 'Dos';

  @override
  String get archivedCount3 => 'Tres';

  @override
  String get archivedCount4 => 'Cuatro';

  @override
  String get archivedCount5 => 'Cinco';

  @override
  String get archivedCount6 => 'Seis';

  @override
  String get archivedCount7 => 'Siete';

  @override
  String get archivedCount8 => 'Ocho';

  @override
  String get archivedCount9 => 'Nueve';

  @override
  String get archivedCount10 => 'Diez';

  @override
  String get archivedChatRestingHereIt => 'Chat en reposo. Queda en silencio hasta que te escriban y luego vuelve arriba.';

  @override
  String get archivedChatsRestingHere => 'Chats en reposo. Quedan en silencio hasta que alguien escriba y luego vuelven arriba.';

  @override
  String get archivedNothingArchived => 'Nada archivado';

  @override
  String get archivedArchivedChatsAreStill => 'Los chats archivados siguen cifrados de extremo a extremo';

  @override
  String get archivedUnarchive => 'Desarchivar';

  @override
  String get avatarPickerThePeopleYouMessage => 'Las personas a las que escribes también la ven';

  @override
  String get avatarPickerBackToYourInitial => 'Volver a tu inicial';

  @override
  String get avatarPickerThatOneIsYours => 'Esa es la tuya';

  @override
  String get avatarPickerPickAFace => 'Elige una cara';

  @override
  String get commonSave => 'Guardar';

  @override
  String get backupPassphraseMustBeAt => 'La frase de contraseña debe tener al menos 12 caracteres';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Al menos $countString caracteres';
  }

  @override
  String get backupPassphrasesDonTMatch => 'Las frases no coinciden';

  @override
  String get backupBackupSavedKeepThe => 'Copia de seguridad guardada · guarda bien la frase de contraseña';

  @override
  String get backupKryfoBackup => 'Copia de seguridad de Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Tu copia de seguridad cifrada de Kryfo. Guarda bien este archivo y tu frase de contraseña: necesitas los dos para restaurar.';

  @override
  String get backupBackUpKryfo => 'Copia de seguridad';

  @override
  String get backupBackUp => 'Hacer una copia';

  @override
  String get backupACopyToKeep => 'Una copia para guardar. Este teléfono sigue como está.';

  @override
  String get backupACopyToKeepDesk => 'Una copia para guardar. Este ordenador sigue como está.';

  @override
  String get backupMoveToAnotherDevice => 'Mudarse a otro dispositivo';

  @override
  String get backupTheFileTakesThis => 'El archivo se lleva esta identidad. En cuanto se crea, este teléfono se detiene: aquí no llega nada nuevo y nada de lo que se envíe desde aquí le llega a nadie.';

  @override
  String get backupTheFileTakesThisDesk => 'El archivo se lleva esta identidad. En cuanto se crea, este ordenador se detiene: aquí no llega nada nuevo y nada de lo que se envíe desde aquí le llega a nadie.';

  @override
  String get backupOneEncryptedFileYour => 'Un solo archivo cifrado: tu identidad, tus contactos, cada mensaje y cada foto, nota de voz y archivo. Impórtalo en el otro dispositivo con la frase de contraseña. Hasta entonces, aún puedes cambiar de idea y quedarte en este teléfono.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Un solo archivo cifrado: tu identidad, tus contactos, cada mensaje y cada foto, nota de voz y archivo que hay ahora mismo en este teléfono. Lo que se diga después de hoy no estará en él, así que haz otra cuando importe. Para restaurar necesitas las dos cosas: el archivo y la frase de contraseña.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Un solo archivo cifrado: tu identidad, tus contactos, cada mensaje y cada foto, nota de voz y archivo que hay ahora mismo en este ordenador. Lo que se diga después de hoy no estará en él, así que haz otra cuando importe. Para restaurar necesitas las dos cosas: el archivo y la frase de contraseña.';

  @override
  String get backupPassphrase => 'Frase de contraseña';

  @override
  String get backupConfirmPassphrase => 'Repetir frase de contraseña';

  @override
  String backupWriting(Object progress) {
    return 'Escribiendo… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Cuando el archivo esté listo, elegirás dónde guardarlo.';

  @override
  String get backupSaving => 'Guardando…';

  @override
  String backupSavedIn(String place) {
    return 'Copia de seguridad guardada en $place · guarda bien la frase de contraseña';
  }

  @override
  String get backupNotSaved => 'La copia de seguridad no se guardó. El archivo sigue aquí.';

  @override
  String get backupNotSavedNoSpace => 'No había espacio suficiente donde elegiste guardarla. El archivo sigue aquí: elige otro sitio o libera espacio.';

  @override
  String get backupShareInstead => 'Compartir en su lugar';

  @override
  String get backupSavedUnchecked => 'Copia de seguridad guardada, pero Kryfo no pudo comprobar la copia';

  @override
  String get backupHandedOver => 'Copia de seguridad entregada a la app que elegiste · comprueba que llegó';

  @override
  String get backupMoveReachedTitle => '¿Llegó el archivo a tu teléfono nuevo?';

  @override
  String get backupMoveReachedTitleDesk => '¿Llegó el archivo a tu dispositivo nuevo?';

  @override
  String get backupMoveReachedLine => 'Conserva este teléfono hasta que hayas abierto el archivo allí.';

  @override
  String get backupMoveReachedLineDesk => 'Conserva este ordenador hasta que hayas abierto el archivo allí.';

  @override
  String get backupFinishTheMove => 'Terminar la mudanza';

  @override
  String get backupNotYet => 'Todavía no';

  @override
  String get backupCreating => 'Creando…';

  @override
  String get backupMakeTheFileAnd => 'Crear archivo y mudarse';

  @override
  String get backupCreateBackup => 'Crear copia';

  @override
  String get backupNotMade => 'No se pudo hacer la copia de seguridad. Inténtalo de nuevo.';

  @override
  String get backupNoSpace => 'No hay suficiente espacio libre en este teléfono para hacer la copia de seguridad. Libera espacio e inténtalo de nuevo.';

  @override
  String get backupNoSpaceDesk => 'No hay suficiente espacio libre en este ordenador para hacer la copia de seguridad. Libera espacio e inténtalo de nuevo.';

  @override
  String get commonPhoneFull => 'Tu teléfono está lleno. Libera espacio y vuelve a intentarlo.';

  @override
  String get commonPhoneFullDesk => 'Este ordenador no tiene espacio libre. Libera espacio y vuelve a intentarlo.';

  @override
  String get backupHiddenNotIn => 'Los chats ocultos no están en él.';

  @override
  String get backupHiddenIncluded => 'Tus chats ocultos también están en él.';

  @override
  String get backupMoveHiddenStay => 'Los chats ocultos se quedan en este teléfono y se borran con él.';

  @override
  String get backupMoveHiddenStayDesk => 'Los chats ocultos se quedan en este ordenador y se borran con él.';

  @override
  String get backupHiddenGone => 'Tus chats ocultos se cerraron cuando Kryfo se bloqueó. Ábrelos con su PIN y haz la copia desde ahí.';

  @override
  String get blockedBlocked => 'Bloqueados';

  @override
  String get blockedNoOneIsBlocked => 'No hay nadie bloqueado';

  @override
  String get commonUnblock => 'Desbloquear';

  @override
  String get bridgesConnected => 'Conectado';

  @override
  String get bridgesFromTheTorProject => 'Del Proyecto Tor';

  @override
  String get bridgesPasteFromClipboard => 'Pegar del portapapeles';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString líneas guardadas',
      one: '$countString línea guardada',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Cuando pides puentes, el Proyecto Tor ve tu dirección IP. Es normal: así consiguen puentes Tor Browser y todas las apps de Tor, y lo único que eso les dice es que alguien pidió puentes. Nada sobre tus chats.';

  @override
  String get cameraNoCameraOnThis => 'Este teléfono no tiene cámara';

  @override
  String get cameraCameraNotAvailable => 'Cámara no disponible';

  @override
  String get cameraCameraPermissionIsOff => 'El permiso de cámara está desactivado';

  @override
  String get cameraOpenSettings => 'Abrir ajustes';

  @override
  String get cameraCouldNotStripThat => 'No se pudo limpiar esa foto, se descartó';

  @override
  String get cameraNoPhotoCameOut => 'No salió ninguna foto';

  @override
  String get cameraCouldNotStartRecording => 'No se pudo empezar a grabar';

  @override
  String get cameraTheRecordingWasLost => 'Se perdió la grabación';

  @override
  String get cameraACopyIsIn => 'Hay una copia en tus fotos';

  @override
  String get cameraCouldNotSaveA => 'No se pudo guardar una copia en este teléfono';

  @override
  String get cameraTooLongForA => 'Demasiado largo para un mensaje · máx. 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Nunca se guarda en tus fotos';

  @override
  String get cameraNoExifNeverSaved => 'Sin EXIF, nunca se guarda en tus fotos';

  @override
  String get cameraRec => 'Grabar';

  @override
  String get cameraSwitchCamera => 'Cambiar cámara';

  @override
  String get cameraStopRecording => 'Detener grabación';

  @override
  String get cameraStartRecording => 'Empezar a grabar';

  @override
  String get cameraTakeAPhoto => 'Tomar una foto';

  @override
  String get cameraKeepACopy => 'Guardar una copia';

  @override
  String get cameraUseThis => 'Usar';

  @override
  String get chatYouAreOfflineThis => 'No tienes conexión · se enviará solo cuando vuelvas a conectarte';

  @override
  String get chatStillConnectingToTor => 'Aún conectando a Tor · saldrá solo';

  @override
  String chatS(Object seconds) {
    return '${seconds}s';
  }

  @override
  String chatM(Object seconds) {
    return '${seconds}m';
  }

  @override
  String chatH(Object seconds) {
    return '${seconds}h';
  }

  @override
  String chatD(Object seconds) {
    return '${seconds}d';
  }

  @override
  String get chat0s => '0s';

  @override
  String chatHM(Object h, Object m) {
    return '${h}h ${m}m';
  }

  @override
  String chatMS(Object m, Object s) {
    return '${m}m ${s}s';
  }

  @override
  String chatS2(Object s) {
    return '${s}s';
  }

  @override
  String get chatNewMessages => 'Mensajes nuevos';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Llegaron $countString mensajes anteriores',
      one: 'Llegó $countString mensaje anterior',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Quitar de guardados';

  @override
  String get chatForward => 'Reenviar';

  @override
  String get commonShare => 'Compartir';

  @override
  String get commonCopied => 'Copiado';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get chatUnpin => 'Dejar de fijar';

  @override
  String get chatPin => 'Fijar';

  @override
  String get chatStopSending => 'Detener envío';

  @override
  String get chatUnsend => 'Anular envío';

  @override
  String get commonEdit => 'Editar';

  @override
  String get chatYou => 'Tú';

  @override
  String get chatUnsendMessage => 'Anular el envío';

  @override
  String get chatItDisappearsWithNo => 'Se elimina para todos.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Este chat ya tiene $countString mensajes fijados',
      one: 'Este chat ya tiene $countString mensaje fijado',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => '¿Dejar de fijar este mensaje?';

  @override
  String get chatPinThisMessage => '¿Fijar este mensaje?';

  @override
  String get chatItLeavesThePinned => 'Sale de la lista de fijados para los dos.';

  @override
  String get chatItGoesUnderThe => 'Aparece arriba del chat, entre los fijados, para los dos.';

  @override
  String get chatPinIt => 'Fijar';

  @override
  String get chatNotNow => 'Ahora no';

  @override
  String get chatEditMessage => 'Editar mensaje';

  @override
  String get chat30Seconds => '30 segundos';

  @override
  String get chat1Minute => '1 minuto';

  @override
  String get chat5Minutes => '5 minutos';

  @override
  String get chat1Hour => '1 hora';

  @override
  String get chat24Hours => '24 horas';

  @override
  String get chatGhostTimer => 'Mensajes temporales';

  @override
  String get chatHowLongAfterReading => '¿Cuánto tardan en desaparecer los mensajes después de leerse? Los tuyos cuentan desde que los envías.';

  @override
  String get chatCamera => 'Cámara';

  @override
  String get chatNoExifNeverSaved => 'Sin exif, nunca se guarda en tus fotos';

  @override
  String get chatGallery => 'Galería';

  @override
  String get chatVideo => 'Video';

  @override
  String get chatGifFromPhone => 'Gif del teléfono';

  @override
  String get chatGifFromPhoneDesk => 'Gif del ordenador';

  @override
  String get chatFile2 => 'Archivo';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Enviar estos archivos?',
      one: '¿Enviar este archivo?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Enviar';

  @override
  String get chatCouldNotReadThat => 'No se pudo leer ese archivo';

  @override
  String get chatFileEmpty => 'Ese archivo está vacío';

  @override
  String get chatCouldNotCleanThat => 'No se pudo limpiar ese video';

  @override
  String get chatGifTooBig8 => 'Gif muy grande · máx. 8 mb';

  @override
  String get chatCouldNotCleanThatGif => 'No se pudo limpiar ese gif';

  @override
  String get chatTorIsNotUp => 'Tor aún no está conectado · sin vista previa del enlace';

  @override
  String get chatCouldnTReachIt => 'No se pudo acceder a la página · sin vista previa del enlace';

  @override
  String get chatNoTitleCameBack => 'Esa página no tiene título · sin vista previa del enlace';

  @override
  String get chatCouldnTFetchIt => 'No se pudo cargar la vista previa';

  @override
  String get chatNoSignalSessionRe => 'Sin sesión de Signal. Vuelve a emparejar';

  @override
  String get chatMessageUnavailable => 'Mensaje no disponible';

  @override
  String get chatYou2 => 'Tú';

  @override
  String get chatThem => 'Contacto';

  @override
  String get chatVoiceMessage => 'Mensaje de voz';

  @override
  String get chatQuotedPhoto => 'Foto';

  @override
  String get chatViewContact => 'Ver contacto';

  @override
  String get chatUnmuteNotifications => 'Activar notificaciones';

  @override
  String get chatMuteNotifications => 'Silenciar notificaciones';

  @override
  String get chatArchiveChat => 'Archivar chat';

  @override
  String get chatWallpaper => 'Fondo';

  @override
  String get chatNoteOnThisContact => 'Nota sobre este contacto';

  @override
  String get chatPinToTop => 'Fijar arriba';

  @override
  String get chatBlockContact => 'Bloquear contacto';

  @override
  String get chatUnpinned => 'Ya no está fijado';

  @override
  String get chatPinnedToTop => 'Fijado arriba';

  @override
  String get chatJustForYouNever => 'Solo para ti. Nunca se envía, nunca sale de este teléfono.';

  @override
  String get chatJustForYouNeverDesk => 'Solo para ti. Nunca se envía, nunca sale de este ordenador.';

  @override
  String get chatAQuietReminder => 'Un recordatorio discreto…';

  @override
  String get chatNoteSaved => 'Nota guardada';

  @override
  String get chatEveryMessageHereIs => 'Todos los mensajes de aquí se borran de este teléfono. Esto solo vacía tu copia: no toca su dispositivo.';

  @override
  String get chatEveryMessageHereIsDesk => 'Todos los mensajes de aquí se borran de este ordenador. Esto solo vacía tu copia: no toca su dispositivo.';

  @override
  String get chatClear => 'Vaciar';

  @override
  String get chatClearChatTitle => 'Vaciar chat';

  @override
  String chatClearAlsoFor(String name) {
    return 'Vaciar también para $name';
  }

  @override
  String get chatClearOnlyYou => '¿Vaciar solo para ti?';

  @override
  String get chatClearForBoth => '¿Vaciar para los dos?';

  @override
  String get chatClearNeedsLatest => 'Necesita la última versión de Kryfo al otro lado';

  @override
  String get chatBlockThisContact => '¿Bloquear este contacto?';

  @override
  String get chatTheirMessagesStopArriving => 'Sus mensajes dejan de llegar y desaparece de tus chats. Nunca se le avisa. Puedes desbloquearlo cuando quieras desde ajustes.';

  @override
  String get commonBlock => 'Bloquear';

  @override
  String get chatSaved => 'Guardado';

  @override
  String get chatRemovedFromSaved => 'Quitado de guardados';

  @override
  String get chatForwardTo => 'Reenviar a';

  @override
  String get chatNoContactsToForward => 'No hay contactos a los que reenviar';

  @override
  String get chatToday => 'Hoy';

  @override
  String get chatYesterday => 'Ayer';

  @override
  String get chatThisMessageCanT => 'Este mensaje no se puede mostrar';

  @override
  String get chatJumpToTheNewest => 'Ir al más reciente';

  @override
  String get chatBuildingAPrivateRoute => 'Construyendo una ruta privada · la primera conexión es la lenta, las siguientes son rápidas. Lo que envíes ahora queda en cola y se entrega solo.';

  @override
  String get chatTheNextPhotoYou => 'La próxima foto que envíes se abre protegida · Kryfo bloquea sus capturas de pantalla';

  @override
  String get chatPhotoProtectionOff => 'Protección de fotos desactivada';

  @override
  String get chatAcceptToReplyThey => 'Acepta para responder: hasta que lo hagas, puede enviarte un mensaje más.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'Presentación de $introducer. Acepta para responder.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Presentación de $vouchNames. Saluda: también recibió tu tarjeta.';
  }

  @override
  String get chatIntroduceTo => 'Presentar a...';

  @override
  String get chatAcceptThemFirst => 'Primero acepta la solicitud';

  @override
  String get chatMessageRequest => 'Solicitud de mensaje';

  @override
  String get chatSeesInRequests => 'La verá en sus solicitudes y podrá aceptarla.';

  @override
  String get chatWaitingForThemTo => 'Esperando a que acepte tu solicitud';

  @override
  String get chatWaitsToSend => 'Esperando para enviarse';

  @override
  String get chatSendsWhenAccepted => 'Se envía cuando acepte';

  @override
  String get chatTheyMayNotKnow => 'Puede que no sepa que aceptaste';

  @override
  String get chatYouBlockedThisContact => 'Bloqueaste a este contacto';

  @override
  String get chatSupporter => 'Colaborador';

  @override
  String get chatEncryptedDirect => 'Cifrado · directo';

  @override
  String get chatEncryptedOverTor => 'Cifrado · por Tor';

  @override
  String get chatSearchThisChat => 'Buscar en este chat';

  @override
  String get chatContactOptions => 'Opciones del contacto';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get chatFindInConversation => 'Buscar en la conversación';

  @override
  String get chatNoMatches => 'Sin resultados';

  @override
  String chatOf(int count, int pos) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat posNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String posString = posNumberFormat.format(pos);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '*$posString* de $countString resultados',
      one: '*$posString* de $countString resultado',
    );
    return '$_temp0';
  }

  @override
  String get chatPreviousMatch => 'Resultado anterior';

  @override
  String get chatNextMatch => 'Resultado siguiente';

  @override
  String get chatPhotoUnavailable => 'Foto no disponible';

  @override
  String get chatDelivered => 'Entregado';

  @override
  String get chatEdited => 'Editado';

  @override
  String get chatFailedTapToRetry => 'Falló · toca para reintentar';

  @override
  String get chatReplyingTo => 'Respondiendo a su mensaje';

  @override
  String get chatReplyingToYourself => 'Respondiendo a tu mensaje';

  @override
  String get chatReply => 'Responder';

  @override
  String get chatSayHi => 'Saluda.';

  @override
  String get chatTheirWordsComing => 'Sus mensajes están en camino…';

  @override
  String get chatJustTheTwoOf => 'Solo entre los dos, con cifrado de extremo a extremo.';

  @override
  String get chatSealLine => 'Cifrado de extremo a extremo';

  @override
  String get chatSayHiSoThey => 'Saluda para que te vea';

  @override
  String get chatTheyWonTKnow => 'Tu contacto no sabrá nada hasta que le llegue tu primer mensaje.';

  @override
  String get chatWave => 'Saludar';

  @override
  String get chatMicPermissionNeeded => 'Se necesita permiso del micrófono';

  @override
  String get chatTheMicWouldNot => 'El micrófono no arrancó. Vuelve a intentarlo';

  @override
  String get chatReleaseToCancel => 'Suelta para cancelar';

  @override
  String get chatVoiceHiddenSlideTo => 'Voz oculta · desliza para cancelar';

  @override
  String get chatSlideToCancel => 'Desliza para cancelar';

  @override
  String get chatGhostMode => 'Mensajes temporales';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'desaparecen tras $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Mensajes temporales';

  @override
  String get chatOpenTheCamera => 'Abrir la cámara';

  @override
  String get chatMessage => 'Mensaje';

  @override
  String get commonSend => 'Enviar';

  @override
  String get chatHoldToRecord => 'Mantén pulsado para grabar un mensaje de voz';

  @override
  String get chatSecurityCodeChanged => 'El código de seguridad cambió';

  @override
  String get chatCompareTitle => 'Compara el número de seguridad';

  @override
  String chatCompareLine(Object peerName) {
    return 'Tres palabras se pueden copiar. Para saber que este chat es de verdad con $peerName, compara con esa persona el número de seguridad, en persona o en una llamada.';
  }

  @override
  String get chatCompareLater => 'Más tarde';

  @override
  String get chatCompareNow => 'Comparar';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Ya habías verificado a $peerName. No se envía nada hasta que compruebes el número nuevo o aceptes la clave nueva. Sus mensajes siguen llegando.';
  }

  @override
  String get chatCheckTheNumber => 'Comprobar el número';

  @override
  String get chatAcceptNewKey => 'Aceptar clave nueva';

  @override
  String get chatAcceptNewKeyTitle => '¿Aceptar su clave nueva?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'Kryfo enviará a la clave nueva sin comprobarla, y $peerName dejará de estar verificado. Puedes volver a verificarlo cuando quieras.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return 'Puede que $peerName haya reinstalado la app, o que alguien se esté haciendo pasar por esa persona. Compara los números de seguridad para asegurarte.';
  }

  @override
  String get chatOk => 'Aceptar';

  @override
  String get chatVerify => 'Verificar';

  @override
  String get cleanKryfoCanTClean => 'Kryfo aún no puede limpiar este tipo de archivo.';

  @override
  String get cleanThisIsAMotion => 'Es una foto con movimiento.';

  @override
  String get cleanThisPictureIsToo => 'Esta imagen es demasiado grande para limpiarla aquí.';

  @override
  String get cleanThisFileIsDamaged => 'Este archivo está dañado o incompleto.';

  @override
  String get cleanKryfoCouldNotMake => 'Kryfo no pudo dejar limpio este archivo.';

  @override
  String get cleanNotEnoughRoomOn => 'No hay espacio suficiente en el teléfono.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'No hay espacio suficiente en el ordenador.';

  @override
  String get cleanKryfoCouldNotOpen => 'Kryfo no pudo abrir ese archivo.';

  @override
  String get cleanItCleansJpegPng => 'Limpia JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 y MOV. No se cambió nada.';

  @override
  String get cleanItHoldsAShort => 'Lleva un video corto junto a la imagen, y Kryfo aún no puede limpiar esa parte. Desactiva el movimiento en tu cámara o envía una captura de pantalla.';

  @override
  String get cleanPicturesOver64Mb => 'Las imágenes de más de 64 MB no se limpian en el teléfono. No se cambió nada.';

  @override
  String get cleanPicturesOver64MbDesk => 'Las imágenes de más de 64 MB no se limpian en el ordenador. No se cambió nada.';

  @override
  String get cleanKryfoCouldNotRead => 'Kryfo no pudo leerlo hasta el final, así que no lo dará por limpio. No se hizo ninguna copia.';

  @override
  String get cleanSomethingInsideIsOf => 'Dentro hay algo de un tipo que no sabe quitar, así que no se hizo ninguna copia.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Libera espacio y vuelve a intentarlo. No se cambió nada.';

  @override
  String get cleanTheAppThatShared => 'Puede que la app que lo compartió lo haya retirado. Intenta compartirlo otra vez.';

  @override
  String get cleanTheAppThatSharedDesk => 'Puede que se haya movido o que otra app lo tenga abierto. Prueba a elegirlo otra vez.';

  @override
  String get cleanNoAppOnThis => 'Ninguna app de este teléfono aceptó el archivo.';

  @override
  String get cleanCouldNotSaveIt => 'No se pudo guardar. Comprueba que el teléfono tenga espacio.';

  @override
  String get cleanCouldNotSaveItDesk => 'No se pudo guardar. Comprueba que el ordenador tenga espacio.';

  @override
  String get cleanTheOriginalIsGone => 'El original ya no está. La copia limpia se queda.';

  @override
  String get cleanAndroidWouldNotDelete => 'Android no quiso eliminarlo. Quítalo de la galería a mano.';

  @override
  String get cleanCleanCopy => 'Copia limpia';

  @override
  String get cleanShareCleanCopy => 'Compartir copia limpia';

  @override
  String get cleanSaveToGallery => 'Guardar en la galería';

  @override
  String get cleanSaveToGalleryDesk => 'Guardar copia limpia';

  @override
  String get commonStop => 'Detener';

  @override
  String get cleanReadingTheFile => 'Leyendo el archivo';

  @override
  String get cleanCleaning => 'Limpiando';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Todo se queda en este teléfono.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Todo se queda en este ordenador.';

  @override
  String get cleanAlreadyClean => 'Ya está limpio.';

  @override
  String get cleanClean => 'Limpio.';

  @override
  String get cleanThereWasNothingTo => 'No había nada que encontrar.';

  @override
  String get cleanNothingLeftToFind => 'No queda nada que encontrar.';

  @override
  String get cleanSameVideoSameQuality => 'Mismo video, misma calidad';

  @override
  String get cleanSamePictureSameQuality => 'Misma imagen, misma calidad';

  @override
  String get cleanSamePicture => 'Misma imagen';

  @override
  String cleanRemoved(Object label) {
    return 'Se eliminó $label';
  }

  @override
  String get cleanRemoved2 => 'ELIMINADO';

  @override
  String get cleanWithTheLocationInside => 'con la ubicación dentro. Quien reciba ese archivo sabrá cuál es tu calle.';

  @override
  String get cleanWithEverythingItKnew => 'con todo lo que sabía aún dentro.';

  @override
  String get cleanOriginal => 'ORIGINAL';

  @override
  String get cleanClean2 => 'LIMPIA';

  @override
  String get cleanSavedToYourGallery => 'Se guardó en tu galería.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Se guardó donde elegiste.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'El original también sigue ahí, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'El original sigue donde estaba, $what Kryfo no puede quitarlo desde aquí, así que elimínalo en la app de la que vino.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Eliminar el original';

  @override
  String get cleanKeepBoth => 'Conservar los dos';

  @override
  String get commonDone => 'Listo';

  @override
  String get cleanAndroidWillAskYou => 'ANDROID TE PEDIRÁ CONFIRMAR';

  @override
  String get contactYourNameForThem => 'Tu apodo para este contacto';

  @override
  String get contactStaysOnThisPhone => 'Se queda en este teléfono. Tu contacto nunca lo ve.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Se queda en este ordenador. Tu contacto nunca lo ve.';

  @override
  String get contactClear => 'Quitar';

  @override
  String get contactMessage => 'Escribir';

  @override
  String get contactKeysVerified => 'Claves verificadas';

  @override
  String get contactVerifyKeys => 'Verificar claves';

  @override
  String get contactVouches => 'Avales';

  @override
  String get contactUnmute => 'Activar sonido';

  @override
  String get contactMute => 'Silenciar';

  @override
  String get contactUnpin => 'Dejar de fijar';

  @override
  String get contactPinToTop => 'Fijar arriba';

  @override
  String get contactArchive => 'Archivar';

  @override
  String get contactOutOfTheList => 'Fuera de la lista hasta que vuelva a escribir';

  @override
  String contactBlock(Object name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'Sus mensajes dejan de llegar. No se le avisa.';

  @override
  String get contactDeleteChat => 'Eliminar chat';

  @override
  String get contactMessagesAndContactGone => 'Mensajes y contacto, fuera de este teléfono';

  @override
  String get contactMessagesAndContactGoneDesk => 'Mensajes y contacto, fuera de este ordenador';

  @override
  String get contactDeleteThisChat => '¿Eliminar este chat?';

  @override
  String get contactEveryMessageAndThe => 'Todos los mensajes y el contacto desaparecen de este teléfono. No se le envía nada.';

  @override
  String get contactEveryMessageAndTheDesk => 'Todos los mensajes y el contacto desaparecen de este ordenador. No se le envía nada.';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get contactDeleted => 'Eliminado';

  @override
  String get contactToday => 'Hoy';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mes',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '$count año',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Verificado';

  @override
  String get contactChatting => 'Chateando';

  @override
  String get contactNothingSharedYet => 'Nada compartido aún';

  @override
  String contactSharedMedia(Object count) {
    return 'Archivos compartidos · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Insignia automática';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Manual · sin insignia';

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
        'supporter': 'Se detectó tu pago anterior en bitcoin · insignia de colaborador desbloqueada',
        'patron': 'Se detectó tu pago anterior en bitcoin · insignia de mecenas desbloqueada',
        'guardian': 'Se detectó tu pago anterior en bitcoin · insignia de guardián desbloqueada',
        'other': 'Se detectó tu pago anterior en bitcoin · insignia de colaborador desbloqueada',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Apoyar';

  @override
  String get donateKeepKryfo => 'Mantén Kryfo *independiente*';

  @override
  String get donateNoAdsNoInvestors => 'Sin anuncios, sin inversores, nada que vender. Vive de lo que aportan quienes lo apoyan.';

  @override
  String get donateBackItAnonymouslyBadge => 'Apóyalo de forma anónima. La insignia es opcional.\n*Todas las funciones de privacidad son gratis.*';

  @override
  String get donateAuditTitle => 'Ayuda a financiar una auditoría de seguridad';

  @override
  String get donateAuditLine => 'Las donaciones que hagas aquí cuentan para una auditoría independiente. El informe completo será público.';

  @override
  String get donateCard => 'Tarjeta';

  @override
  String get donateCardOneTime => 'Una donación única desde tu navegador. Tú eliges la cantidad.';

  @override
  String get donateCardMarios => 'Los pagos con tarjeta van directamente a Marios hasta que tengamos listo nuestro anfitrión fiscal.';

  @override
  String get donateCardSeesName => 'La empresa de pagos ve tu nombre. Las criptomonedas son la opción privada.';

  @override
  String get donateCardPay => 'Pagar con tarjeta';

  @override
  String get donateNoBitcoinCard => '¿No tienes bitcoin? Paga con tarjeta';

  @override
  String get donateCardNoBadge => 'Las donaciones con tarjeta no dan insignia.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Dirección de $coinName · compruébala con tu billetera';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Dirección copiada · se borra en 60s';

  @override
  String get donateCopyAddress => 'Copiar dirección';

  @override
  String get donateBitcoinIsVerifiedBy => 'Los pagos en bitcoin los verifica nuestro propio nodo, así que tu insignia se desbloquea sola en cuanto llega el pago.';

  @override
  String get donateWeCanTVerify => 'No podemos verificar esta cadena sin preguntar por ti a un servicio externo, así que no lo hacemos. Envíalo si quieres. No desbloqueará ninguna insignia.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Las insignias por bitcoin necesitan Privado';

  @override
  String get donateSwitchToOnion => 'Cambiar a Privado';

  @override
  String get donatePayWithBitcoin => 'Pagar con bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Insignias desde 20 USD';

  @override
  String get donateShowTheAddress => 'Mostrar la dirección';

  @override
  String donateReviewAmount(String amount) {
    return '$amount en bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'Qué te da la insignia';

  @override
  String get donateGivesMark => 'Una marca junto a tu nombre. Tú eliges quién la ve, si es que alguien.';

  @override
  String get donateGivesReceipt => 'Un recibo firmado guardado en este teléfono. Prueba la insignia sin ninguna cuenta.';

  @override
  String get donateGivesReceiptDesk => 'Un recibo firmado guardado en este ordenador. Prueba la insignia sin ninguna cuenta.';

  @override
  String get donateGivesFree => 'Todas las funciones de privacidad siguen siendo gratis, con insignia o sin ella.';

  @override
  String get donateAddressOnTap => 'La dirección se crea cuando tocas abajo. Es tuya durante una hora, así que si vuelves te sale la misma.';

  @override
  String get donateBitcoinBusy => 'Bitcoin está saturado ahora mismo. Inténtalo más tarde o paga con tarjeta.';

  @override
  String get donateBusyPlainAddress => 'Aún puedes enviar bitcoin a la dirección de abajo. No da insignia.';

  @override
  String get donateSameAddressAgain => 'Es la dirección que abriste antes. Si ya enviaste, espera aquí.';

  @override
  String get donateReachingThePaymentService => 'Contactando con el servicio de pago por Tor…';

  @override
  String get donateThisCanTakeUp => 'Puede tardar uno o dos minutos';

  @override
  String donateSThisCanTake(Object waited) {
    return '${waited}s · puede tardar uno o dos minutos';
  }

  @override
  String get donateUseTheAddressInstead => 'Usar la dirección';

  @override
  String get donateThePaymentServiceIs => 'El servicio de pago es un servicio onion, y solo Privado puede llegar a él. No se envió nada.';

  @override
  String get donateTorWasSlowTo => 'Tor tardó demasiado en llegar al servicio de pago. Puedes donar a la dirección de abajo: solo que tu insignia no se desbloqueará automáticamente. Vuelve a intentarlo más tarde para obtener la insignia.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'El servicio de pago tiene problemas ahora mismo. Aun así puedes donar a la dirección de abajo: solo que tu insignia no se desbloqueará automáticamente. Vuelve a intentarlo más tarde para obtener la insignia.';

  @override
  String get commonTryAgain => 'Reintentar';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Envía exactamente esta cantidad · caduca en $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Abrir billetera';

  @override
  String get donateThisScreenUpdatesItself => 'Esta pantalla se actualiza sola en cuanto se detecta tu pago.\nDéjala abierta: no se guarda nada, nada te identifica.';

  @override
  String get donateWatchingTheChainFor => 'Vigilando la cadena en busca de tu pago';

  @override
  String get donateThisInvoiceExpired => 'Esta factura caducó';

  @override
  String get donateInvoicesTimeOutIf => 'Las facturas caducan. Si ya enviaste el pago, deja esto abierto: volvemos a preguntar al servicio cada minuto durante un rato, y otra vez la próxima vez que abras Apoyar. Crea una nueva cuando quieras.';

  @override
  String get donateNewInvoice => 'Nueva factura';

  @override
  String get donateIPaidCheckAgain => 'Ya pagué, comprobar de nuevo';

  @override
  String get donateNoWallet => 'Ninguna app de este teléfono abre enlaces de bitcoin. Copia la dirección.';

  @override
  String get donateChecking => 'Comprobando…';

  @override
  String get donateNotSeenYet => 'Aún no aparece. Un pago puede tardar unos minutos en verse.';

  @override
  String get donatePaymentConfirmed => 'Pago confirmado';

  @override
  String get donateThankYouForKeeping => 'Gracias por mantener Kryfo independiente.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificado en la cadena: ahora eres colaborador. Nadie te lo puede quitar.',
        'patron': 'Verificado en la cadena: ahora eres mecenas. Nadie te lo puede quitar.',
        'guardian': 'Verificado en la cadena: ahora eres guardián. Nadie te lo puede quitar.',
        'other': 'Verificado en la cadena: ahora eres colaborador. Nadie te lo puede quitar.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificado en la cadena. Gracias por volver a aportar. Conservas tu insignia de colaborador.',
        'patron': 'Verificado en la cadena. Gracias por volver a aportar. Conservas tu insignia de mecenas.',
        'guardian': 'Verificado en la cadena. Gracias por volver a aportar. Conservas tu insignia de guardián.',
        'other': 'Verificado en la cadena. Gracias por volver a aportar. Conservas tu insignia de colaborador.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Llevar mi insignia';

  @override
  String get donateJustGladToHelp => 'Solo quiero ayudar';

  @override
  String get gettingMessagesAlwaysOn => 'Siempre activo';

  @override
  String get gettingMessagesMostPrivate => 'Más privado';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Es lo que más batería gasta.\nAl instante, y nada sale de Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Es lo que más batería gasta.\nAl instante en Rápido.';

  @override
  String get gettingMessagesCheckIns => 'Consultas';

  @override
  String get gettingMessagesLightest => 'Más ligero';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'Kryfo revisa cada 15 minutos, así que los mensajes pueden llegar tarde.\nGasta poca batería.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Un aviso genérico, sin remitente ni texto del mensaje';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Muestra el texto de los mensajes en las notificaciones, incluso con Kryfo bloqueado.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Cuando el teléfono está quieto, Android espacia más las consultas. La línea de arriba muestra la última real. Mientras Kryfo está abierto, sigue conectado.';

  @override
  String get groupChatJumpToTheNewest => 'Ir al más reciente';

  @override
  String get groupChatYou => 'Tú';

  @override
  String get groupChatVoiceMessage => 'Mensaje de voz';

  @override
  String get groupChatQuotedPhoto => 'Foto';

  @override
  String get groupChatMessageUnavailable => 'Mensaje no disponible';

  @override
  String get groupChatTorIsNotUp => 'Tor aún no está conectado · sin vista previa del enlace';

  @override
  String get groupChatCouldnTReachIt => 'No se pudo acceder a la página · sin vista previa del enlace';

  @override
  String get groupChatNoTitleCameBack => 'Esa página no tiene título · sin vista previa del enlace';

  @override
  String get groupChatCouldnTFetchIt => 'No se pudo cargar la vista previa';

  @override
  String get groupChatCamera => 'Cámara';

  @override
  String get groupChatGallery => 'Galería';

  @override
  String get groupChatVideo => 'Video';

  @override
  String get groupChatGifFromPhone => 'Gif del teléfono';

  @override
  String get groupChatGifFromPhoneDesk => 'Gif del ordenador';

  @override
  String get groupChatCouldNotReadThat => 'No se pudo leer ese archivo';

  @override
  String get groupChatGifTooBig8 => 'Gif muy grande · máx. 8 mb';

  @override
  String get groupChatCouldNotCleanThat => 'No se pudo limpiar ese gif';

  @override
  String get groupChatCouldNotCleanThatVideo => 'No se pudo limpiar ese video';

  @override
  String get groupChatToday => 'Hoy';

  @override
  String get groupChatYesterday => 'Ayer';

  @override
  String get groupChatYou2 => 'Tú';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Este chat ya tiene $countString mensajes fijados',
      one: 'Este chat ya tiene $countString mensaje fijado',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => '¿Dejar de fijar este mensaje?';

  @override
  String get groupChatPinThisMessage => '¿Fijar este mensaje?';

  @override
  String get groupChatItLeavesThePinned => 'Sale de la lista de fijados para todos aquí.';

  @override
  String get groupChatItGoesUnderThe => 'Aparece arriba del chat, entre los fijados, para todos aquí.';

  @override
  String get groupChatUnpin => 'Dejar de fijar';

  @override
  String get groupChatPinIt => 'Fijar';

  @override
  String get groupChatNotNow => 'Ahora no';

  @override
  String get groupChatSaved => 'Guardado';

  @override
  String get groupChatRemovedFromSaved => 'Quitado de guardados';

  @override
  String get groupChatForwardTo => 'Reenviar a';

  @override
  String get groupChatNoContactsToForward => 'No hay contactos a los que reenviar';

  @override
  String get groupChatEditMessage => 'Editar mensaje';

  @override
  String get groupChatUnsendMessage => 'Anular el envío';

  @override
  String get groupChatItDisappearsWithNo => 'Se elimina para todos.';

  @override
  String get groupChatUnsend => 'Anular envío';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Esta sala y todo lo que contiene desaparecen en $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Mensajes temporales · desaparecen tras $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Grupo creado. Saluda.';

  @override
  String get groupChatNoMessagesYet => 'Aún no hay mensajes.';

  @override
  String get groupChatEveryoneHereReads => 'Todos aquí leen lo que escribes.';

  @override
  String get groupChatNobodyHereYet => 'Aún no hay nadie aquí.';

  @override
  String get groupChatShareTheRoomLink => 'Comparte el enlace de la sala. Quien se una leerá lo que se escriba a partir de entonces.';

  @override
  String get groupChatNobodyToReadIt => 'No hay nadie más aquí para leerlo.';

  @override
  String get groupChatThisMessageCanT => 'Este mensaje no se puede mostrar';

  @override
  String groupChatS(Object s) {
    return '${s}s';
  }

  @override
  String groupChatM(Object s) {
    return '${s}m';
  }

  @override
  String groupChatH(Object s) {
    return '${s}h';
  }

  @override
  String groupChatD(Object s) {
    return '${s}d';
  }

  @override
  String groupChatHere(int count, Object time) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$time · $countString aquí',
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
      other: '$countString miembros',
      one: '$countString miembro',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Buscar en este chat';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Respondiendo a $name';
  }

  @override
  String get groupChatReplyingToYou => 'Respondiendo a tu mensaje';

  @override
  String get groupChatOpenTheCamera => 'Abrir la cámara';

  @override
  String get groupChatMessage => 'Mensaje';

  @override
  String get groupChatSupporter => 'Colaborador';

  @override
  String get groupChatEdited => 'Editado';

  @override
  String get groupChatTapToRetry => '! Toca para reintentar';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Enviado · $haveString de $countString lo tienen',
      one: 'Enviado · $haveString de $countString lo tiene',
      zero: 'Enviado · en camino',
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
      other: 'Enviado · $countString no lo recibieron',
      one: 'Enviado · $countString no lo recibió',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Responder';

  @override
  String get groupChatPin => 'Fijar';

  @override
  String get groupChatUnsave => 'Quitar de guardados';

  @override
  String get groupChatForward => 'Reenviar';

  @override
  String get groupInfoGroup => 'Grupo';

  @override
  String get groupInfoRenameGroup => 'Renombrar grupo';

  @override
  String get groupInfoRename => 'Renombrar';

  @override
  String get groupInfoNoContactsToAdd => 'No hay contactos que añadir';

  @override
  String get groupInfoCouldNotAdd => 'No se pudo añadir';

  @override
  String groupInfoRemove(Object haloId) {
    return '¿Quitar a $haloId?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'Dejará de recibir mensajes de este grupo.';

  @override
  String get groupInfoResetLink => 'Restablecer enlace';

  @override
  String get groupInfoResetTheRoomLink => '¿Restablecer el enlace de la sala?';

  @override
  String get groupInfoResetLinkLine => 'El enlace anterior deja de funcionar. Quienes están en la sala se quedan y reciben el nuevo enlace.';

  @override
  String get groupInfoRemoveRoomLine => 'Puede volver a entrar con el enlace de la sala. Restablece el enlace para que no vuelva. Quienes siguen en la sala reciben el nuevo.';

  @override
  String get groupInfoRemoveAndResetLink => 'Quitar y restablecer enlace';

  @override
  String get groupInfoCouldNotResetLink => 'No se pudo restablecer el enlace';

  @override
  String get roomLinkNewLinkTheOld => 'Enlace nuevo. El anterior ya no funciona.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Un grupo admite hasta $countString personas',
      one: 'Un grupo admite hasta $countString persona',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Quitar';

  @override
  String get groupInfoClearChat => '¿Vaciar el chat?';

  @override
  String get groupInfoEveryMessageHereIs => 'Todos los mensajes de aquí se borran de este teléfono. Esto solo vacía tu copia; los demás miembros conservan la suya.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Todos los mensajes de aquí se borran de este ordenador. Esto solo vacía tu copia; los demás miembros conservan la suya.';

  @override
  String get groupInfoClear => 'Vaciar';

  @override
  String get groupInfoChatCleared => 'Chat vaciado';

  @override
  String get groupInfoLeaveRoom => '¿Salir de la sala?';

  @override
  String get groupInfoLeaveGroup => '¿Salir del grupo?';

  @override
  String get groupInfoEverythingInItIs => 'Todo lo que contiene se borra ahora de este teléfono, y la clave que usaste aquí desaparece para siempre.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Todo lo que contiene se borra ahora de este ordenador, y la clave que usaste aquí desaparece para siempre.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Te quitaron de $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Dejarás de recibir sus mensajes, y todo lo que contiene se borra de este teléfono.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Dejarás de recibir sus mensajes, y todo lo que contiene se borra de este ordenador.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Dejarás de recibir sus mensajes, y todo lo que contiene se borra de este teléfono. Eres su admin, así que cuando salgas nadie podrá cambiar quién está ni cambiarle el nombre.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Dejarás de recibir sus mensajes, y todo lo que contiene se borra de este ordenador. Eres su admin, así que cuando salgas nadie podrá cambiar quién está ni cambiarle el nombre.';

  @override
  String get groupInfoLeaveRoomMaker => 'Todo lo que contiene se borra ahora de este teléfono, y la clave que usaste aquí desaparece para siempre. Tú creaste esta sala, así que su enlace ya no servirá para entrar.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Todo lo que contiene se borra ahora de este ordenador, y la clave que usaste aquí desaparece para siempre. Tú creaste esta sala, así que su enlace ya no servirá para entrar.';

  @override
  String get groupInfoLeave => 'Salir';

  @override
  String get groupInfoGroupInfo => 'Datos del grupo';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString miembros',
      one: '$countString miembro',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Admin';

  @override
  String get groupInfoMembers2 => 'Miembros';

  @override
  String get groupInfoInvite => 'Invitar';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get groupInfoYou => 'Tú';

  @override
  String get groupInfoRemoveFromGroup => 'Quitar del grupo';

  @override
  String get groupInfoWallpaper => 'Fondo';

  @override
  String get groupInfoSharedMedia => 'Archivos compartidos';

  @override
  String get groupInfoLeaveRoom2 => 'Salir de la sala';

  @override
  String get groupInfoLeaveGroup2 => 'Salir del grupo';

  @override
  String get groupInfoAddMembers => 'Añadir miembros';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Añadir $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Eres @$h';
  }

  @override
  String get handlePublicHandle => 'Nombre de usuario público';

  @override
  String get handleOptionalYourThreeWords => 'Opcional. Tus tres palabras siguen funcionando igual.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Una línea sobre ti · opcional';

  @override
  String get handleClaiming => 'Reservando…';

  @override
  String get handleClaimThisHandle => 'Reservar nombre de usuario';

  @override
  String get handleAnyoneWithThisLink => 'Cualquiera con este enlace puede iniciar un chat privado contigo. Solo lleva tu invitación, nada más.';

  @override
  String get handleLinkCopied => 'Enlace copiado';

  @override
  String get handleDeleteThisHandle => 'Quitar mi @name';

  @override
  String handleDeleteTitle(Object handle) {
    return '¿Quitar @$handle?';
  }

  @override
  String get handleDeleteLine => 'Kryfo deja de enviarlo. Tus contactos verán el nombre que te pusieron, o tus tres palabras, cuando su teléfono lo compruebe.';

  @override
  String get handleDeleteYes => 'Quitar mi @name';

  @override
  String get handleDeleting => 'Quitando…';

  @override
  String get handleChecking => 'Comprobando…';

  @override
  String get handleAvailable => 'Disponible';

  @override
  String get handleAlreadyTaken => 'Ya está en uso';

  @override
  String get handleNameRule => 'De 5 a 20 caracteres: a-z, 0-9 o _';

  @override
  String get handleWhatAHandleDoes => 'Qué es un nombre de usuario';

  @override
  String get handleAnyoneWhoKnowsIt => 'Cualquiera que lo conozca puede pedir escribirte. La página guarda tu invitación y la línea que escribiste, nada más, y no registra quién la lee. Puedes eliminarlo cuando quieras.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle no es tuyo en este teléfono';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle no es tuyo en este ordenador';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'El registro lo tiene con otra clave, seguramente una identidad que este teléfono tenía antes de una restauración. Quien añade a @$handle no te está llegando a ti. No se puede liberar ni actualizar desde aquí. Elige otro nombre.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'El registro lo tiene con otra clave, seguramente una identidad que este ordenador tenía antes de una restauración. Quien añade a @$handle no te está llegando a ti. No se puede liberar ni actualizar desde aquí. Elige otro nombre.';
  }

  @override
  String get handleForgetItOnThis => 'Olvidarlo en este teléfono';

  @override
  String get handleForgetItOnThisDesk => 'Olvidarlo en este ordenador';

  @override
  String get homeAddAContact => 'Añadir un contacto';

  @override
  String get commonSettings => 'Ajustes';

  @override
  String get homeYourKryfo => 'Tu Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'una hora';

  @override
  String homeHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString horas',
      one: '$countString hora',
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
      other: '$countString minutos',
      one: '$countString minuto',
    );
    return '$_temp0';
  }

  @override
  String get homeKryfoIsOffline => 'Kryfo está sin conexión';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'Tor lleva $howLong sin poder conectarse. No puede llegar ni salir nada hasta que lo consiga.';
  }

  @override
  String get homeReconnecting => 'Reconectando';

  @override
  String get homeReconnect => 'Reconectar';

  @override
  String get homeWhatIsWrong => 'Qué falla';

  @override
  String get homeKryfoWillCheckIn => 'Kryfo consultará cada 15 minutos';

  @override
  String get homeYourPhoneKeepsStopping => 'Tu teléfono no deja de cerrar Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Hoy ha cerrado Kryfo tres veces, así que los mensajes llegaron tarde o se quedaron esperando. Las consultas aguantan eso: Kryfo se despierta cada 15 minutos en vez de seguir conectado.';

  @override
  String get homeSwitchToCheckIns => 'Cambiar a consultas';

  @override
  String get homeNotNow => 'Ahora no';

  @override
  String get homeNotificationsAreOff => 'Notificaciones desactivadas';

  @override
  String get homeAndroidIsBlockingThem => 'Android las está bloqueando, así que no te llega nada mientras Kryfo está cerrado. Los mensajes siguen llegando cuando lo abres.';

  @override
  String get homeCouldnTOpenIt => 'No se pudo abrir. Busca Kryfo en los ajustes del teléfono';

  @override
  String get homeTurnThemOn => 'Activarlas';

  @override
  String get homeLeaveThemOff => 'Dejarlas así';

  @override
  String get homeKeepWaiting => 'Esperar';

  @override
  String get homeFirstRunBridgeHint => '¿Sigue conectando? Conéctate una vez a través de una VPN o pega puentes.';

  @override
  String get homeOffline => 'Sin conexión';

  @override
  String get homeWaiting => 'En espera';

  @override
  String get homeNothingWaitingToSend => 'Nada pendiente de enviar';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString en espera · se envían cuando vuelvas',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Tus chats aparecerán aquí';

  @override
  String get homeScanTheirCodeSend => 'Escanea su código, envíale un enlace o escribe el nombre de usuario con @ que te dio.';

  @override
  String get homeScanTheirCodeSendDesk => 'Envíale un enlace o escribe el nombre de usuario con @ que te dio.';

  @override
  String get homeAddSomeone => 'Añadir a alguien';

  @override
  String get homeArchived => 'Archivados';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chats',
      one: '$countString chat',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Grupos';

  @override
  String get homeRoom => 'Sala';

  @override
  String get homeNew => 'Nuevo';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · sala expirada';
  }

  @override
  String get homeMentionedYou => 'Te mencionó';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString miembros',
      one: '$countString miembro',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Colaborador';

  @override
  String get homeUnmute => 'Activar sonido';

  @override
  String get homeMute => 'Silenciar';

  @override
  String get homeArchive => 'Archivar';

  @override
  String get homeDeleteChat => 'Eliminar chat';

  @override
  String get homeMessagesAndContactGone => 'Mensajes y contacto, fuera de este teléfono';

  @override
  String get homeMessagesAndContactGoneDesk => 'Mensajes y contacto, fuera de este ordenador';

  @override
  String get homeDeleteThisChat => '¿Eliminar este chat?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Se van todos los mensajes con $c y deja de ser tu contacto. Esto solo afecta a este teléfono: su copia sigue con esa persona. Si vuelve a escribirte, llegará a solicitudes.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Se van todos los mensajes con $c y deja de ser tu contacto. Esto solo afecta a este ordenador: su copia sigue con esa persona. Si vuelve a escribirte, llegará a solicitudes.';
  }

  @override
  String get homeQueued => 'En cola';

  @override
  String get homeBlocked => 'Bloqueado';

  @override
  String get homeRoomInvite => 'Invitación a sala';

  @override
  String get homeNow => 'Ahora';

  @override
  String homeM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String homeH(Object inHours) {
    return '${inHours}h';
  }

  @override
  String get homeYesterday => 'Ayer';

  @override
  String homeD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String get homeNoteToSelf => 'Notas';

  @override
  String get homeOnlyOnThisPhone => 'Solo en este teléfono';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Solo en este ordenador';

  @override
  String get homeSaved => 'Guardados';

  @override
  String get homeKeptFromEveryChat => 'Guardados de todos los chats';

  @override
  String get homeRequests => 'Solicitudes';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personas quieren contactarte',
      one: '$countString persona quiere contactarte',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b lo recibió, pero no se pudo contactar con $c';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c lo recibió, pero no se pudo contactar con $b';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b y $c ya tienen la tarjeta del otro';
  }

  @override
  String get introduceCouldNotReachEither => 'No se pudo contactar con ninguno de los dos. Vuelve a intentarlo más tarde';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Presentar a $peerName a...';
  }

  @override
  String get introduceBothOfThemGet => 'Cada uno recibe la tarjeta del otro. Ninguno ve el apodo que le pusiste al otro.';

  @override
  String get introduceNoOneElseTo => 'Aún no hay nadie más a quien presentar. Primero añade otro contacto.';

  @override
  String get introduceANoteLikeMy => 'Una nota, como «mi prima» (opcional)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '$leftString de $maxString presentaciones disponibles esta semana',
      one: '$leftString de $maxString presentación disponible esta semana',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'No te quedan presentaciones. La próxima se libera $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Presentar';

  @override
  String get keyVerificationSafetyNumber => 'Número de seguridad';

  @override
  String get keyVerificationNewNumber => 'El código de seguridad cambió mientras esta página estaba abierta. Este es el número nuevo: compáralo otra vez.';

  @override
  String get keyVerificationKeyMoved => 'El código de seguridad acaba de cambiar. Compara el número nuevo.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Todavía no hay clave de $peerName. El número aparece aquí en cuanto te escriba.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Con $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Compara los 12 grupos con $peerName, en persona o en una llamada de confianza. Si todos los grupos coinciden, no hay nadie en medio y tus mensajes son solo para los dos.';
  }

  @override
  String get keyVerificationOtherChannel => 'También puedes compararlo por escrito: envíalo por un canal distinto de Kryfo, como el correo u otra app de mensajería.';

  @override
  String get keyVerificationVerified => 'Verificado';

  @override
  String get keyVerificationMarkAsVerified => 'Marcar como verificado';

  @override
  String get lockFileThatPasswordDoesNot => 'Esa contraseña no lo abre.';

  @override
  String get lockFileThisFileIsDamaged => 'Este archivo está dañado.';

  @override
  String get lockFileThisFileWasLocked => 'Este archivo se bloqueó con una clave, no con una contraseña.';

  @override
  String get lockFileThisIsNotA => 'Esto no es un archivo bloqueado.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Ahora mismo no hay suficiente memoria libre.';

  @override
  String get lockFileStopped => 'Detenido.';

  @override
  String get lockFileItNeedsAPassword => 'Necesita una contraseña.';

  @override
  String get lockFileKryfoCouldNotRead => 'Kryfo no pudo leer ni escribir el archivo.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Revisa mayúsculas y espacios. Nadie puede restablecerla.';

  @override
  String get lockFileItMayHaveBeen => 'Puede que se cortara por el camino. Pide que te lo vuelvan a enviar. No se guardó nada.';

  @override
  String get lockFileItOpensWithThe => 'Se abre con el archivo de clave de la persona para quien se hizo, con la herramienta age en una computadora. Kryfo abre los de contraseña.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'Kryfo abre archivos bloqueados con age. Suelen terminar en .age.';

  @override
  String get lockFileCloseAFewApps => 'Cierra algunas apps y vuelve a intentarlo. La comprobación de la contraseña necesita unos cientos de megabytes durante un momento.';

  @override
  String get lockFileNothingWasSaved => 'No se guardó nada.';

  @override
  String get lockFileTypeOneOrLet => 'Escribe una o deja que Kryfo te sugiera cuatro palabras.';

  @override
  String get lockFileTheAppThatHolds => 'Puede que la app que lo tiene lo haya retirado. Vuelve a elegirlo.';

  @override
  String get lockFileHidePassword => 'Ocultar contraseña';

  @override
  String get lockFileShowPassword => 'Mostrar contraseña';

  @override
  String get lockFileChangeFile => 'Cambiar archivo';

  @override
  String get lockFileChange => 'Cambiar';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Todo se queda en este teléfono.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Todo se queda en este ordenador.';

  @override
  String get lockFileCouldNotMakeOne => 'No se pudo crear una. Escribe la tuya.';

  @override
  String get lockFileWriteItDownBefore => 'Anótala antes de bloquear el archivo';

  @override
  String get lockFileNoAppOnThis => 'Ninguna app de este teléfono aceptó el archivo.';

  @override
  String get linkNoAppOpens => 'Ninguna app de este teléfono abre este enlace.';

  @override
  String get linkNoAppOpensDesk => 'Ninguna app de este ordenador abre este enlace.';

  @override
  String get placeStubLocation => 'Ubicación';

  @override
  String get lockFileSaved => 'Guardado';

  @override
  String get lockFileCouldNotSaveIt => 'No se pudo guardar ahí. Prueba otra carpeta.';

  @override
  String get lockFileLocked => 'Bloqueado';

  @override
  String get lockFileLockAFile => 'Bloquear un archivo';

  @override
  String get lockFileMixingThePassword => 'Mezclando la contraseña';

  @override
  String get lockFileLocking => 'Bloqueando';

  @override
  String get lockFileSaveToFiles => 'Guardar en Archivos';

  @override
  String get lockFileSaveToFilesDesk => 'Guardar archivo';

  @override
  String get lockFileLockFile => 'Bloquear archivo';

  @override
  String get lockFileOnePassword => 'Una contraseña.';

  @override
  String get lockFileNothingElseOpensIt => 'Nada más lo abre.';

  @override
  String get lockFileFile => 'Archivo';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · de Archivos';
  }

  @override
  String get lockFileFromFiles2 => 'De Archivos';

  @override
  String get lockFilePassword => 'Contraseña';

  @override
  String get lockFileSuggestFourWords => 'Sugerir cuatro palabras';

  @override
  String get lockFileTypeItAgain => 'Escríbela otra vez';

  @override
  String get lockFileTheTwoDoNot => 'Aún no coinciden.';

  @override
  String get lockFileHideTheFileName => 'Ocultar el nombre del archivo';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Se llamará «$name». Dile a la otra persona qué tipo de archivo es.';
  }

  @override
  String get lockFileTheNameAloneCan => 'El nombre por sí solo puede revelar lo que hay dentro.';

  @override
  String get lockFileAnyoneWithThePassword => 'Cualquiera con la contraseña puede abrirlo, en Kryfo o en cualquier computadora con la herramienta gratuita age. Si la olvidas, el archivo se pierde para siempre. Nadie puede restablecerla.';

  @override
  String get lockFileLocked2 => 'Bloqueado.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Solo la contraseña lo abre.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · seguro para enviar por correo o guardar en un USB';
  }

  @override
  String get lockFileNoKryfoOnThe => '¿La otra persona no tiene Kryfo? En una computadora:';

  @override
  String get lockFileItAsksForThe => 'Te pedirá la contraseña. age es gratis en age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Demasiados intentos · ${lockState}s';
  }

  @override
  String get lockNotIt => 'No es ese';

  @override
  String get lockYourPin => 'Tu PIN';

  @override
  String get lockUseFingerprint => 'Usar huella';

  @override
  String get lockSetupUnlockWithFingerprint => '¿Desbloquear con huella?';

  @override
  String get lockSetupThePinStillWorks => 'El PIN sigue funcionando cuando quieras. Esto solo es más rápido.';

  @override
  String get lockSetupUseFingerprint => 'Usar huella';

  @override
  String get lockSetupTurningOn => 'Activando…';

  @override
  String get lockSetupPinOnly => 'Solo PIN';

  @override
  String get lockSetupOnceMore => 'Otra vez';

  @override
  String get lockSetupSetAPin => 'Elegir un PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'No coinciden. Desde el principio.';

  @override
  String get lockSetupTheSameFourDigits => 'Los mismos dígitos otra vez';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Cuatro dígitos o más que vayas a recordar';

  @override
  String get modesFast => 'Rápido';

  @override
  String get modesNotChanged => 'El modo no cambió. Inténtalo de nuevo.';

  @override
  String get modesSwitching => 'Cambiando…';

  @override
  String get modesSpeed => 'Velocidad';

  @override
  String get modesPrivacy => 'y privacidad';

  @override
  String get movedWipeThisPhone => '¿Borrar Kryfo de este teléfono?';

  @override
  String get movedWipeThisPhoneDesk => '¿Borrar Kryfo de este ordenador?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Todo lo que Kryfo guarda aquí desaparece: los mensajes, los contactos, las claves. El otro dispositivo lo conserva todo. No se puede deshacer.';

  @override
  String get movedWipeIt => 'Borrar';

  @override
  String get movedNotMovingAfterAll => '¿Al final no te mudas?';

  @override
  String get movedOnlyDoThisIf => 'Hazlo solo si la copia de seguridad nunca se importó en ningún sitio. Si se importó, ahora hay dos dispositivos con una misma identidad, y empezarán a perderse mensajes en ambos.';

  @override
  String get movedIMStayingHere => 'Me quedo aquí';

  @override
  String get movedStayingHere => 'Te quedas aquí';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'Kryfo se cerrará ahora. Toca el icono para volver a abrirlo como $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'Kryfo se cerrará ahora. Vuelve a iniciarlo para abrirlo como $myId.';
  }

  @override
  String get movedReopenKryfo => 'Volver a abrir Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'Este Kryfo se mudó';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId está ahora en otro dispositivo. Este teléfono aún puede mostrar lo que había aquí, pero no le llegará nada nuevo, y nada de lo que envíes desde aquí le llegará a nadie.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId está ahora en otro dispositivo. Este ordenador aún puede mostrar lo que había aquí, pero no le llegará nada nuevo, y nada de lo que envíes desde aquí le llegará a nadie.';
  }

  @override
  String get movedKeepItToRead => 'Conservarlo para leer';

  @override
  String get movedWipeThisPhone2 => 'Borrar Kryfo de este teléfono';

  @override
  String get movedWipeThisPhone2Desk => 'Borrar Kryfo de este ordenador';

  @override
  String get movedIMNotMoving => 'Al final no me mudo';

  @override
  String get myKryfoAHandleIs3 => 'Un nombre de usuario tiene de 3 a 20 letras, dígitos o _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Invitación copiada · se borra en 60s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Añádeme en Kryfo';

  @override
  String get myKryfoAddSomeone => 'Añadir a alguien';

  @override
  String get myKryfoKryfoDoesnTScan => 'Kryfo no escanea tus contactos, de eso se trata.';

  @override
  String get myKryfoIfThisLinkEnds => 'Si este enlace acaba donde no querías, restablécelo en ajustes. Entonces todos los que lo tengan necesitarán uno nuevo.';

  @override
  String get myKryfoWayQr => 'Mostrar un código QR';

  @override
  String get myKryfoWayQrLine => 'Lo mejor si estás con esa persona';

  @override
  String get myKryfoWayCode => 'Dictar un código';

  @override
  String get myKryfoWayCodeLine => 'Ocho dígitos, diez minutos';

  @override
  String get myKryfoWayLink => 'Enviar un enlace';

  @override
  String get myKryfoWayLinkLine => 'Por cualquier app de mensajería';

  @override
  String get myKryfoWayIntro => 'Que te presenten';

  @override
  String get myKryfoWayIntroLine => 'Un amigo en común';

  @override
  String get myKryfoWayName => 'Escribir su @nombre';

  @override
  String get myKryfoWayNameLine => 'Funciona si reservó uno';

  @override
  String get myKryfoMakeACode => 'Crear un código';

  @override
  String get myKryfoAlreadyShareAFriend => '¿Ya tienes un amigo en común en Kryfo? Puede presentarte desde su chat y te saltas la solicitud.';

  @override
  String get myKryfoHandleCopied => 'Nombre de usuario copiado';

  @override
  String get myKryfoPointYourPhonesAt => 'Pon los teléfonos uno frente al otro. Nada pasa por un servidor.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'La otra persona escanea este código con su teléfono. Nada pasa por un servidor.';

  @override
  String get myKryfoScanTheirsInstead => 'Escanear el suyo';

  @override
  String get myKryfoTheyReadYouA => 'Te dicta un código';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Tu enlace aparece cuando estés conectado';

  @override
  String get myKryfoTheLinkCarriesYour => 'El enlace lleva tus tres palabras, tu dirección y las claves para iniciar un chat. Funciona hasta que lo restablezcas en ajustes.';

  @override
  String get myKryfoSendTheLink => 'Enviar el enlace';

  @override
  String get myKryfoAsACard => 'Como tarjeta';

  @override
  String get myKryfoAnImageWithThe => 'Una imagen con el QR';

  @override
  String get myKryfoAsAFile => 'Como archivo';

  @override
  String get myKryfoContactFile => 'Archivo de contacto';

  @override
  String get myKryfoTheLookupAsksFor => 'La búsqueda envía solo ese nombre y nada sobre ti. Tu primer mensaje le llega igualmente como solicitud.';

  @override
  String get myKryfoLooking => 'Buscando…';

  @override
  String get myKryfoFindThem => 'Buscar';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Tu dirección aparece cuando estés conectado';

  @override
  String get myKryfoAPublicHandle => 'Un nombre de usuario público';

  @override
  String get myKryfoPutItInA => 'Ponlo en tu bio. Cualquiera que lo conozca puede encontrarte.';

  @override
  String get myKryfoANamePeopleCan => 'Un nombre con el que te pueden encontrar. Desactivado hasta que reserves uno.';

  @override
  String get newGroupCouldNotCreate => 'No se pudo crear';

  @override
  String get newGroupNewGroup => 'Nuevo grupo';

  @override
  String get newGroupCreating => 'Creando…';

  @override
  String get newGroupCreate => 'Crear';

  @override
  String get newGroupGroupName => 'Nombre del grupo';

  @override
  String get newGroupMembers => 'Miembros';

  @override
  String get newGroupPickAtLeastOne => 'Elige al menos uno';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seleccionados',
      one: '$countString seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Añade al menos un contacto antes de crear un grupo.';

  @override
  String get newGroupNeedsContacts => 'Los grupos se hacen con tus contactos';

  @override
  String get newGroupAddSomeoneFirst => 'Añade primero a alguien. Una sala no necesita contactos: cualquiera con su enlace puede entrar.';

  @override
  String get notesDeleteThisNote => '¿Eliminar esta nota?';

  @override
  String get notesHoldHint => 'Mantén pulsada una nota para copiarla o borrarla.';

  @override
  String get notesMenu => 'Menú de notas';

  @override
  String get notesDeleteAll => 'Borrar todas las notas';

  @override
  String get notesDeleteAllTitle => '¿Borrar todas las notas?';

  @override
  String get notesDeleteAllLine => 'Todas las notas de este teléfono desaparecen para siempre.';

  @override
  String get notesDeleteAllLineDesk => 'Todas las notas de este ordenador desaparecen para siempre.';

  @override
  String get notesDeleteAllYes => 'Borrar todo';

  @override
  String get notesThisWeek => 'Esta semana';

  @override
  String get notesShowMore => 'Mostrar más';

  @override
  String get notesShowLess => 'Mostrar menos';

  @override
  String get notesGoneFromThisPhone => 'Se borra de este teléfono para siempre.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Se borra de este ordenador para siempre.';

  @override
  String get notesNoteToSelf => 'Notas';

  @override
  String get notesOnlyOnThisPhone => 'Solo en este teléfono';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Solo en este ordenador';

  @override
  String get notesAQuietPlace => 'Un lugar tranquilo';

  @override
  String get notesJotAnythingDownIt => 'Apunta lo que quieras. Se queda en este teléfono y nunca sale de él.';

  @override
  String get notesJotAnythingDownItDesk => 'Apunta lo que quieras. Se queda en este ordenador y nunca sale de él.';

  @override
  String get notesJotSomethingDown => 'Apunta algo…';

  @override
  String get notesExportNotes => 'Exportar notas';

  @override
  String get notesExport => 'Exportar';

  @override
  String get notesExportWorking => 'Exportando…';

  @override
  String notesExportCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notas, de la más antigua a la más reciente.',
      one: 'Una nota, de la más antigua a la más reciente.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'Las fotos y las notas de voz van con ellas en un zip.';

  @override
  String get notesExportText => 'Texto sin formato';

  @override
  String get notesExportTextLine => 'Un archivo .txt que se abre en cualquier lugar';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Un archivo .md con títulos, para apps de notas';

  @override
  String get notesExportLock => 'Bloquear con una frase de contraseña';

  @override
  String get notesExportLockLine => 'Ábrelo en Herramientas con «Abrir un archivo bloqueado», o con age en una computadora';

  @override
  String get notesExportPlainTitle => '¿Exportar sin frase de contraseña?';

  @override
  String get notesExportPlainLine => 'Cualquiera que consiga este archivo puede leerlo.';

  @override
  String get notesExportPlainYes => 'Exportar sin ella';

  @override
  String get notesExportKeepLock => 'Mantener la frase de contraseña';

  @override
  String get notesExportNotSaved => 'Las notas no se guardaron. El archivo sigue aquí.';

  @override
  String get notesExportGone => 'El archivo se borró cuando Kryfo se bloqueó. Exporta de nuevo para crear uno nuevo.';

  @override
  String get notesExportHoldsInstaller => 'Esta exportación contiene el instalador de una app, así que no se puede compartir. Mejor guárdala en tu teléfono.';

  @override
  String get notesExportHoldsInstallerDesk => 'Esta exportación contiene el instalador de una app, así que no se puede compartir. Mejor guárdala en este ordenador.';

  @override
  String get notesExportSaved => 'Notas guardadas';

  @override
  String notesExportSavedIn(String place) {
    return 'Notas guardadas en $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Notas guardadas, pero Kryfo no pudo comprobar la copia';

  @override
  String get notesExportFailed => 'No se pudieron exportar las notas. No se guardó nada.';

  @override
  String get notesExportTooLarge => 'Demasiado grande para exportar. Las fotos y las notas de voz suman 4 GB o más.';

  @override
  String get notesExportSubject => 'Notas de Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Privado por defecto';

  @override
  String get onboardingPrivateMessaging => 'Mensajería privada,\n*sin trampa*.';

  @override
  String get onboardingYourNameIsThree => '*Tu nombre son tres palabras.*\nSin teléfono, sin correo, sin agenda.';

  @override
  String get onboardingNobodyGetsInUnless => '*Nadie entra a menos que tú lo permitas.*\nSin un @nombre público, nadie puede buscarte.\nLos desconocidos solo pueden llamar a la puerta.';

  @override
  String get onboardingTheFirstConnectionTakes => '*La primera conexión tarda un minuto.*\nKryfo construye primero una ruta privada. Después, es rápido.';

  @override
  String get onboardingBegin => 'Empezar';

  @override
  String get onboardingHaveABackupRestore => '¿Tienes una copia? Restaurar →';

  @override
  String get onboardingKryfoIsOpenSource => 'Kryfo es de código abierto';

  @override
  String get onboardingYourKryfoId => 'Tu nombre';

  @override
  String get onboardingGeneratedFromAKey => 'Generado a partir de una clave que solo tiene este teléfono.\n*Nadie más tiene estas palabras.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Generado a partir de una clave que solo tiene este ordenador.\n*Nadie más tiene estas palabras.*';

  @override
  String get onboardingTryAnother => 'Probar otro';

  @override
  String get onboardingUseThisName => 'Usar este nombre →';

  @override
  String get onboardingThreeWords => 'Tres palabras. *Solo tuyas.*';

  @override
  String get onboardingContinue => 'Continuar →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'Kryfo construye una ruta privada antes de enviar nada. Mientras no tengas conexión, los mensajes esperan y llegan cuando vuelvas.';

  @override
  String get onboardingYourIdentityLivesOn => 'Tu identidad vive en este teléfono.\nHaz una copia de seguridad en Ajustes cuando quieras.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Tu identidad vive en este ordenador.\nHaz una copia de seguridad en Ajustes cuando quieras.';

  @override
  String get onboardingSilentAndAtThe => 'Silenciosa, al final del panel';

  @override
  String get onboardingItNeverBuzzesTurn => 'Nunca vibra.\nSi la desactivas, los mensajes esperan hasta que abras Kryfo.';

  @override
  String get onboardingGotIt => 'Entendido →';

  @override
  String get onboardingEveryWayToAdd => 'Todas las formas de añadir';

  @override
  String get onboardingShowYourCodeSend => 'Muestra tu código, comparte un enlace o escribe su @nombre.';

  @override
  String get onboardingScanTheirs => 'Escanear el suyo';

  @override
  String get onboardingPointTheCameraAt => 'Apunta la cámara a su código';

  @override
  String get onboardingNotNowAddPeople => 'Ahora no · añadir personas más tarde';

  @override
  String get openLockedOpened => 'Abierto';

  @override
  String get openLockedOpenALockedFile => 'Abrir un archivo bloqueado';

  @override
  String get openLockedCheckingThePassword => 'Comprobando la contraseña';

  @override
  String get openLockedOpening => 'Abriendo';

  @override
  String get openLockedFile => 'Archivo';

  @override
  String get openLockedOpenFile => 'Abrir archivo';

  @override
  String get openLockedTypeThePassword => 'Escribe la contraseña.';

  @override
  String get openLockedItOpensOnThis => 'Se abre en este teléfono.';

  @override
  String get openLockedItOpensOnThisDesk => 'Se abre en este ordenador.';

  @override
  String get openLockedLockedFile => 'Archivo bloqueado';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · de Archivos';
  }

  @override
  String get openLockedFromFiles2 => 'De Archivos';

  @override
  String get openLockedPassword => 'Contraseña';

  @override
  String get openLockedThePasswordIsChecked => 'Primero se comprueba la contraseña. Solo entonces Kryfo pregunta dónde poner el archivo abierto, y va directo allí.';

  @override
  String get openLockedOpened2 => 'Abierto.';

  @override
  String get openLockedSavedWhereYouChose => 'Guardado donde elegiste.';

  @override
  String get pairCodePairingCode => 'Código de emparejamiento';

  @override
  String get pairCodeShowACode => 'Mostrar un código';

  @override
  String get pairCodeEnterOne => 'Escribir uno';

  @override
  String get pairCodeLooking => 'Buscando…';

  @override
  String get pairCodeNothingThereYetTrying => 'Aún no hay nada · reintentando';

  @override
  String get pairCodeNothingAtThatCode => 'No hay nada con ese código. Puede que ya haya desaparecido o que aún no lo haya compartido.';

  @override
  String get pairCodeUnreached => 'No se pudo contactar con los repetidores. Inténtalo de nuevo en un momento.';

  @override
  String get pairCodeFailed => 'No ha funcionado. Inténtalo de nuevo.';

  @override
  String get pairCodeAddThem => 'Añadir';

  @override
  String get pairCodeKeyNumber => 'Número de clave';

  @override
  String get pairCodeNotAdded => 'No se añadió. Pide un código nuevo.';

  @override
  String get pairCodeEightDigits => 'Ocho dígitos';

  @override
  String get pairCodeTypeTheEightDigits => 'Escribe los ocho dígitos que te dicte.';

  @override
  String get pairCodeOldCode => 'Ese código es de un Kryfo más antiguo. Los dos teléfonos necesitan Kryfo 0.6 o posterior.';

  @override
  String get pairCodeOldCodeDesk => 'Ese código es de un Kryfo más antiguo. Los dos dispositivos necesitan Kryfo 0.6 o posterior.';

  @override
  String get pairCodeBothNeed06 => 'Los dos teléfonos necesitan Kryfo 0.6 o posterior.';

  @override
  String get pairCodeBothNeed06Desk => 'Los dos dispositivos necesitan Kryfo 0.6 o posterior.';

  @override
  String get pairCodeWaitingForThem => 'Esperando a la otra persona…';

  @override
  String get pairCodeStillWaiting => 'Seguimos esperando. Si su pantalla dice que se escribió un código incorrecto, revisad los dígitos juntos.';

  @override
  String get pairCodeUnanswered => 'No llegó respuesta. Revisa el código con la otra persona y escríbelo de nuevo.';

  @override
  String get pairCodeTooManyTries => 'Este código se intentó tres veces. Pide uno nuevo.';

  @override
  String get pairCodeRanOut => 'Ese código caducó. Pide uno nuevo.';

  @override
  String get pairCodeMatched => 'El código coincide. ¿Os añadís mutuamente?';

  @override
  String get pairCodeNotThem => 'No es esa persona';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Lee ocho dígitos en voz alta y os añadís mutuamente. No hace falta intercambiar nada más.';

  @override
  String get pairCodePanelOrMakeACode => 'O crea un código para leerlo en voz alta';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'La otra persona abre Kryfo, toca añadir, elige código de emparejamiento y escribe estos ocho dígitos. Crea uno nuevo para la siguiente persona.';

  @override
  String get pairCodePanelWrongTyped => 'Se escribió un código incorrecto. Léelo otra vez, despacio.';

  @override
  String get pairCodePanelThreeWrong => 'Se escribió un código incorrecto tres veces, así que este dejó de funcionar. Crea uno nuevo.';

  @override
  String get pairCodePanelNotAdded => 'No se añadió. Crea un código nuevo cuando estén listos.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'No coinciden. Desde el principio.';

  @override
  String get panicSetupOnceMore => 'Otra vez';

  @override
  String get panicSetupTheSameFourDigits => 'Los mismos dígitos otra vez';

  @override
  String get photoKnowsEverythingInside => 'Todo lo que contiene';

  @override
  String get photoKnowsVideo => 'Video';

  @override
  String get photoKnowsPhoto => 'Foto';

  @override
  String get photoKnowsVideoCleaner => 'Limpiador de videos';

  @override
  String get photoKnowsPhotoCleaner => 'Limpiador de fotos';

  @override
  String get photoKnowsRemoveAllOfIt => 'Quitarlo todo';

  @override
  String get photoKnowsKeepItAsIt => 'Dejarlo como está';

  @override
  String get photoKnowsReadingTheFile => 'Leyendo el archivo';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Todo se queda en este teléfono.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Todo se queda en este ordenador.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Mapa con un marcador. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'DIBUJADO SIN CONEXIÓN';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Mostrar todo';
  }

  @override
  String get pinsAppLock => 'Bloqueo de la app';

  @override
  String get pinsYourPin => 'Tu PIN';

  @override
  String get commonOn => 'Activado';

  @override
  String get commonOff => 'Desactivado';

  @override
  String get pinsOpensKryfoFourDigits => 'Abre Kryfo. Se pide cada vez que vuelve a primer plano.';

  @override
  String get pinsChangePin => 'Cambiar PIN';

  @override
  String get pinsSetAPin => 'Elegir un PIN';

  @override
  String get pinsTurnOff => 'Desactivar';

  @override
  String get pinsTurnOffTheApp => '¿Desactivar el bloqueo de la app?';

  @override
  String get pinsThePinGoesAnd => 'El PIN desaparece, y con él el PIN de borrado y cualquier chat oculto. Cualquiera que tenga tu teléfono abrirá Kryfo como si fuera tú.';

  @override
  String get pinsThePinGoesAndDesk => 'El PIN desaparece, y con él el PIN de borrado y cualquier chat oculto. Cualquiera que use tu ordenador abrirá Kryfo como si fuera tú.';

  @override
  String get pinsUnlockWithFingerprint => 'Desbloquear con huella';

  @override
  String get pinsFingerOpensDecoy => 'Desactivado mientras haya un PIN señuelo: un dedo solo abre el señuelo.';

  @override
  String get pinsWipePin => 'PIN de borrado';

  @override
  String get pinsNeedsAPinFirst => 'Primero necesita un PIN';

  @override
  String get pinsSet => 'Definido';

  @override
  String get pinsChangeWipePin => 'Cambiar PIN de borrado';

  @override
  String get pinsRemove => 'Quitar';

  @override
  String get pinsRemoveTheWipePin => '¿Quitar el PIN de borrado?';

  @override
  String get pinsTheLockScreenKeeps => 'La pantalla de bloqueo mantiene tu PIN. El PIN de borrado deja de hacer nada.';

  @override
  String profileCopied(Object what) {
    return 'Copiado: $what';
  }

  @override
  String get profileProfile => 'Perfil';

  @override
  String get profileKryfoId => 'Tu nombre';

  @override
  String get profileOnionAddress => 'Dirección onion';

  @override
  String get profileSupporterBadge => 'Insignia de colaborador';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Eres colaborador. Gracias.',
        'patron': 'Eres mecenas. Gracias.',
        'guardian': 'Eres guardián. Gracias.',
        'other': 'Eres colaborador. Gracias.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Mostrar mi insignia';

  @override
  String get profileOnMyOwnScreens => 'En mis propias pantallas';

  @override
  String get profileLetContactsSeeIt => 'Que la vean mis contactos';

  @override
  String get profileOffByDefault => 'Desactivado por defecto';

  @override
  String get profileShareConnect => 'Compartir y conectar';

  @override
  String get profileMyKryfoCode => 'Mi código de Kryfo';

  @override
  String get profileAddContact => 'Añadir contacto';

  @override
  String get profileGiveAgain => 'Volver a donar';

  @override
  String get profileSupportKryfo => 'Apoyar a Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'Kryfo vive de lo que aporta la gente';

  @override
  String get profileKeepKryfoIndependent => 'Mantén Kryfo independiente';

  @override
  String get qrLink => 'Enlace';

  @override
  String get qrYourLinkAsTyped => 'Tu enlace tal cual · sin redirección de rastreo';

  @override
  String get qrText => 'Texto';

  @override
  String get qrStaysInTheCode => 'Se queda en el código · ningún servidor lo guarda';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Hecho en este teléfono · ninguna web vio la contraseña';

  @override
  String get qrMadeOnThisPhoneDesk => 'Hecho en este ordenador · ninguna web vio la contraseña';

  @override
  String get qrNetworkName => 'Nombre de la red';

  @override
  String get qrPassword => 'Contraseña';

  @override
  String get qrContact => 'Contacto';

  @override
  String get qrOnlyWhatYouType => 'Solo lo que escribes · nada de tus contactos';

  @override
  String get qrName => 'Nombre';

  @override
  String get qrPhone => 'Teléfono';

  @override
  String get qrEmail => 'Correo';

  @override
  String get qrOpensTheirMailApp => 'Abre su app de correo · no se envía nada desde aquí';

  @override
  String get qrTo => 'Para';

  @override
  String get qrSubject => 'Asunto';

  @override
  String get qrANumberNothingElse => 'Un número · nada más';

  @override
  String get qrNumber => 'Número';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Abre su app de mensajes · no se envía nada desde aquí';

  @override
  String get qrMessage => 'Mensaje';

  @override
  String get qrLocation => 'Ubicación';

  @override
  String get qrCoordinatesOnlyNoMap => 'Solo coordenadas · sin consultar mapas';

  @override
  String get qrLatitude => 'Latitud';

  @override
  String get qrLongitude => 'Longitud';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Dirección y cantidad · sin web de pago de por medio';

  @override
  String get qrAddress => 'Dirección';

  @override
  String get qrAmountInBtc => 'Cantidad en BTC';

  @override
  String get qrInk => 'Tinta';

  @override
  String get qrAmber => 'Ámbar';

  @override
  String get qrViolet => 'Violeta';

  @override
  String get qrCouldNotDrawThe => 'No se pudo dibujar la imagen.';

  @override
  String get qrSavedToYourGallery => 'Guardado en tu galería';

  @override
  String get qrCouldNotSaveIt => 'No se pudo guardar. Comprueba que el teléfono tenga espacio.';

  @override
  String get qrCouldNotSaveItDesk => 'No se pudo guardar. Comprueba que el ordenador tenga espacio.';

  @override
  String get qrNoAppOnThis => 'Ninguna app de este teléfono aceptó la imagen.';

  @override
  String get qrTooMuchForOne => 'Demasiado para un solo código. Acórtalo.';

  @override
  String get qrThisIsALot => 'Es mucho para un solo código. Puede que las cámaras antiguas no lo lean.';

  @override
  String get qrPrivateQrCode => 'Código QR privado';

  @override
  String get qrColour => 'Color';

  @override
  String get qrCopiedItLeavesThe => 'Copiado. Se quita del portapapeles en un minuto';

  @override
  String get qrSecurity => 'Seguridad';

  @override
  String get qrNone => 'Ninguna';

  @override
  String get qrSaveImage => 'Guardar imagen';

  @override
  String qrColour2(Object name) {
    return 'Color $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Escribe abajo y el\ncódigo se dibuja solo';

  @override
  String get qrQrCode => 'Código QR';

  @override
  String get qrHidePassword => 'Ocultar contraseña';

  @override
  String get qrShowPassword => 'Mostrar contraseña';

  @override
  String get qrCopyPassword => 'Copiar contraseña';

  @override
  String get requestsSentAnAttachment => 'Envió un adjunto';

  @override
  String get requestsWantsToConnect => 'Quiere conectar';

  @override
  String get requestsAccepted => 'Aceptado';

  @override
  String get requestsDeclinedNotKept => 'Rechazado. Sus nuevos mensajes no se guardarán.';

  @override
  String requestsBlock(Object id) {
    return '¿Bloquear a $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'No te llegará nada más de esa persona. Su solicitud y sus mensajes desaparecen.';

  @override
  String get requestsRequests => 'Solicitudes';

  @override
  String get requestsNoRequests => 'Sin solicitudes';

  @override
  String get requestsMessagesFromPeopleYou => 'Los mensajes de personas que no has añadido aparecen primero aquí.';

  @override
  String get commonAccept => 'Aceptar';

  @override
  String get requestsDecline => 'Rechazar';

  @override
  String get restoreThatFileIsNot => 'Ese archivo no es una copia de seguridad de Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Este archivo está dañado y no se puede leer';

  @override
  String get restoreTypeThePassphraseThe => 'Escribe la frase de contraseña con la que se creó el archivo';

  @override
  String get restoreReplaceTheAccountOn => '¿Reemplazar la cuenta de este teléfono?';

  @override
  String get restoreReplaceTheAccountOnDesk => '¿Reemplazar la cuenta de este ordenador?';

  @override
  String get restoreWhatIsHereNow => 'Lo que hay ahora aquí, con su identidad, contactos y mensajes, desaparece. El archivo ocupa su lugar. No se puede deshacer.';

  @override
  String get restoreReplaceIt => 'Reemplazar';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'No se pudo liberar @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'El registro no respondió. Si sigues, @$mine seguirá apuntando a la identidad que este teléfono está a punto de perder. Lo que escriba quien lo añada no le llegará a nadie, y el nombre no se podrá volver a reservar. Mejor conéctate y vuelve a intentarlo.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'El registro no respondió. Si sigues, @$mine seguirá apuntando a la identidad que este ordenador está a punto de perder. Lo que escriba quien lo añada no le llegará a nadie, y el nombre no se podrá volver a reservar. Mejor conéctate y vuelve a intentarlo.';
  }

  @override
  String get restoreRestoreAnyway => 'Restaurar igualmente';

  @override
  String get restoreNotYet => 'Aún no';

  @override
  String get restoreRestored => 'Restaurado';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'Kryfo se cerrará ahora. Toca el icono para volver a abrirlo como $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'Kryfo se cerrará ahora. Vuelve a iniciarlo para abrirlo como $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Tus ajustes de privacidad vuelven con la copia. Los PIN nunca viajan: vuelve a ponerlos en Ajustes.';

  @override
  String get restoreCheckProtections => 'Los ajustes no van en la copia. Cuando Kryfo vuelva a abrirse, revisa «Tus protecciones» en Ajustes.';

  @override
  String get restoreReopenKryfo => 'Volver a abrir Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'La restauración no terminó. No se cambió nada';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Parte de lo que había aquí ya se ha reemplazado. Kryfo se cerrará ahora. Vuelve a abrirlo y restaura el archivo otra vez.';

  @override
  String get restoreThisIdentity => 'esta identidad';

  @override
  String get restoreMoveYourKryfoHere => 'Trae tu Kryfo aquí';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Esta copia de seguridad es de $name. Restaurarla trae esa identidad a este dispositivo.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Esta copia de seguridad es de $name, creada el $date a las $time. Restaurarla trae esa identidad a este dispositivo.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Contiene $mb de fotos, notas de voz y archivos. Puede tardar unos minutos. Deja la app abierta.';
  }

  @override
  String get restoreWhatFollows => 'Lo que viene';

  @override
  String get restoreYourNameYourCode => 'Tu nombre, tu código y todos tus contactos.';

  @override
  String get restoreEveryConversationBackTo => 'Todas las conversaciones, desde el principio.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Tus fotos, notas de voz y archivos.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tus fotos, notas de voz y archivos · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Tu dirección onion, para que quienes te contactan directamente sigan llegándote.';

  @override
  String get restoreAnythingSentToYou => 'Lo que te enviaron mientras el teléfono antiguo estaba apagado, hasta catorce días después del envío.';

  @override
  String get restoreAnythingSentToYouDesk => 'Lo que te enviaron mientras el dispositivo antiguo estaba apagado, hasta catorce días después del envío.';

  @override
  String get restoreYourSupporterBadgeIf => 'Tu insignia de colaborador, si tienes una.';

  @override
  String get restoreWhatDoesnT => 'Lo que no';

  @override
  String get restoreTheOldPhoneStops => 'El teléfono antiguo deja de recibir en cuanto envías algo desde aquí. El primer mensaje que envíes desde este dispositivo es el último que el teléfono antiguo puede seguir, y lo que le llegue después no se podrá leer allí ni te estará esperando aquí.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'El dispositivo antiguo deja de recibir en cuanto envías algo desde aquí. El primer mensaje que envíes desde este ordenador es el último que el dispositivo antiguo puede seguir, y lo que le llegue después no se podrá leer allí ni te estará esperando aquí.';

  @override
  String get restoreIfThePhoneThis => 'Si el teléfono del que viene este archivo sigue en uso, deja de usar Kryfo en él antes de continuar. Dos teléfonos con un mismo Kryfo pierden mensajes en ambos.';

  @override
  String get restoreIfThePhoneThisDesk => 'Si el dispositivo del que viene este archivo sigue en uso, deja de usar Kryfo en él antes de continuar. Dos dispositivos con un mismo Kryfo pierden mensajes en ambos.';

  @override
  String get restoreNotificationsNeedSettingUp => 'Hay que volver a configurar las notificaciones en este dispositivo.';

  @override
  String get restoreDeletedComeBack => 'Los chats que borraste después de crear esta copia de seguridad vuelven con ella, y esos contactos pueden ver que configuraste Kryfo de nuevo.';

  @override
  String get restoreRoomsMayShow => 'Las salas efímeras pueden mostrar mensajes que se quitaron, durante unos días.';

  @override
  String get restoreMoveItHere => 'Traerlo aquí';

  @override
  String get restoreNotNow => 'Ahora no';

  @override
  String get restoreRestore => 'Restaurar';

  @override
  String get restoreFromABackupFile => 'Desde una copia de seguridad';

  @override
  String get restoreABackupBringsBack => 'Una copia de seguridad recupera tu identidad y tus contactos, y los mensajes que había en el teléfono cuando se creó el archivo. Lo que se haya dicho después no está incluido.';

  @override
  String get restoreABackupBringsBackDesk => 'Una copia de seguridad recupera tu identidad y tus contactos, y los mensajes que había en el dispositivo cuando se creó el archivo. Lo que se haya dicho después no está incluido.';

  @override
  String get restoreTheFile => 'El archivo';

  @override
  String get restorePickTheBackupFile => 'Elige el archivo de la copia';

  @override
  String get restoreThePassphrase => 'La frase de contraseña';

  @override
  String get restoreTheOneTheFile => 'Con la que se creó el archivo';

  @override
  String get restoreWhatComesBack => 'Lo que se recupera';

  @override
  String get restoreChecking => 'Comprobando…';

  @override
  String get restoreCheckTheFile => 'Comprobar el archivo';

  @override
  String get restoreReleasingYourHandle => 'Liberando tu nombre de usuario…';

  @override
  String restoreMoving(Object progress) {
    return 'Trasladando… $progress';
  }

  @override
  String get restoreRestoring => 'Restaurando…';

  @override
  String get restoreNotThisOne => 'Este no';

  @override
  String get restoreStopRestore => 'Detener la restauración';

  @override
  String get restoreDateUnknown => 'Fecha desconocida';

  @override
  String get restoreAnIdentity => 'Una identidad';

  @override
  String get restoreMessagesSentOrReceived => 'Los mensajes enviados o recibidos después de esa fecha no están en este archivo.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'No se pudo crear la sala';

  @override
  String get roomCreateBurnerRoom => 'Sala efímera';

  @override
  String get roomCreateARoomThatEnds => 'Una sala que termina. Todos entran con una clave creada para ella, y cuando termina no queda nada en ningún teléfono.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Una sala que termina. Todos entran con una clave creada para ella, y cuando termina no queda nada en ningún dispositivo.';

  @override
  String get roomCreateRoomName => 'Nombre de la sala';

  @override
  String get roomCreateEndsAfter => 'Termina tras';

  @override
  String get roomCreateMemberCap => 'Límite de miembros';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nadie después de los primeros $countString',
      one: 'Nadie después del primero',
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
      other: 'Desactivado. Cualquiera con el enlace, hasta $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Esta sala y todo lo que contiene desaparecen en $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Creando...';

  @override
  String get roomCreateCreateRoom => 'Crear sala';

  @override
  String get roomLinkSendTheRoomTo => 'Enviar la sala a';

  @override
  String get roomLinkTheyWillKnowThis => 'Sabrá que esta sala viene de ti. Dentro, será una clave más, como todos.';

  @override
  String get roomLinkNoContactsYet => 'Aún no hay contactos';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Termina en $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Cualquiera con esto puede unirse hasta que termine la sala. Entra con una clave creada para esta sala y no ve nada de lo enviado antes de su llegada.';

  @override
  String get roomLinkRoomLinkCopied => 'Enlace de la sala copiado';

  @override
  String get roomLinkSendToAContact => 'Enviar a un contacto';

  @override
  String get roomLinkCopyRoomLink => 'Copiar enlace de la sala';

  @override
  String get savedVoiceNote => 'Nota de voz';

  @override
  String get savedPhoto => 'Foto';

  @override
  String get savedSaved => 'Guardados';

  @override
  String get savedNothingSavedYet => 'Aún no hay nada guardado';

  @override
  String get savedChatGone => 'Ese chat ya no está en este teléfono';

  @override
  String get savedChatGoneDesk => 'Ese chat ya no está en este ordenador';

  @override
  String get savedLongPressAnyMessage => 'Mantén presionado cualquier mensaje y toca guardar para tenerlo aquí.';

  @override
  String get savedViewInChat => 'Ver en el chat';

  @override
  String get savedPhoto2 => 'Foto';

  @override
  String get scanThatSNotA => 'Eso no es un QR de Kryfo · sigue apuntando';

  @override
  String get scanScanAKryfoQr => 'Escanear un QR de Kryfo';

  @override
  String get scanFlash => 'Flash';

  @override
  String get scanPointAtAKryfo => 'Apunta a un QR de Kryfo · nada sale de tu teléfono';

  @override
  String get scanFromGallery => 'Elegir de la galería';

  @override
  String get scanChoosePicture => 'Elegir una imagen';

  @override
  String get scanQrFound => 'Código QR encontrado';

  @override
  String get scanPictureNoCode => 'No hay ningún código QR en esta imagen. Prueba con otra';

  @override
  String get scanPictureNotKryfo => 'Es un código QR, pero no de Kryfo';

  @override
  String get seenWhatWeCanSee => 'Lo que podemos ver';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Esta es la lista, por ruta, incluidos los puntos débiles. Toca una fila para ver el porqué.';

  @override
  String get seenHonestAboutTheLast => 'Para las últimas filas están el bloqueo de la app, el PIN de borrado y el almacenamiento cifrado, y ninguna herramienta te salva de alguien que tenga tu teléfono abierto. El modelo de amenazas completo está en THREAT_MODEL.md en el repositorio, redactado según LINDDUN. El código es abierto, así que puedes comprobarlo todo.';

  @override
  String get seenHonestAboutTheLastDesk => 'Para las últimas filas están el bloqueo de la app, el PIN de borrado y el almacenamiento cifrado, y ninguna herramienta te salva de alguien sentado ante tu ordenador desbloqueado. El modelo de amenazas completo está en THREAT_MODEL.md en el repositorio, redactado según LINDDUN. El código es abierto, así que puedes comprobarlo todo.';

  @override
  String get seenHidden => 'Oculto';

  @override
  String get seenNever => 'Nunca';

  @override
  String get seenOnDevice => 'En el teléfono';

  @override
  String get seenYours => 'Tuyo';

  @override
  String get seenUnaudited => 'Sin auditar';

  @override
  String get seenWhoYouTalkTo => 'Con quién hablas';

  @override
  String get seenEachConversationGetsIts => 'Cada conversación tiene su propia dirección, derivada de ambas claves. Un repetidor ve buzones sin relación entre sí, no una pareja de personas. En Rápido nuestros servidores ven tu dirección IP en los buzones que usas y, si las dos personas de una conversación usan Rápido, que dos direcciones IP comparten uno.';

  @override
  String get seenWhatYouSay => 'Lo que dices';

  @override
  String get seenEndToEndEncrypted => 'Cifrado de extremo a extremo con el doble ratchet de Signal y sellado otra vez dentro de un gift wrap. No podemos leerlo.';

  @override
  String get seenYourIpAddress => 'Tu dirección IP';

  @override
  String get seenYourContactGraph => 'Tu red de contactos';

  @override
  String get seenKryfoDoesNotScan => 'Kryfo no escanea tus contactos. Aquí no existe ningún número de teléfono que se pueda filtrar. En Rápido nuestros servidores podrían reconstruir parte de ella a partir de qué direcciones IP comparten buzones. No guardan registro de ello.';

  @override
  String get seenIntroducer => 'Quien presenta';

  @override
  String get seenWhenAContactIntroduces => 'Cuando un contacto te presenta a alguien, ese contacto sabe que ahora tú y esa persona están conectados. Nadie más lo sabe. El repetidor ve texto cifrado, y ningún servidor ve nunca la red.';

  @override
  String get seenTheScamShield => 'El escudo antiestafas';

  @override
  String get seenScamShieldRequestsOnly => 'Funciona en tu teléfono con reglas que vienen en la app. Sin red, sin descargar listas. Solo lee solicitudes de mensaje de desconocidos, nunca lo que te envía un contacto o un grupo.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Funciona en tu ordenador con reglas que vienen en la app. Sin red, sin descargar listas. Solo lee solicitudes de mensaje de desconocidos, nunca lo que te envía un contacto o un grupo.';

  @override
  String get seenBurnerRooms => 'Salas efímeras';

  @override
  String get seenRoomKeys => 'Claves de sala';

  @override
  String get seenYouJoinARoom => 'Entras en una sala con una clave creada para ella, así que quienes están dentro no obtienen nada que sirva en otra parte. Quien llega tarde no recibe el historial. Al expirar, se destruyen las claves, los mensajes y los archivos.';

  @override
  String get seenLinkPreviews => 'Vistas previas de enlaces';

  @override
  String get seenOverTor => 'Por Tor';

  @override
  String get seenAPreviewIsFetched => 'La vista previa la obtiene quien envía, por Tor, y viaja dentro del mensaje cifrado. El teléfono que recibe no hace ninguna petición. La web solo sabe que alguien que usa Tor pidió una página, nada más. Nunca se carga ninguna imagen, y el enlace de un desconocido se queda como texto plano.';

  @override
  String get seenAPreviewIsFetchedDesk => 'La vista previa la obtiene quien envía, por Tor, y viaja dentro del mensaje cifrado. El dispositivo que recibe no hace ninguna petición. La web solo sabe que alguien que usa Tor pidió una página, nada más. Nunca se carga ninguna imagen, y el enlace de un desconocido se queda como texto plano.';

  @override
  String get seenASeizedUnlockedPhone => 'Un teléfono incautado y desbloqueado';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Un ordenador incautado y desbloqueado';

  @override
  String get seenIfSomeoneHoldsYour => 'Si alguien tiene tu teléfono abierto, lee tus mensajes. El bloqueo de la app, el PIN de borrado y el almacenamiento cifrado ayudan antes de ese momento, no después.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Si alguien se sienta ante tu ordenador desbloqueado, lee tus mensajes. El bloqueo de la app, el PIN de borrado y el almacenamiento cifrado ayudan antes de ese momento, no después.';

  @override
  String get seenTheCryptoItself => 'La criptografía en sí';

  @override
  String get seenTheRatchetAndStorage => 'Las capas de ratchet y de almacenamiento son estándar. La capa que las une es nuestra y nadie independiente la ha revisado. Es software en fase alfa.';

  @override
  String get seenFast => 'Rápido';

  @override
  String get settingsWipeKryfo => '¿Borrar Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Identidad, mensajes, contactos y ajustes de este teléfono. Desaparecen para siempre salvo que tengas una copia de seguridad.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Identidad, mensajes, contactos y ajustes de este ordenador. Desaparecen para siempre salvo que tengas una copia de seguridad.';

  @override
  String get commonContinue => 'Continuar';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Escribe «$word» para confirmar';
  }

  @override
  String get settingsTheLastStepNothing => 'El último paso. Nada sobrevive.';

  @override
  String get settingsWipeWord => 'borrar';

  @override
  String get settingsWipeKryfo2 => 'Borrar Kryfo';

  @override
  String get settingsYourProtections => 'Tus protecciones';

  @override
  String get settingsTorRouting => 'Enrutamiento Tor';

  @override
  String get settingsOffFastMode => 'Apagado · modo Rápido';

  @override
  String get settingsAppLock => 'Bloqueo de la app';

  @override
  String get settingsCoverTraffic => 'Tráfico de cobertura ligero';

  @override
  String get settingsCoverTrafficLine => 'Envía pequeños mensajes de relleno a tu propia bandeja de entrada mientras usas Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Bloqueado por Android';

  @override
  String get settingsSpeedPrivacy => 'Velocidad y privacidad';

  @override
  String get settingsFast => 'Rápido';

  @override
  String get settingsOnion3Hops => 'Onion · 3 saltos';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · vista previa oculta';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · vista previa visible';
  }

  @override
  String get settingsRunInBackground => 'Funcionar en segundo plano';

  @override
  String get settingsSoMessagesArrive => 'Para que lleguen los mensajes';

  @override
  String get settingsTransport => 'Transporte';

  @override
  String get settingsWhatTheNetworkIs => 'Qué está haciendo la red';

  @override
  String get settingsBlocked => 'Bloqueados';

  @override
  String get settingsAcceptIntroductions => 'Aceptar presentaciones';

  @override
  String get settingsFriendsCanIntroduceYou => 'Tus amigos pueden presentarte a los suyos';

  @override
  String get settingsScamShield => 'Escudo antiestafas';

  @override
  String get settingsScamShieldHint => 'Se revisa solo en tu teléfono, nada sale de él';

  @override
  String get settingsScamShieldHintDesk => 'Se revisa solo en tu ordenador, nada sale de él';

  @override
  String get typingNow => 'Escribiendo';

  @override
  String get recordingVoiceNow => 'Grabando mensaje de voz';

  @override
  String get recordingVoiceShort => 'Grabando';

  @override
  String get settingsTypingIndicator => 'Indicador de escritura';

  @override
  String get settingsTypingIndicatorHint => 'Los dos veis cuándo el otro está escribiendo o grabando un mensaje de voz. Va directo a esa persona por Tor, nunca por un relé.';

  @override
  String get settingsTypingOnionOnly => 'Disponible en Privado';

  @override
  String get settingsTypingBridgesOff => 'Desactivado mientras se usan puentes: alguien que vigile tu conexión podría cruzar las señales de escritura. Vuelve solo cuando dejas de usar puentes.';

  @override
  String get contactTypingPhoneOnly => 'La escritura solo se muestra en tu teléfono.';

  @override
  String get settingsLightTheme => 'Tema claro';

  @override
  String get settingsSameProtectionBrighter => 'La misma protección, más clara';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsAccentColour => 'Color de acento';

  @override
  String get settingsColoursAndWallpaper => 'Colores y fondo';

  @override
  String get settingsAppLock2 => 'Bloqueo de la app';

  @override
  String get settingsYourPinAndA => 'Tu PIN y protección avanzada';

  @override
  String get settingsPinWipePin => 'PIN · PIN de borrado';

  @override
  String get settingsBackUpIdentity => 'Hacer copia de seguridad';

  @override
  String get settingsEncryptedFile => 'Archivo cifrado';

  @override
  String get settingsRestoreFromBackup => 'Restaurar copia de seguridad';

  @override
  String get settingsReplaceCurrent => 'Reemplaza la actual';

  @override
  String get settingsWhyKryfo => 'Por qué Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Cómo te protege';

  @override
  String get settingsResetMyInviteLink => 'Restablecer enlace de invitación';

  @override
  String get settingsOldLinksAndCodes => 'Los enlaces y códigos antiguos dejan de funcionar, para todos';

  @override
  String get settingsResetInviteLink => '¿Restablecer el enlace de invitación?';

  @override
  String get settingsAnyoneWithAnOld => 'Quien tenga un código o enlace antiguo deja de poder contactarte, por cualquier ruta. Quien lo tenga pero nunca lo haya usado necesitará uno nuevo tuyo. Los contactos, chats e historial se mantienen.';

  @override
  String get settingsReset => 'Restablecer';

  @override
  String get settingsInviteResetShareThe => 'Invitación restablecida · comparte el nuevo código';

  @override
  String get settingsWhatWeCanSee => 'Lo que podemos ver';

  @override
  String get settingsTheHonestList => 'La lista honesta';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get settingsReportAnIssue => 'Informar de un problema';

  @override
  String get settingsReportInKryfo => 'Escribir en Kryfo';

  @override
  String get settingsReportInKryfoSub => 'El chat con Marios. Puedes escribir de forma anónima.';

  @override
  String get settingsReportByEmail => 'Enviar un correo';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, desde tu app de correo';

  @override
  String get settingsBugOrSecurityFlaw => 'Error o fallo de seguridad';

  @override
  String get settingsOpenSource => 'Código abierto';

  @override
  String get settingsLinkCopied => 'Enlace copiado';

  @override
  String get settingsTheOfflineMapIn => 'El mapa sin conexión de Herramientas se dibuja con datos de Natural Earth (dominio público). Los nombres de poblaciones son de GeoNames, geonames.org, bajo CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Sin auditoría independiente. Alfa: sirve para probar, aún no para usos en los que haya mucho en juego.';

  @override
  String get settingsFollowTitle => 'Seguir a GnosiWorks (desarrollador)';

  @override
  String get settingsFollowBrowserNote => 'Se abre en tu navegador, fuera de Kryfo.';

  @override
  String get settingsFollowOpen => 'Abrir';

  @override
  String settingsFollowOn(Object name) {
    return 'Seguir en $name, fuera de Kryfo';
  }

  @override
  String get settingsDangerZone => 'Zona de peligro';

  @override
  String get settingsWipeKryfoFromThis => 'Borrar Kryfo de este teléfono';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Borrar Kryfo de este ordenador';

  @override
  String get toolsMoreTools => 'Más herramientas';

  @override
  String get toolsMakeAPrivateQr => 'Crear un código QR privado';

  @override
  String get toolsLinksWiFiContacts => 'Enlaces, Wi-Fi, contactos y más. Hecho sin conexión';

  @override
  String get toolsLockAFile => 'Bloquear un archivo';

  @override
  String get toolsWithAPasswordOpens => 'Con una contraseña. Se abre en cualquier sitio con age';

  @override
  String get toolsOpenALockedFile => 'Abrir un archivo bloqueado';

  @override
  String get toolsAnyAgeFileSomeone => 'Cualquier archivo .age que te hayan enviado';

  @override
  String get toolsWorksOfflineNoContacts => 'Funciona sin conexión · no hacen falta contactos';

  @override
  String get toolsUsefulFrom => 'Útil desde';

  @override
  String get toolsTheFirstMinute => 'el primer minuto.';

  @override
  String get toolsEverythingHereHappensOn => 'Todo aquí ocurre en este teléfono. No se sube nada, y nadie más tiene que estar en Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Todo aquí ocurre en este ordenador. No se sube nada, y nadie más tiene que estar en Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Limpiador de fotos';

  @override
  String get toolsRemovesHiddenInfo => 'Quita la información oculta (metadatos) como el lugar, la hora y el modelo del teléfono';

  @override
  String get toolsPickAPhotoAnd => 'Elige una foto o un vídeo para ver lo que revela y luego quítalo todo con un toque. También puedes compartir uno con Kryfo desde tu galería.';

  @override
  String get toolsPickAPhotoAndDesk => 'Elige una foto o un vídeo para ver lo que revela y luego quítalo todo con un clic. También puedes soltarlo aquí o pegarlo.';

  @override
  String get toolsPickAPhoto => 'Elegir una foto';

  @override
  String get toolsVideo => 'Video';

  @override
  String get transportTransport => 'Transporte';

  @override
  String get transportNothingHereLeavesThe => 'Nada de esto sale del teléfono. Es el mismo estado que usa el motor para decidir qué hacer.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Nada de esto sale del ordenador. Es el mismo estado que usa el motor para decidir qué hacer.';

  @override
  String get transportStayingAlive => 'Manteniéndose activo';

  @override
  String get transportCanSend => 'Puede enviar';

  @override
  String get commonYes => 'Sí';

  @override
  String get transportNotYet => 'Aún no';

  @override
  String get transportOnline => 'En línea';

  @override
  String get transportOffline => 'Sin conexión';

  @override
  String get transportQueuedToSend => 'En cola para enviar';

  @override
  String get transportOnionPublished => 'Onion publicado';

  @override
  String transportYes(Object uploads) {
    return 'Sí ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Intentando ${pubFor}s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'En pausa ${r}s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fallos',
      one: '$countString fallo',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Suscripciones a repetidores';

  @override
  String get transportLastSent => 'Último envío';

  @override
  String get transportNever => 'Nunca';

  @override
  String transportSAgo(Object sx) {
    return 'hace ${sx}s';
  }

  @override
  String get transportLastReceived => 'Última recepción';

  @override
  String transportSAgo2(Object rx) {
    return 'hace ${rx}s';
  }

  @override
  String get transportWithNoContactsThe => 'Sin contactos, la app no se suscribe a ninguna dirección de repetidor, así que no te puede llegar ningún mensaje. Escanea a alguien para arreglarlo.';

  @override
  String get transportWithNoContactsTheDesk => 'Sin contactos, la app no se suscribe a ninguna dirección de repetidor, así que no te puede llegar ningún mensaje. Añade a alguien para arreglarlo.';

  @override
  String get transportSendAnythingWaitingNow => 'Enviar ahora lo pendiente';

  @override
  String get transportSending => 'Enviando…';

  @override
  String get transportNothingLeftWaiting => 'No queda nada pendiente';

  @override
  String transportStillWaiting(Object count) {
    return 'Aún pendiente: $count';
  }

  @override
  String get transportOff => 'Desactivado';

  @override
  String get transportStarting => 'Iniciando';

  @override
  String get transportBootstrapped => 'Arrancado';

  @override
  String get transportPublishingAddress => 'Publicando dirección';

  @override
  String get transportReachable => 'Accesible';

  @override
  String get transportOurRelayOnion => 'Nuestro repetidor (onion)';

  @override
  String get transportNever2 => 'nunca';

  @override
  String get transportJustNow => 'Ahora mismo';

  @override
  String transportMAgo(Object inMinutes) {
    return 'hace ${inMinutes}m';
  }

  @override
  String transportHAgo(Object inHours) {
    return 'hace ${inHours}h';
  }

  @override
  String transportDAgo(Object inDays) {
    return 'hace ${inDays}d';
  }

  @override
  String transportM(Object inMinutes) {
    return '${inMinutes}m';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '${inHours}h ${d}m';
  }

  @override
  String transportD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String transportMb(Object b) {
    return '$b MB';
  }

  @override
  String get transportYesCheckedJustNow => 'Sí · comprobado ahora mismo';

  @override
  String transportNoLast(Object ago) {
    return 'No · última vez $ago';
  }

  @override
  String get transportLastMessageIn => 'Último mensaje recibido';

  @override
  String get transportBatteryExemption => 'Exención de batería';

  @override
  String get transportUnknown => 'Desconocido';

  @override
  String get transportExempt => 'Exento';

  @override
  String get transportNotExemptTapTo => 'No exento · toca para arreglarlo';

  @override
  String get transportProcessUp => 'Proceso activo';

  @override
  String get transportLastStop => 'Última parada';

  @override
  String get transportStopKilled => 'Cerrado a la fuerza por el sistema';

  @override
  String get transportStopLowMemory => 'Poca memoria';

  @override
  String get transportStopCrashed => 'Se bloqueó';

  @override
  String get transportStopNotResponding => 'No respondía';

  @override
  String get transportStopByYou => 'Detenido por ti';

  @override
  String get transportStopByPhone => 'Detenido por el teléfono';

  @override
  String get transportStopBySecurityApp => 'Detenido por la app de seguridad';

  @override
  String get transportStopUpdated => 'Actualizado';

  @override
  String get transportStopBySystem => 'Detenido por el sistema';

  @override
  String get transportStopTooMuch => 'Usó demasiado';

  @override
  String get transportStopPermission => 'Permiso cambiado';

  @override
  String get transportStopClosedItself => 'Se cerró solo';

  @override
  String get transportStopOther => 'Detenido';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · motor $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Última llegada por repetidor';

  @override
  String get transportLastCheckIn => 'Última consulta';

  @override
  String get transportNoneYet => 'Ninguna aún';

  @override
  String get transportLastTorReconnect => 'Última reconexión de Tor';

  @override
  String get transportCatchUpByRelay => 'Puesta al día por repetidor';

  @override
  String get transportControlPort => 'Puerto de control';

  @override
  String get transportReconnects => 'Reconexiones';

  @override
  String get transportWhyNetwork => 'Cambio de red';

  @override
  String get transportWhyHand => 'A mano';

  @override
  String get transportWhyRelays => 'Ningún repetidor respondió';

  @override
  String get transportWhyStall => 'Arranque atascado';

  @override
  String get transportWhyTorOff => 'Tor estaba desactivado';

  @override
  String get transportWhyDialer => 'Sin repetidor en 3 minutos';

  @override
  String get transportWhyOnion => 'De vuelta a Onion';

  @override
  String get transportWhyBridges => 'Cambio de puentes';

  @override
  String get transportWhyAuto => 'Automático';

  @override
  String get transportWhyOffline => 'Sin red';

  @override
  String get transportWhyCircuits => 'Circuitos nuevos';

  @override
  String get transportWhyOther => 'Otro';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString intentos',
      one: '$dialsString intento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString sin respuesta',
      one: '$timeoutsString sin respuesta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Ejecuciones';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · última $ago';
  }

  @override
  String get transportQuietStretches => 'Periodos de silencio';

  @override
  String get transportNone => 'Ninguno';

  @override
  String get transportClearThisRecord => 'Vaciar este registro';

  @override
  String get transportNothingYetThisProcess => 'Nada aún en este proceso';

  @override
  String transportM2(Object mins) {
    return '${mins}m';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '${mins}h ${mins2}m';
  }

  @override
  String transportTo(Object t, Object t2) {
    return '$t a $t2';
  }

  @override
  String vouchersVouchedBy(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Avalado por $countString',
      one: 'Avalado por',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmósfera';

  @override
  String get wallpaperJustForYouThey => 'Solo para ti. La otra persona ve la suya.';

  @override
  String get wallpaperYourPhoto => 'Tu foto';

  @override
  String get wallpaperDefault => 'Predeterminado';

  @override
  String get wallpaperDim => 'Oscurecer el fondo';

  @override
  String get wallpaperNotSet => 'No se puso el fondo. Inténtalo de nuevo.';

  @override
  String get wallpaperFromYourPhotos => 'De tus fotos';

  @override
  String get wallpaperKeepIt => 'Conservar';

  @override
  String get whyKryfoWhyKryfo => 'Por qué Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KRI-fo · «oculto» en griego.\nUn lugar tranquilo para hablar, hecho para que nadie esté mirando.';

  @override
  String get whyKryfoRoutedThroughTor => 'Enrutado por Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Por defecto, cada mensaje viaja por Tor, una cadena de repetidores. Nadie, ni nosotros ni tu red, puede ver con quién hablas ni dónde estás.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Cifrado de extremo a extremo';

  @override
  String get whyKryfoMessagesAreSealedWith => 'Los mensajes se sellan con claves que solo tienen tú y la persona con la que hablas. No podemos leerlos.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Ningún servidor guarda tu vida';

  @override
  String get whyKryfoNoAccountNoPhone => 'Sin cuenta, sin número de teléfono, sin un servidor central que guarde tus chats. Viven en este teléfono, cifrados en reposo.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Sin cuenta, sin número de teléfono, sin un servidor central que guarde tus chats. Viven en este ordenador, cifrados en reposo.';

  @override
  String get whyKryfoNothingLeaks => 'Nada se filtra';

  @override
  String get whyKryfoNoReceiptsTyping => 'Sin confirmaciones de lectura y sin subir ninguna lista de contactos. Que estás escribiendo solo lo ve la persona a quien escribes, directo por Tor, nunca a través de un servidor. La mayoría de las apps filtran metadatos. Kryfo está hecho para no hacerlo.';

  @override
  String get whyKryfoVerifyItIsReally => 'Verifica que de verdad es esa persona';

  @override
  String get whyKryfoCompareASafetyNumber => 'Compara un número de seguridad en persona o por un canal de confianza, para saber que nadie se está haciendo pasar por tu contacto.';

  @override
  String get whyKryfoTheHonestPart => 'La parte honesta';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'Kryfo está en fase alfa y no ha sido auditado. La criptografía es real, pero ningún experto externo la ha revisado todavía, así que todavía no confíes en él cuando tu seguridad dependa de ello.';

  @override
  String get cleanerLocation => 'Ubicación';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'ya vaciada por Android';

  @override
  String get cleanerPhoneModel => 'Modelo del teléfono';

  @override
  String get cleanerTimeTaken => 'Fecha y hora';

  @override
  String get cleanerSerialNumber => 'Número de serie';

  @override
  String get cleanerOwnerName => 'Propietario';

  @override
  String get cleanerHiddenThumbnail => 'Miniatura oculta';

  @override
  String get cleanerContentCredentials => 'Credenciales de contenido';

  @override
  String get cleanerHdrLayer => 'Capa HDR';

  @override
  String get cleanerDataAfterThePicture => 'Datos tras la imagen';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString campos más',
      one: '$countString campo más',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Cuatro palabras al azar valen más que una ingeniosa.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Demasiado corta. Al menos $countString caracteres.',
      one: 'Demasiado corta. Al menos $countString carácter.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Débil. Quien consiga el archivo puede probar contraseñas tan rápido como quiera.';

  @override
  String get lockWordsFairLongerIsStronger => 'Aceptable. Cuanto más larga, más fuerte.';

  @override
  String get lockWordsStrongFourRandomWords => 'Fuerte. Cuatro palabras al azar valen más que una ingeniosa.';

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
      other: '$countString metros',
      one: '$countString metro',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryFarFromAnyTown => 'Lejos de cualquier pueblo';

  @override
  String photoStoryNear(Object where) {
    return 'Cerca de $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'A unos $near km de $where';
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
  String get photoStoryNotAKindKryfo => 'Un tipo que Kryfo no sabe leer.';

  @override
  String get photoStorySoItWillNot => 'Así que no va a adivinar.';

  @override
  String get photoStoryThisFileIsDamaged => 'Este archivo está dañado o incompleto.';

  @override
  String get photoStoryKryfoCouldNotRead => 'Kryfo no pudo leerlo hasta el final.';

  @override
  String get photoStoryWhereItWasRecorded => 'Dónde se grabó';

  @override
  String get photoStoryWhereItWasTaken => 'Dónde se tomó';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Ubicación: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Altura sobre el nivel del mar: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Ubicación ocultada por Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'Android la vacía cuando se elige una foto de esta forma. Si la compartes con Kryfo desde tu galería, a menudo se conserva. La de tu galería puede que aún la tenga.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Ubicación: Android la vació antes de que Kryfo la viera';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Con qué se tomó';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Teléfono o cámara: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Cuándo se grabó';

  @override
  String get photoStoryToTheSecondWith => 'Al segundo, con la zona horaria';

  @override
  String get photoStoryToTheSecond => 'Al segundo';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Hora: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Objetivo';

  @override
  String photoStoryLens2(Object lens) {
    return 'Objetivo: $lens';
  }

  @override
  String get photoStorySoftware => 'Software';

  @override
  String photoStorySoftware2(Object software) {
    return 'Software: $software';
  }

  @override
  String get photoStorySerialNumber => 'Número de serie';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Número de serie: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Propietario';

  @override
  String photoStoryOwner(Object r) {
    return 'Propietario: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Miniatura oculta';

  @override
  String get photoStoryASmallCopyOf => 'Una copia pequeña de la imagen dentro del archivo. Puede mostrar lo que quitó un recorte';

  @override
  String get photoStoryMakerNotes => 'Notas del fabricante';

  @override
  String get photoStoryMakerNotesABlock => 'Notas del fabricante: un bloque que solo el fabricante puede leer';

  @override
  String get photoStoryEditingHistory => 'Historial de edición';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: historial de edición y etiquetas';

  @override
  String get photoStoryCaptions => 'Pies de foto';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: pies de foto y créditos';

  @override
  String get photoStoryComment => 'Comentario';

  @override
  String get photoStoryAWrittenComment => 'Un comentario escrito';

  @override
  String get photoStoryContentCredentials => 'Credenciales de contenido';

  @override
  String get photoStorySecondPicture => 'Segunda imagen';

  @override
  String get photoStoryASecondPictureInside => 'Una segunda imagen dentro del archivo';

  @override
  String get photoStoryMotionVideo => 'Video integrado';

  @override
  String get photoStoryAShortVideoInside => 'Un video corto dentro del archivo';

  @override
  String get photoStorySaveTime => 'Hora de guardado';

  @override
  String get photoStoryTheTimeItWas => 'La última vez que se guardó';

  @override
  String get photoStoryTimeStamps => 'Marcas de tiempo';

  @override
  String get photoStoryCreationTimeStamps => 'Marcas de tiempo de creación';

  @override
  String get photoStoryDataAfterThePicture => 'Datos tras la imagen';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Datos tras el final de la imagen: $countString bytes',
      one: 'Datos tras el final de la imagen: $countString byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Campo de texto: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Etiqueta de video: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Además: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ajustes de cámara (flash, enfoque, exposición)',
      one: '$countString ajuste de cámara (flash, enfoque, exposición)',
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
      other: '$countString campos más',
      one: '$countString campo más',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Ajustes de cámara';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Precisión de unos $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'Suficiente para encontrar la puerta.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'Suficiente para encontrar la calle.';

  @override
  String get photoStoryEnoughToFindTheArea => 'Suficiente para encontrar la zona.';

  @override
  String get photoStoryItKnowsWhereYou => 'Sabe dónde estabas.';

  @override
  String get photoStoryDownToTheBuilding => 'Hasta el edificio.';

  @override
  String get photoStoryAndroidHidTheLocation => 'Android ocultó la ubicación.';

  @override
  String get photoStoryTheOriginalMayStill => 'Puede que el original aún la lleve.';

  @override
  String get photoStoryNoLocationInThis => 'Esta no tiene ubicación.';

  @override
  String get photoStoryItStillSaysPlenty => 'Aun así dice mucho.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Esta no sabe nada.';

  @override
  String get photoStoryNothingToRemove => 'Nada que quitar.';

  @override
  String get qrPayloadOpensALink => 'ABRE UN ENLACE';

  @override
  String qrPayloadOpens(Object host) {
    return 'ABRE $host';
  }

  @override
  String get qrPayloadShowsANote => 'MUESTRA UNA NOTA';

  @override
  String get qrPayloadScanToJoin => 'ESCANEA PARA UNIRTE';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'ESCANEA PARA UNIRTE · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Un nombre de red tiene 32 caracteres como máximo.';

  @override
  String get qrPayloadAWiFiPassword => 'Una contraseña de Wi-Fi tiene al menos 8 caracteres.';

  @override
  String get qrPayloadSavesAContact => 'GUARDA UN CONTACTO';

  @override
  String get qrPayloadWritesAnEmail => 'ESCRIBE UN CORREO';

  @override
  String get qrPayloadThatDoesNotLook => 'Eso no parece una dirección de correo.';

  @override
  String get qrPayloadCallsANumber => 'LLAMA A UN NÚMERO';

  @override
  String get qrPayloadWritesAText => 'ESCRIBE UN SMS';

  @override
  String get qrPayloadOpensAMap => 'ABRE UN MAPA';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'La latitud va de -90 a 90, y la longitud de -180 a 180.';

  @override
  String get qrPayloadPayThisAddress => 'PAGA A ESTA DIRECCIÓN';

  @override
  String get qrPayloadABitcoinAddressIs => 'Una dirección de bitcoin solo tiene letras y dígitos.';

  @override
  String get qrPayloadTheAmountIsIn => 'La cantidad va en BTC, con hasta 8 decimales.';

  @override
  String vouchTextAnd(Object names, Object names2) {
    return '$names y $names2';
  }

  @override
  String vouchTextAndOtherYouKnow(Object names, Object names2, int rest) {
    final intl.NumberFormat restNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String restString = restNumberFormat.format(rest);

    String _temp0 = intl.Intl.pluralLogic(
      rest,
      locale: localeName,
      other: '$restString personas más que conoces',
      one: '$restString persona más que conoces',
    );
    return '$names, $names2 y $_temp0';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Avalado por $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Presentado por $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Esto comparte la dirección de $a con $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'Kryfo no pudo iniciarse';

  @override
  String get bootFailedThisIsAFault => 'Es un fallo de este dispositivo, no de la red. Tor no tiene nada que ver.';

  @override
  String get bootFailedKeysDidNotAnswer => 'El almacén de claves de tu teléfono dejó de responder. Cerrar y volver a abrir Kryfo suele arreglarlo.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'El almacén de claves de este ordenador dejó de responder. Cerrar y volver a abrir Kryfo suele arreglarlo.';

  @override
  String get bootFailedCloseAndReopen => 'Cerrar y volver a abrir Kryfo';

  @override
  String get bootFailedStillStuck => 'Si volver a intentarlo no ayuda';

  @override
  String get bootFailedRestoreBackup => 'Restaurar una copia de seguridad';

  @override
  String get bootFailedStartFresh => 'Empezar de cero';

  @override
  String get bootFailedStartFreshTitle => '¿Empezar de cero?';

  @override
  String get bootFailedStartFreshLine => 'Esto borra todo lo que Kryfo guarda en este teléfono: chats, contactos, archivos, chats ocultos y tus tres palabras. Una copia de seguridad guardada en otro sitio no se toca.';

  @override
  String get bootFailedStartFreshLineDesk => 'Esto borra todo lo que Kryfo guarda en este ordenador: chats, contactos, archivos, chats ocultos y tus tres palabras. Una copia de seguridad guardada en otro sitio no se toca.';

  @override
  String get bootFailedStartFreshNext => 'Continuar';

  @override
  String get bootFailedStartFreshSure => '¿Borrar todo en este teléfono?';

  @override
  String get bootFailedStartFreshSureDesk => '¿Borrar todo en este ordenador?';

  @override
  String get bootFailedStartFreshSureLine => 'No se puede deshacer. Kryfo se cierra y se abre de nuevo como recién instalado.';

  @override
  String get bootFailedStartFreshYes => 'Borrar y empezar de cero';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Kryfo no sabe leer ese enlace';

  @override
  String kryfoLinkTextAdd(Object who) {
    return '¿Añadir a $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Es una invitación para hablar con $who. Añade a esta persona solo si sabes de dónde viene el enlace.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Añadir';

  @override
  String get kryfoLinkTextNotNow => 'Ahora no';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'Ya tienes a $who';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Llamas $who a alguien de tus chats. Este enlace es de otra persona. Añádela solo si sabes de dónde viene.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Unirse a $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Enlace de Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Añadir a $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Sala efímera';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Esta sala se cerró';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Se cierra en $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Se cierra en $time · hasta $capString personas',
      one: 'Se cierra en $time · hasta $capString persona',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Unirse';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Entras con una clave creada para esta sala. Nadie dentro ve tus tres palabras.';

  @override
  String get linkStubFetchedOverTorBy => 'Vía Tor · lo obtuvo tu dispositivo';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Vía Tor · lo obtuvo su dispositivo';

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
  String get mediaBubblesFile => 'ARCHIVO';

  @override
  String get mediaBubblesAudioUnavailable => 'Audio no disponible';

  @override
  String get mediaBubblesHidden => 'Oculto';

  @override
  String get mediaBubblesPlaying => 'Reproduciendo';

  @override
  String get mediaBubblesSendPhoto => 'Enviar foto';

  @override
  String get mediaBubblesAddACaption => 'Añade un comentario…';

  @override
  String get motionStandby => 'EN ESPERA';

  @override
  String get motionConnecting => 'CONECTANDO';

  @override
  String get motionBuilding => 'CONSTRUYENDO';

  @override
  String get motionPublishing => 'PUBLICANDO';

  @override
  String get motionReady => 'LISTO';

  @override
  String get motionPreparingToConnect => 'Preparando la conexión';

  @override
  String get motionFindingAPrivatePath => 'Buscando un camino privado';

  @override
  String get motionCarvingThePath => 'Abriendo el camino';

  @override
  String get motionAnnouncingYourArrival => 'Anunciando tu llegada';

  @override
  String get motionYouReAnonymous => 'Estás en el anonimato';

  @override
  String get motionReadyToChat => 'Listo para chatear';

  @override
  String get motionTorIsStartingIn => 'Tor se está iniciando en segundo plano. Este gráfico se ilumina a medida que se forma la conexión.';

  @override
  String get motionMakingAFreshRoute => 'Creando una ruta nueva a través de repetidores anónimos.';

  @override
  String get motionBouncingThroughRelaysSo => 'Saltando entre repetidores para que nadie pueda rastrearlo hasta ti.';

  @override
  String get motionTellingTheNetworkYou => 'Avisando a la red de que estás en línea, sin revelar dónde.';

  @override
  String get motionYourIpIsHidden => 'Tu IP está oculta. Solo quien tenga tu Kryfo puede contactarte.';

  @override
  String get motionAddressFinishing => 'Los mensajes ya salen por Tor. Tu dirección privada termina de prepararse en segundo plano.';

  @override
  String get motionBuilding2 => 'construyendo';

  @override
  String get motionOpen => 'abierto';

  @override
  String get motionLive => 'activo';

  @override
  String motionCircuit(Object circuit) {
    return 'Circuito · *$circuit*';
  }

  @override
  String get motionDelivered => 'Entregado';

  @override
  String get motionSent => 'Enviado';

  @override
  String get motion1Hop => '1 salto';

  @override
  String get motion3Hops => '3 saltos';

  @override
  String get movedStripThisKryfoHasMoved => 'Este Kryfo se mudó a otro dispositivo. Nada de lo que se envíe desde aquí le llega a nadie.';

  @override
  String get navBarChats => 'Chats';

  @override
  String get navBarTools => 'Herramientas';

  @override
  String get navBarSupport => 'Apoyar';

  @override
  String get navBarMe => 'Yo';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Preparando tu invitación';

  @override
  String get pairCodePanelYourInviteIsNot => 'Tu invitación aún no está lista';

  @override
  String get pairCodePanelWorking => 'Trabajando';

  @override
  String get pairCodePanelBurned => 'Ese código desapareció. Crea uno nuevo cuando estén listos.';

  @override
  String get pairCodePanelCodeCopied => 'Código copiado';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Desaparece en $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'La otra persona toca añadir, elige código y los escribe.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Mensajes fijados · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Mensajes fijados';

  @override
  String get pinsPhoto => 'Foto';

  @override
  String get pinsVoiceMessage => 'Mensaje de voz';

  @override
  String get pinsMessage => 'Mensaje';

  @override
  String pinsToday(Object hm) {
    return 'Hoy · $hm';
  }

  @override
  String get pinsPinned => 'Fijado';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength de $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Aún no hay nada fijado. Mantén presionado un mensaje y elige Fijar, y quedará aquí para todos en el chat.';

  @override
  String get pinsJump => 'Ir';

  @override
  String get pinsUnpin => 'Dejar de fijar';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · obtenido vía Tor';
  }

  @override
  String get previewStripDropThePreview => 'Quitar la vista previa';

  @override
  String get previewStripAddPreview => 'Añadir vista previa';

  @override
  String get previewStripFetchingOverTor => 'Obteniendo vía Tor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Sin atajos, sin rastros';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'La red que protege tu privacidad se está preparando';

  @override
  String get torBootSplashMadeOnThisPhone => 'Hecho en este teléfono. No se envía nada a ningún sitio.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Hecho en este ordenador. No se envía nada a ningún sitio.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'El primer arranque tarda un poco · solo al iniciar';

  @override
  String get torBootSplashTakingLonger => 'Esto está tardando más de lo normal';

  @override
  String get torBootSplashHopEntry => 'Entrada';

  @override
  String get torBootSplashHopMiddle => 'Medio';

  @override
  String get torBootSplashHopExit => 'Salida';

  @override
  String get videoBubbleNothingHereOpensThat => 'Nada aquí puede abrirlo · se comparte en su lugar';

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
  String get notificationsChannelName => 'Mensajes';

  @override
  String get cameraClose => 'Cerrar';

  @override
  String get cameraFlash => 'Flash';

  @override
  String get cameraPhoto => 'Foto';

  @override
  String get cameraVideo => 'Video';

  @override
  String get cameraRetake => 'Repetir';

  @override
  String get seenIntroductions => 'Presentaciones';

  @override
  String get donateAddress => 'Dirección';

  @override
  String get donateCopy => 'Copiar';

  @override
  String get donateDone => 'Listo';

  @override
  String get donateTierSupporter => 'Colaborador';

  @override
  String get donateTierPatron => 'Mecenas';

  @override
  String get donateTierGuardian => 'Guardián';

  @override
  String get chatBlock => 'Bloquear';

  @override
  String get chatDecline => 'Rechazar';

  @override
  String get chatAccept => 'Aceptar';

  @override
  String get bridgesConnecting => 'Conectando';

  @override
  String get restoreMade => 'Creada';

  @override
  String get restoreContacts => 'Contactos';

  @override
  String get restoreMessages => 'Mensajes';

  @override
  String get restoreAttachments => 'Adjuntos';

  @override
  String get restoreHiddenChats => 'Chats ocultos';

  @override
  String get restoreHiddenFollow => 'Tus chats ocultos, con un nuevo PIN de chats ocultos que elegirás al final.';

  @override
  String get restoreChooseHiddenPin => 'Esta copia guarda chats ocultos. Elige un PIN de chats ocultos para ellos.';

  @override
  String get restoreHiddenLockFirst => 'Los chats ocultos necesitan el bloqueo de la app, así que primero Kryfo recibe un PIN propio.';

  @override
  String get profileIdentity => 'Identidad';

  @override
  String get avatarPickerShape => 'Forma';

  @override
  String get avatarPickerColour => 'Color';

  @override
  String get avatarPickerTurn => 'Girar';

  @override
  String avatarPickerOption(String what, int n, int count) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String nString = nNumberFormat.format(n);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$what, $nString de $countString';
  }

  @override
  String get avatarPickerYourInitial => 'Tu inicial';

  @override
  String get transportStatus => 'Estado';

  @override
  String get transportBootstrap => 'Arranque';

  @override
  String get transportNetwork => 'Red';

  @override
  String get transportConnectivity => 'Conectividad';

  @override
  String get transportRelays => 'Repetidores';

  @override
  String get transportTraffic => 'Tráfico';

  @override
  String get transportContacts => 'Contactos';

  @override
  String get transportKnown => 'Conocidos';

  @override
  String get transportListening => 'Escuchando';

  @override
  String get transportMemory => 'Memoria';

  @override
  String get settingsConnected => 'Conectado';

  @override
  String get settingsOn => 'Activado';

  @override
  String get settingsOff => 'Desactivado';

  @override
  String get settingsPaused => 'En pausa';

  @override
  String get settingsCoverFast => 'En pausa en modo Rápido';

  @override
  String get settingsCoverAlwaysOn => 'Necesita Siempre activo';

  @override
  String get settingsCoverSaver => 'En pausa con Ahorro de datos';

  @override
  String get settingsCoverPush => 'En pausa un tiempo tras push';

  @override
  String get settingsCoverOffline => 'En pausa sin conexión';

  @override
  String get settingsCoverStarting => 'Iniciando…';

  @override
  String get settingsCoverStartingLine => 'Esperando a que nuestros servidores estén listos';

  @override
  String get coverInfoLabel => 'Sobre el tráfico de cobertura ligero';

  @override
  String get coverInfoBody => 'Envía pequeños mensajes de relleno a tu propia bandeja de entrada mientras usas Kryfo, para que tus mensajes reales sean más difíciles de detectar.';

  @override
  String get coverInfoRunsWhen => 'Funciona cuando:';

  @override
  String get coverInfoPrivate => 'El modo Privado está activo';

  @override
  String get coverInfoSaverOff => 'El Ahorro de datos está desactivado';

  @override
  String get coverInfoOpen => 'Kryfo está abierto (o en la bandeja en PC)';

  @override
  String get coverInfoGotIt => 'Entendido';

  @override
  String get coverInfoMet => 'Sí';

  @override
  String get coverInfoNotMet => 'Ahora no';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsSecurity => 'Seguridad';

  @override
  String get settingsBackup => 'Copia de seguridad';

  @override
  String get settingsProtectBackup => 'Copia de seguridad';

  @override
  String get settingsBackupNotYet => 'Todavía no';

  @override
  String get settingsBackupToday => 'Hoy';

  @override
  String get settingsBackupYesterday => 'Ayer';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count días',
      one: 'Hace $count día',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Voz';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get wallpaperGradients => 'Degradados';

  @override
  String get wallpaperPatterns => 'Patrones';

  @override
  String get wallpaperMoods => 'Ambientes';

  @override
  String get confirmSheetKeep => 'Conservar';

  @override
  String get confirmSheetSave => 'Guardar';

  @override
  String get confirmSheetCancel => 'Cancelar';

  @override
  String get bridgesFoundAVolunteer => 'Voluntario encontrado, conectando';

  @override
  String get bridgesScanABridgeCode => 'Escanear un código de puente';

  @override
  String get settingsBridgesForNetworksThat => 'Puentes, para redes que bloquean Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'No se pudo contactar con el Proyecto Tor';

  @override
  String get torBootSplashConnect => 'Conectar';

  @override
  String get bridgesOffline => 'Sin conexión';

  @override
  String get bridgesNothingGotThrough => 'Nada consiguió pasar';

  @override
  String get bridgesPasteABridge => 'Pegar un puente';

  @override
  String get bridgesKryfoCanAskThe => 'Kryfo puede pedir un puente al Proyecto Tor para sortear el bloqueo.';

  @override
  String get bridgesNotNeededRightNow => 'No hace falta ahora';

  @override
  String get bridgesBuiltInBridges => 'Puentes integrados';

  @override
  String get bridgesKryfoCanGetAround => 'Kryfo ya puede sortear los bloqueos de Tor';

  @override
  String get bridgesThatSNotABridge => 'Eso no es una línea de puente';

  @override
  String get transportBridgeError => 'Último error';

  @override
  String get bridgesDirect => 'Directo';

  @override
  String get bridgesAskingTheTorProject => 'Preguntando al Proyecto Tor qué funciona aquí…';

  @override
  String get bridgesNoneOfTheseAre => 'Ninguna de estas es una línea de puente que Kryfo entienda.';

  @override
  String get bridgesAutomatic => 'Automático';

  @override
  String get bridgesStraightToTor => 'Directo a Tor, sin necesidad de puente';

  @override
  String get bridgesKryfoConnectsAsSoon => 'Kryfo se conecta en cuanto vuelvas a tener conexión.';

  @override
  String get bridgesMore => 'Más';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Probando otra forma… ($attempt de $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Buscando un voluntario';

  @override
  String get bridgesFastestWhereTorIsnt => 'Lo más rápido si Tor no está bloqueado. Kryfo nunca se conecta fuera de Tor.';

  @override
  String get transportBridgePhase => 'Fase';

  @override
  String get bridgesAsleepBetweenCheckIns => 'En reposo entre consultas';

  @override
  String get bridgesThroughABridge => 'A través de un puente';

  @override
  String get bridgesAskingForAFreshBridge => 'Pidiendo al Proyecto Tor un puente nuevo';

  @override
  String get bridgesBuiltIn => 'integrado';

  @override
  String get bridgesPasteOrScanALineDesk => 'Pega una línea del Proyecto Tor o de alguien de confianza.';

  @override
  String get bridgesDetails => 'Detalles';

  @override
  String get transportBridgeMode => 'Puentes';

  @override
  String get bridgesYourBridgeCouldNot => 'Tu puente no pudo iniciarse';

  @override
  String get bridgesKryfoStaysOfflineRather => 'Kryfo prefiere quedarse sin conexión antes que conectarse sin él.';

  @override
  String get bridgesSignInToThisWifi => 'Inicia sesión en este Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'Esta red pide iniciar sesión primero. En cuanto entres, Kryfo se conecta.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Esta red pide iniciar sesión primero. Inicia sesión desde tu navegador o revisa la conexión de red del ordenador. En cuanto entres, Kryfo se conecta.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Esperando inicio de sesión en el Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Abrir ajustes de Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Usando puentes integrados';

  @override
  String get bridgesUsingSnowflake => 'Usando Snowflake';

  @override
  String get bridgesUsingTorProject => 'Usando puentes del Proyecto Tor';

  @override
  String get bridgesBridgeRemoved => 'Puente quitado';

  @override
  String get bridgesUndo => 'Deshacer';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Quitar puente $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Activar automático';

  @override
  String get bridgesPasteABridgeLine => 'Pega una línea de puente';

  @override
  String get bridgesInUse => 'En uso';

  @override
  String get bridgesPasteTheLineThey => 'Pega una línea de puente o escanea su código. Usa líneas del Proyecto Tor o de personas que conoces.';

  @override
  String get bridgesYouReOnAMode => 'Tu modo no usa Tor. Estas opciones se aplican cuando vuelvas a él.';

  @override
  String get bridgesPasteOrScanALine => 'Pega o escanea una línea del Proyecto Tor o de alguien de confianza.';

  @override
  String get bridgesNothingYet => 'Nada aún';

  @override
  String get torBootSplashIfTorIsBlocked => 'Si Tor está bloqueado o vigilado donde estás, Kryfo puede arrancar a través de un puente.';

  @override
  String get bridgesScanACode => 'Escanear un código';

  @override
  String get bridgesSwitchToAutomatic => 'Cambiar a automático';

  @override
  String get bridgesClockWrong => 'La fecha o la hora de tu teléfono parecen incorrectas';

  @override
  String get bridgesClockWrongDesk => 'La fecha o la hora de tu ordenador parecen incorrectas';

  @override
  String get bridgesClockWrongFix => 'Corrígelas en los ajustes del teléfono.';

  @override
  String get bridgesClockWrongFixDesk => 'Corrígelas en los ajustes del ordenador.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Aquí Tor está bloqueado o vigilado';

  @override
  String get torBootSplashStartThroughABridge => 'Arrancar a través de un puente';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Aquí Kryfo nunca intenta Tor directamente. Encuentra un puente que funcione, o eliges el tuyo en el siguiente paso.';

  @override
  String get bridgesTryingAnotherWay => 'Probando otra forma…';

  @override
  String get bridgesFindingAWayIn => 'Buscando una forma de entrar…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Pasa por la computadora de un voluntario. Difícil de bloquear, lento al arrancar.';

  @override
  String get bridgesTorSeemsBlocked => 'Parece que Tor está bloqueado en esta red';

  @override
  String get bridgesTorIsBlockedOnThis => 'Tor está bloqueado en esta red';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo no pudo leer $countString de estas líneas',
      one: 'Kryfo no pudo leer $countString de estas líneas',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, sin puente';

  @override
  String get bridgesKryfoFindsAWay => 'Kryfo encuentra una forma que funcione donde estés.';

  @override
  String get bridgesTorVpnLine => 'Dentro de una VPN de Tor como Orbot, Kryfo empieza con un puente.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Este puente no consigue pasar';

  @override
  String get bridgesBridgesTheTorProject => 'Puentes que te dio antes el Proyecto Tor.';

  @override
  String get bridgesConnectingDots => 'Conectando…';

  @override
  String get bridgesNotNow => 'Ahora no';

  @override
  String get bridgesObfs4BridgesThatCome => 'Puentes que vienen con Kryfo (obfs4). Rápidos de probar, a menudo bloqueados.';

  @override
  String get bridgesYourNetworkMayBe => 'Puede que tu red esté limitada';

  @override
  String get bridgesCheckingForMessages => 'Buscando mensajes…';

  @override
  String get bridgesSavedLines => 'Líneas guardadas';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Pega una línea de puente. Usa líneas del Proyecto Tor o de personas que conoces.';

  @override
  String get bridgesPastedLower => 'pegado';

  @override
  String get bridgesAlmostThere => 'Ya casi';

  @override
  String get bridgesUseThisBridge => 'Usar este puente';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usar estos $countString puentes',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Método';

  @override
  String get bridgesPointAtTheBridge => 'Apunta al código QR del puente';

  @override
  String get bridgesConnectingThroughYourBridge => 'Conectando a través de tu puente…';

  @override
  String get bridgesThisLineIsTooLong => 'Esta línea es demasiado larga para Tor.';

  @override
  String get bridgesAutomaticFindsAWay => 'Automático encuentra una forma por sí solo cuando Tor está bloqueado. Para encontrar un puente, Kryfo puede preguntar al Proyecto Tor, si estás de acuerdo.';

  @override
  String get bridgesFromTheTorProjectLower => 'del Proyecto Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'Los puentes pueden dejar de funcionar sin aviso. Automático puede encontrar otra forma.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Cuando Tor está bloqueado, Automático pregunta al Proyecto Tor qué funciona en tu país.';

  @override
  String get bridgesPlainAdvice => 'Kryfo elige los puentes automáticamente. Snowflake y WebTunnel funcionan en la mayoría de lugares. Si uno no conecta, prueba otro, consigue un puente privado del Proyecto Tor o pide a un amigo una línea de puente.';

  @override
  String get bridgesPrivateHint => '¿No conecta automáticamente? Consigue un puente privado del Proyecto Tor y pégalo abajo.';

  @override
  String get bridgesPrivateWebsite => 'Sitio web';

  @override
  String get bridgesPrivateEmail => 'Correo';

  @override
  String get bridgesPrivateEmailFrom => 'Envíalo desde Gmail o Riseup';

  @override
  String bridgesPrivateCopy(Object what) {
    return 'Copiar $what';
  }

  @override
  String bridgesPrivateCopied(Object what) {
    return '$what copiado';
  }

  @override
  String bridgesPrivateOpen(Object what) {
    return 'Abrir $what';
  }

  @override
  String get bridgesWatchedTitle => 'Mi red está vigilada';

  @override
  String get bridgesWatchedLine => 'Kryfo nunca prueba Tor sin un puente.';

  @override
  String get bridgesWatchedFastCost => 'Tu red puede ver que usas Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Tu red puede ver que usas Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Ahora en Automático, así Tor siempre empieza con un puente';

  @override
  String get bridgesAskTorProject => 'Preguntar al Proyecto Tor';

  @override
  String get bridgesTooLongForTor => 'Demasiado larga para Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'Kryfo no puede usar esta línea';

  @override
  String get bridgesTryAutomatic => 'Probar automático';

  @override
  String get bridgesNoInternet => 'Sin internet';

  @override
  String get bridgesConnection => 'Conexión';

  @override
  String get bridgesGetABridge => 'Conseguir un puente';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageMatchPhone => 'Como el teléfono';

  @override
  String get languageMatchPhoneDesk => 'Como el sistema';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Como el teléfono ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Como el sistema ($language)';
  }

  @override
  String get languageRedrawLine => 'Kryfo se vuelve a dibujar en el nuevo idioma y se abre en tus chats.';

  @override
  String languageButton(Object language) {
    return 'Idioma: $language';
  }

  @override
  String get androidServiceTitle => 'Kryfo está activo';

  @override
  String get androidServiceText => 'Tu línea cifrada sigue abierta para que lleguen los mensajes';

  @override
  String get androidChannelName => 'Manteniendo la conexión';

  @override
  String get androidChannelDescription => 'Mantiene Kryfo conectado para que los mensajes cifrados lleguen mientras está cerrado. Desactivarlo detiene la entrega.';

  @override
  String get videoViewerPlay => 'Reproducir';

  @override
  String get videoViewerPause => 'Pausa';

  @override
  String get videoViewerPlayAgain => 'Volver a reproducir';

  @override
  String get videoViewerCannotPlay => 'Este teléfono no puede reproducir este video aquí.';

  @override
  String get videoViewerCannotPlayDesk => 'Este ordenador no puede reproducir este video aquí.';

  @override
  String get videoViewerOpenElsewhere => 'Abrir en otra app';

  @override
  String get photoKnowsLookedFor => 'Buscamos';

  @override
  String get photoKnowsNotInIt => 'No está';

  @override
  String get languageNameEn => 'Inglés';

  @override
  String get languageNameDe => 'Alemán';

  @override
  String get languageNameFr => 'Francés';

  @override
  String get languageNameEs => 'Español';

  @override
  String get languageNamePt => 'Portugués (Brasil)';

  @override
  String get languageNameIt => 'Italiano';

  @override
  String get languageNameRu => 'Ruso';

  @override
  String get languageNameUk => 'Ucraniano';

  @override
  String get languageNameTr => 'Turco';

  @override
  String get languageNameZh => 'Chino (simplificado)';

  @override
  String get languageNameZhHant => 'Chino (tradicional)';

  @override
  String get languageNameVi => 'Vietnamita';

  @override
  String get languageNameId => 'Indonesio';

  @override
  String get languageNameFa => 'Persa';

  @override
  String get languageNameAr => 'Árabe';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNamePl => 'Polaco';

  @override
  String get languageNameJa => 'Japonés';

  @override
  String get languageNameKo => 'Coreano';

  @override
  String get languageNameBn => 'Bengalí';

  @override
  String get languageNameMy => 'Birmano';

  @override
  String get languageNameUr => 'Urdu';

  @override
  String get languageNameAm => 'Amárico';

  @override
  String get languageLaterLine => 'Puedes cambiarlo cuando quieras en ajustes.';

  @override
  String get plusAdd => 'Añadir al chat';

  @override
  String get plusPhotos => 'Fotos y vídeos';

  @override
  String get plusFile => 'Archivo';

  @override
  String get plusIntroduce => 'Presentar a alguien';

  @override
  String get plusSendFile => 'Enviar un archivo';

  @override
  String get pollAttach => 'Encuesta';

  @override
  String get pollNewTitle => 'Nueva encuesta';

  @override
  String get pollQuestionHint => 'Pregunta algo al grupo';

  @override
  String get pollOptionsLabel => 'Opciones';

  @override
  String pollOptionHint(Object n) {
    return 'Opción $n';
  }

  @override
  String get pollAddOption => 'Añadir una opción';

  @override
  String get pollMaxLine => 'Doce opciones como máximo.';

  @override
  String get pollMultiple => 'Varias respuestas';

  @override
  String get pollMultipleLine => 'Se puede elegir más de una.';

  @override
  String get pollSend => 'Enviar encuesta';

  @override
  String get pollKind => 'Encuesta';

  @override
  String get pollKindMulti => 'Encuesta · varias respuestas';

  @override
  String get pollKindClosed => 'Resultado final';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '$count voto',
      zero: 'Aún no hay votos',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Votar';

  @override
  String get pollTakeBack => 'Retirar mi voto';

  @override
  String get pollClose => 'Cerrar encuesta';

  @override
  String get pollCloseTitle => '¿Cerrar esta encuesta?';

  @override
  String get pollCloseLine => 'Todos verán el resultado final y nadie podrá votar después.';

  @override
  String get pollCloseYes => 'Cerrarla';

  @override
  String pollPreview(Object question) {
    return 'Encuesta: $question';
  }

  @override
  String get pollWhoVoted => 'Quién votó';

  @override
  String get pollNobody => 'Nadie todavía';

  @override
  String get pollYou => 'Tú';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Elige una';

  @override
  String get pollPickSeveral => 'Elige una o más';

  @override
  String get searchHint => 'Buscar en chats y mensajes';

  @override
  String get searchFilterAll => 'Todo';

  @override
  String get searchFilterPhotos => 'Fotos';

  @override
  String get searchFilterVideos => 'Vídeos';

  @override
  String get searchFilterFiles => 'Archivos';

  @override
  String get searchFilterLinks => 'Enlaces';

  @override
  String get searchChats => 'Chats';

  @override
  String get searchMessages => 'Mensajes';

  @override
  String get searchIntroTitle => 'Busca en tus chats';

  @override
  String get searchIntroLine => 'Nombres, palabras, fotos, archivos y enlaces. La búsqueda ocurre en este teléfono y no envía nada a ningún sitio.';

  @override
  String get searchIntroLineDesk => 'Nombres, palabras, fotos, archivos y enlaces. La búsqueda ocurre en este ordenador y no envía nada a ningún sitio.';

  @override
  String get searchNothing => 'No se encontró nada';

  @override
  String get searchNothingLine => 'Prueba con otra palabra u otro filtro.';

  @override
  String searchMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '$count resultado',
    );
    return '$_temp0';
  }

  @override
  String searchMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más',
      one: '$count más',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Añadiendo mensajes antiguos · $share';
  }

  @override
  String get searchClear => 'Borrar';

  @override
  String get handleShowInSearch => 'Mostrarme en la búsqueda';

  @override
  String handleShownAs(Object name) {
    return 'Se muestra como $name';
  }

  @override
  String get handleNameInSearch => 'Nombre en la búsqueda';

  @override
  String get handleNameInSearchLine => 'Opcional. Aparece junto a tu nombre de usuario cuando alguien busca. Cualquiera puede encontrar este nombre de usuario y escribirte.';

  @override
  String get handleNameHint => 'Tu nombre, o déjalo vacío';

  @override
  String get handleShowMe => 'Mostrarme';

  @override
  String get handleSearchOff => 'Ya no estás en la búsqueda';

  @override
  String handleSearchOn(Object handle) {
    return 'Estás en la búsqueda como @$handle';
  }

  @override
  String get handleRegistryFailed => 'No se pudo contactar con el registro.\nInténtalo de nuevo en un minuto.';

  @override
  String get handleStillReaching => 'Todavía contactando con el registro.\nPor Tor puede tardar un rato.';

  @override
  String get handleSearchNeedsTor => 'La búsqueda por nombre de usuario necesita Tor. Mientras tanto, añade por QR o enlace.';

  @override
  String get handleNeedsTor => 'Los nombres de usuario van por Tor.\nFuncionan en cuanto Tor se conecte.';

  @override
  String get handleRegistryBusy => 'El registro está ocupado.\nInténtalo de nuevo en un minuto.';

  @override
  String get handleRefusedFull => 'El registro dijo que no: ahora está lleno.';

  @override
  String get handleRefusedOlder => 'El registro dijo que no: ya tiene un cambio más reciente.\nRevisa la hora e inténtalo de nuevo.';

  @override
  String get handleRefusedBadInvite => 'El registro dijo que no: no pudo leer tu invitación.';

  @override
  String get handleRefusedNotYourInvite => 'El registro dijo que no: la invitación no es de tu clave.';

  @override
  String get handleRefusedUpdate => 'El registro dijo que no: esta versión de Kryfo es demasiado antigua.\nActualiza Kryfo para usar nombres de usuario.';

  @override
  String get handleRefused => 'El registro dijo que no.';

  @override
  String get handleGetABridge => 'Conseguir un puente';

  @override
  String get handleCheckClock => 'Revisa la fecha y la hora del teléfono y vuelve a intentarlo.';

  @override
  String get handleCheckClockDesk => 'Revisa la fecha y la hora del ordenador y vuelve a intentarlo.';

  @override
  String get searchPeople => 'Personas';

  @override
  String searchPeopleAsk(Object query) {
    return 'Buscar «$query» entre los nombres de usuario públicos';
  }

  @override
  String get searchPeopleLine => 'Se pregunta por Tor. El registro no guarda constancia.';

  @override
  String get searchPeopleNone => 'Ningún nombre de usuario público coincide';

  @override
  String get searchPeopleOffline => 'Tor aún no está listo';

  @override
  String get searchPeopleBusy => 'Demasiadas búsquedas ahora. Inténtalo en un momento.';

  @override
  String get searchPeopleUnreachable => 'No se pudo contactar con el registro';

  @override
  String get peopleVerified => 'Nombre de usuario verificado';

  @override
  String get peopleAdd => 'Añadir';

  @override
  String peopleFingerprint(Object fp) {
    return 'Huella de la clave · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Comprueba que coincide con lo que ve la otra persona en su app.';

  @override
  String get peopleAdding => 'Añadiendo…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Nadie ha reservado $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Ese nombre de usuario ya está en uso';

  @override
  String get pinPickDifferent => 'Elige otro PIN';

  @override
  String get lockFingerAfterPin => 'Escribe tu PIN una vez para volver a usar tu huella.';

  @override
  String get lockFingerLockedOut => 'Demasiados intentos con la huella. Usa tu PIN, o desbloquea el teléfono una vez con su propio bloqueo de pantalla para volver a usar la huella.';

  @override
  String get lockFingerRefused => 'Tu teléfono no quiso mantener el desbloqueo con huella para Kryfo, así que está desactivado. Tu PIN sigue funcionando.';

  @override
  String get lockFingerTryAgain => 'Tu teléfono estaba ocupado en ese momento. Vuelve a probar con tu huella o usa tu PIN.';

  @override
  String get pinsFingerRefused => 'Tu teléfono no permitió activar el desbloqueo con huella para Kryfo. Tu PIN sigue funcionando.';

  @override
  String get pinsAdvanced => 'Protección avanzada';

  @override
  String get pinsAdvancedLine => 'Para cuando alguien te obliga a desbloquear el teléfono.';

  @override
  String get pinsAdvancedLineDesk => 'Para cuando alguien te obliga a desbloquear el ordenador.';

  @override
  String get pinsWipeLine => 'Escrito en la pantalla de bloqueo, borra Kryfo de este teléfono.';

  @override
  String get pinsWipeLineDesk => 'Escrito en la pantalla de bloqueo, borra Kryfo de este ordenador.';

  @override
  String get pinsDecoyPin => 'PIN señuelo';

  @override
  String get pinsDecoyLine => 'Abre un Kryfo vacío, como recién instalado.';

  @override
  String get pinsChangeDecoyPin => 'Cambiar PIN señuelo';

  @override
  String get pinsRemoveTheDecoyPin => '¿Quitar el PIN señuelo?';

  @override
  String get pinsTheDecoyGoes => 'El Kryfo vacío que abre desaparece con él.';

  @override
  String get pinsTurnOffWithDecoy => 'Todos los PIN desaparecen, y con ellos el señuelo, su Kryfo y cualquier chat oculto. Cualquiera que tenga tu teléfono abrirá Kryfo como si fuera tú.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Todos los PIN desaparecen, y con ellos el señuelo, su Kryfo y cualquier chat oculto. Cualquiera que use tu ordenador abrirá Kryfo como si fuera tú.';

  @override
  String get pinsHowThisWorks => 'Cómo funciona';

  @override
  String get flowEnterYourPin => 'Escribe tu PIN';

  @override
  String get flowEnterYourPinLine => 'El que abre Kryfo.';

  @override
  String get flowWipeTitle => 'Un PIN de borrado';

  @override
  String get flowWipe1 => 'Escrito en la pantalla de bloqueo en lugar de tu PIN, borra Kryfo de este teléfono y lo cierra. Para quien esté mirando, la app simplemente se detuvo.';

  @override
  String get flowWipe1Desk => 'Escrito en la pantalla de bloqueo en lugar de tu PIN, borra Kryfo de este ordenador y lo cierra. Para quien esté mirando, la app simplemente se detuvo.';

  @override
  String get flowWipe2 => 'Se lleva cada chat y tu identidad, y el señuelo si lo tienes.';

  @override
  String get flowWipeChoose => 'Elige un PIN de borrado';

  @override
  String get flowWipeDone => 'PIN de borrado listo';

  @override
  String get flowWipeDoneLine => 'Nada en la pantalla de bloqueo muestra que existe.';

  @override
  String get flowDecoyTitle => 'Un PIN señuelo';

  @override
  String get flowDecoy1 => 'Abre un Kryfo vacío, como recién instalado.';

  @override
  String get flowDecoyFinger => 'Mientras haya un PIN señuelo, esta app se abre solo con tu PIN. Si la huella está activada en el señuelo, un dedo abre el señuelo, nunca esta app.';

  @override
  String get flowDecoyDigits => 'Usa el mismo número de dígitos que tu PIN, porque quien mire puede contar los puntos.';

  @override
  String get flowDecoyShade => 'Las notificaciones que ya están en el panel ya se vieron. Mientras el señuelo esté abierto, no aparece ninguna nueva.';

  @override
  String get flowDecoyShadeDesk => 'Las notificaciones que ya están en la pantalla ya se vieron. Mientras el señuelo esté abierto, no aparece ninguna nueva.';

  @override
  String get flowDecoyChoose => 'Elige un PIN señuelo';

  @override
  String get flowDecoyDone => 'PIN señuelo listo';

  @override
  String get flowDecoyDoneLine => 'Escríbelo en la pantalla de bloqueo para abrir el Kryfo vacío. Para salir, cambia a otra app y escribe tu PIN.';

  @override
  String get flowLaw => 'En algunos países, negarse a desbloquear un teléfono u ocultar datos a las autoridades es un delito en sí mismo. Conoce la ley de los lugares a los que viajas.';

  @override
  String get flowLawDesk => 'En algunos países, negarse a desbloquear un dispositivo u ocultar datos a las autoridades es un delito en sí mismo. Conoce la ley de los lugares a los que viajas.';

  @override
  String get howWipe => 'Escrito en la pantalla de bloqueo, el PIN de borrado borra cada chat, tu identidad y cualquier señuelo, y luego cierra Kryfo. Funciona incluso mientras el teclado está bloqueado tras intentos fallidos.';

  @override
  String get howDecoy => 'El PIN señuelo abre un segundo Kryfo, vacío, con sus propias tres palabras. Los mensajes a tu Kryfo real siguen llegando por debajo, en silencio. Para salir del señuelo, cambia a otra app y escribe tu PIN.';

  @override
  String get flowNotSet => 'No se pudo poner. Inténtalo de nuevo.';

  @override
  String get pinsHiddenChats => 'Chats ocultos';

  @override
  String get pinsHiddenLine => 'Los chats que elijas quedan fuera de la vista hasta que escribas tu PIN de chats ocultos: ni en la lista, ni en la búsqueda, sin notificaciones.';

  @override
  String get pinsSetUp => 'Configurar';

  @override
  String get pinsChangeHiddenPin => 'Cambiar PIN de chats ocultos';

  @override
  String get pinsHideMoreChats => 'Ocultar más chats';

  @override
  String get pinsRemoveHiddenChats => 'Quitar chats ocultos';

  @override
  String get pinsRemoveHiddenTitle => '¿Quitar los chats ocultos?';

  @override
  String get pinsRemoveHiddenLine => 'Vuelven a tu lista de chats, y el PIN de chats ocultos deja de abrir nada.';

  @override
  String get pinsTurnOffHiddenFirst => 'Los chats ocultos necesitan el bloqueo de la app. Quítalos primero y volverán a tu lista de chats.';

  @override
  String get flowVaultTitle => 'Chats ocultos';

  @override
  String get flowVault1 => 'Elige chats y grupos para ocultar. Tu PIN abre Kryfo sin ellos. Un PIN de chats ocultos lo abre todo, chats ocultos incluidos.';

  @override
  String get flowVault2 => 'Mientras están fuera de la vista, nunca avisan ni muestran un contador. Sus mensajes siguen llegando y esperan, sellados, a tu PIN de chats ocultos.';

  @override
  String get flowVaultFinger => 'Tu huella abre Kryfo sin los chats ocultos.';

  @override
  String get flowVaultDigits => 'Dale también a tu PIN seis dígitos o más, porque quien mire puede contar los puntos.';

  @override
  String get flowVaultReplace => '¿Ya los configuraste? Abre Kryfo con tu PIN de chats ocultos y elige Ocultar chat en el menú de cualquier chat. Esto sustituye cualquier chat oculto que ya tenga este teléfono.';

  @override
  String get flowVaultReplaceDesk => '¿Ya los configuraste? Abre Kryfo con tu PIN de chats ocultos y elige Ocultar chat en el menú de cualquier chat. Esto sustituye cualquier chat oculto que ya tenga este ordenador.';

  @override
  String get flowVaultChoose => 'Elige un PIN de chats ocultos';

  @override
  String get flowVaultChooseLine => 'Seis dígitos o más.';

  @override
  String get flowEnterHiddenPinLine => 'El que abre tus chats ocultos.';

  @override
  String get flowVaultForgetTitle => 'Recuerda este PIN';

  @override
  String get flowVaultForget => 'Si olvidas este PIN, tus chats ocultos se pierden para siempre. Nadie puede recuperarlos.';

  @override
  String get flowVaultForgetOk => 'Entendido';

  @override
  String get flowVaultPickTitle => 'Elige chats para ocultar';

  @override
  String get flowVaultPickLine => 'Salen de tu lista de chats ahora. Tu PIN de chats ocultos los vuelve a mostrar.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ocultar $countString chats',
      one: 'Ocultar $countString chat',
      zero: 'No ocultar nada por ahora',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Aún no hay chats para ocultar.';

  @override
  String get flowVaultBackupTitle => '¿Hacer una copia de seguridad ahora?';

  @override
  String get flowBackupFirst => '¿Hacer antes una copia de seguridad?';

  @override
  String get flowVaultBackupLine => 'Una copia hecha ahora también guarda tus chats ocultos, bajo su propia frase de contraseña. Si olvidas el PIN de chats ocultos, es la única forma de recuperarlos.';

  @override
  String get flowVaultBackupNow => 'Hacer una copia';

  @override
  String get flowVaultNotNow => 'Ahora no';

  @override
  String get flowVaultDone => 'Chats ocultos listos';

  @override
  String get flowVaultDoneLine => 'Escribe tu PIN de chats ocultos en la pantalla de bloqueo para verlos. Cambia a otra app y vuelven a quedar fuera de la vista. Para ocultar otro chat más adelante, abre Kryfo con ese PIN y elige Ocultar chat en su menú.';

  @override
  String get flowVaultChanged => 'PIN de chats ocultos cambiado';

  @override
  String get flowVaultChangedLine => 'Tus chats ocultos se abren con el nuevo. El antiguo ya no abre nada.';

  @override
  String get howVault => 'Tu PIN de chats ocultos abre Kryfo con tus chats ocultos; tu PIN y tu huella, sin ellos. Para ocultar más chats, abre Kryfo con él y elige Ocultar chat. Configurar de nuevo los chats ocultos sustituye los que tiene este teléfono. Si olvidas el PIN de chats ocultos, se pierden para siempre.';

  @override
  String get howVaultDesk => 'Tu PIN de chats ocultos abre Kryfo con tus chats ocultos; tu PIN, sin ellos. Para ocultar más chats, abre Kryfo con él y elige Ocultar chat. Configurar de nuevo los chats ocultos sustituye los que tiene este ordenador. Si olvidas el PIN de chats ocultos, se pierden para siempre.';

  @override
  String get chatHide => 'Ocultar chat';

  @override
  String get groupHide => 'Ocultar grupo';

  @override
  String get chatHidden => 'Oculto';

  @override
  String get chatHiddenToast => 'Ocultado de tu lista de chats';

  @override
  String get chatShowInList => 'Mostrar en la lista de chats';

  @override
  String get stickerOpen => 'Stickers';

  @override
  String get stickerRecent => 'Recientes';

  @override
  String stickerA11y(String emoji) {
    return 'Sticker $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Quitar de recientes';

  @override
  String get stickerCouldNotLoad => 'No se pudieron cargar los stickers';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get timedMessageLabel => 'Mensaje temporal';

  @override
  String get stickerNewer => 'De un Kryfo más nuevo';

  @override
  String get devLinkMismatch => 'Este enlace dice ser Marios, pero su clave no coincide. No se ha añadido.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · creó Kryfo';

  @override
  String get devWelcome => 'Hola, soy Marios, desarrollo Kryfo. Cuéntame lo que quieras: errores, ideas, preguntas. Lo leo todo.';

  @override
  String get devPinned => 'Integrado en Kryfo';

  @override
  String get devAnonymous => 'Anónimo';

  @override
  String get devAboutLine => 'La clave de Marios viene integrada en Kryfo. Cada mensaje suyo se comprueba con ella, así que nadie más puede escribir como él.';

  @override
  String get devKeyLabel => 'Su clave';

  @override
  String get devDeleteLine => 'Se van todos los mensajes, y el chat no volverá.';

  @override
  String get devDeleteLineAnon => 'Se van todos los mensajes y el nombre creado para este chat, y el chat no volverá.';

  @override
  String get devDeleteLineBack => 'Se van todos los mensajes, y el chat no volverá. Lo que enviaste también se retira del teléfono de Marios.';

  @override
  String get devDeleteLineAnonBack => 'Se van todos los mensajes y el nombre creado para este chat, y el chat no volverá. Lo que enviaste también se retira del teléfono de Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron retirar $count mensajes del teléfono de Marios',
      one: 'No se pudo retirar $count mensaje del teléfono de Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'No se pudo borrar el chat. Inténtalo de nuevo.';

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
  String get settingsWriteToMarios => 'Escribir a Marios';

  @override
  String get settingsWriteToMariosHint => 'Errores, ideas, preguntas';

  @override
  String get seenDevChat => 'El chat con Marios';

  @override
  String get seenDevChatCell => 'Si escribes';

  @override
  String get seenDevChatLine => 'Nada hasta que escribas. Después, lo que envías, y tus tres palabras, salvo que escribas de forma anónima.';

  @override
  String get devWriteAnonymously => 'Escribir de forma anónima';

  @override
  String get devUseMyWords => 'Usar mis tres palabras';

  @override
  String get devWhoSeesWhat => 'Cómo funciona';

  @override
  String get devWhoWords => 'Con tus tres palabras es un chat como cualquier otro: Marios puede responderte, y tu cara y tu insignia de colaborador se quedan contigo.';

  @override
  String get devWhoAnon => 'Si escribes de forma anónima, Kryfo crea un nombre y claves nuevos solo para este chat. Se quedan en este teléfono y nunca se usan en ningún otro sitio.';

  @override
  String get devWhoAnonDesk => 'Si escribes de forma anónima, Kryfo crea un nombre y claves nuevos solo para este chat. Se quedan en este ordenador y nunca se usan en ningún otro sitio.';

  @override
  String get devWhoNothingYet => 'Nada sale de tu teléfono hasta que envíes tu primer mensaje.';

  @override
  String get devWhoNothingYetDesk => 'Nada sale de tu ordenador hasta que envíes tu primer mensaje.';

  @override
  String get devWhoChoiceStays => 'Tu elección se mantiene en este chat.';

  @override
  String get devUpdateToWrite => 'Actualiza Kryfo para escribir a Marios.';

  @override
  String get devKeyCheckFailed => 'No se pudo comprobar la clave de Marios. No se envió nada.';

  @override
  String get devLockLine => 'Marios los leerá. Podrás escribir más en cuanto responda.';

  @override
  String get devNewKey => 'Marios tiene una clave nueva';

  @override
  String get devStartNewChat => 'Empezar un chat nuevo';

  @override
  String get devKeyRetired => 'Esta clave se retiró. Aquí ya no se puede enviar ni recibir nada.';

  @override
  String get devNamelessLine => 'El nombre creado para este chat se queda en el teléfono donde se creó, así que aquí el chat solo se puede leer.';

  @override
  String get devNamelessLineDesk => 'El nombre creado para este chat se queda en el dispositivo donde se creó, así que aquí el chat solo se puede leer.';

  @override
  String get devStartNewLine => 'Se van todos los mensajes de aquí, y se abre un chat nuevo.';

  @override
  String get devVoiceDisguised => 'Tu voz va disfrazada en este chat';

  @override
  String get devChatOptions => 'Opciones del chat';

  @override
  String get requestsSomeoneNew => 'Alguien nuevo';

  @override
  String get nameTakenTitle => 'Otra persona usa estas palabras';

  @override
  String get nameTakenLine => 'Alguien aquí recibió estas palabras por una solicitud, una presentación o un grupo, con otra clave, y nadie las comprobó. Las palabras se pueden copiar. Si este enlace viene de la persona que conoces, úsalo y luego compara con ella el número de seguridad.';

  @override
  String get nameTakenChatLine => 'Tu chat con estas palabras llegó por una solicitud, una presentación o un grupo, con otra clave, y nadie lo comprobó. Las palabras se pueden copiar. Si este enlace viene de la persona que conoces, úsalo: ese chat se borra y comparas el número de seguridad en el nuevo. ¿No sabes de dónde viene el enlace? Quédate con el que tienes.';

  @override
  String get nameTakenDeletedLine => 'Borraste un chat con estas palabras que usaba otra clave. Si este enlace viene de la persona que conoces, úsalo y luego compara el número de seguridad con ella.';

  @override
  String get nameTakenTombLine => 'Quitaste de este teléfono a alguien con estas palabras porque no era quien decía. Si este enlace viene de la persona que conoces, úsalo y luego compara el número de seguridad con ella.';

  @override
  String get nameTakenTombLineDesk => 'Quitaste de este ordenador a alguien con estas palabras porque no era quien decía. Si este enlace viene de la persona que conoces, úsalo y luego compara el número de seguridad con ella.';

  @override
  String get nameTakenUse => 'Usar este enlace';

  @override
  String get nameTakenKeep => 'Quedarme con el que tengo';

  @override
  String get appYourOwnInvite => 'Es tu propia invitación. Compártela con otra persona para conectar.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id tiene que actualizar Kryfo antes de que podáis añadiros.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Aquí ya hay alguien como $id, con otra clave. Compara el número de seguridad con esa persona para saber quién es quién. No se ha añadido nada.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Verificaste a $id con otra clave. No se ha añadido nada.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'Bloqueaste a $id. Desbloquéalo en «Bloqueados», en Ajustes, para añadirlo de nuevo.';
  }

  @override
  String get notThemNumbersDiffer => 'Los números son distintos';

  @override
  String get notThemLine => 'Si los números de verdad son distintos, puede que otra persona esté usando su nombre o se haya puesto en medio.';

  @override
  String get notThemButton => 'No es esa persona';

  @override
  String get notThemSheetTitle => '¿Quitar este contacto y bloquear su clave?';

  @override
  String get notThemSheetLine => 'El chat, sus mensajes y sus archivos desaparecen de este teléfono. Solo un enlace o código que añadas tú vuelve a tomar sus tres palabras. Compara el número de seguridad con quien añadas.';

  @override
  String get notThemSheetLineDesk => 'El chat, sus mensajes y sus archivos desaparecen de este ordenador. Solo un enlace o código que añadas tú vuelve a tomar sus tres palabras. Compara el número de seguridad con quien añadas.';

  @override
  String get notThemRemove => 'Quitar y bloquear';

  @override
  String get notThemDone => 'Quitado, y su clave bloqueada';

  @override
  String get groupAdminGoneLine => 'Su admin se quitó de este teléfono. Los cambios del grupo ya no te llegan.';

  @override
  String get groupAdminGoneLineDesk => 'Su admin se quitó de este ordenador. Los cambios del grupo ya no te llegan.';

  @override
  String get blockedKey => 'Clave bloqueada';

  @override
  String get appKeyBlocked => 'Bloqueaste esta clave. Desbloquéala en «Bloqueados», en Ajustes, para añadirla.';

  @override
  String get devLinkGone => 'Borraste el chat con Marios. Para empezar uno nuevo, toca «Escribir a Marios» en Ajustes.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Demasiados intentos · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Reproducir GIF';

  @override
  String get gifSentInside => 'Enviado dentro de tu mensaje';

  @override
  String get gifOptInTitle => 'Busca GIFs en privado';

  @override
  String get gifOptInLead => 'La búsqueda de GIFs necesita internet, así que está apagada hasta que la quieras.';

  @override
  String get gifOptInOverTor => 'Búsqueda por Tor';

  @override
  String get gifOptInThroughKryfo => 'Búsqueda a través de Kryfo';

  @override
  String get gifOptInAsksForYou => 'El servidor de Kryfo le pregunta al servicio de GIFs por ti. El servicio nunca te ve, y el servidor no guarda lo que buscaste.';

  @override
  String get gifOptInAsksForYouFast => 'El servidor de Kryfo le pregunta al servicio de GIFs por ti, así el servicio nunca te ve. En Rápido nuestro servidor ve tu dirección IP mientras buscas, y no guarda ni esa dirección ni lo que buscaste.';

  @override
  String get gifOptInLikeAPhoto => 'El GIF viaja cifrado, como una foto. El teléfono de tu amigo no descarga nada.';

  @override
  String get gifOptInOffWhenever => 'Apágala cuando quieras';

  @override
  String get gifOptInWhereToTurnOff => 'Ajustes, Privacidad, Búsqueda de GIFs. Los GIFs de tu teléfono siempre funcionan sin ella.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Ajustes, Privacidad, Búsqueda de GIFs. Los GIFs de tu ordenador siempre funcionan sin ella.';

  @override
  String get gifTurnOn => 'Activar la búsqueda de GIFs';

  @override
  String get gifNotNow => 'Ahora no';

  @override
  String gifAskOverTor(String brand) {
    return 'La búsqueda de GIFs pasa por el servidor de Kryfo a través de Tor. $brand nunca te ve. ¿La activas?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'La búsqueda de GIFs va directa al servidor de Kryfo, que en Rápido ve tu dirección IP. $brand nunca te ve. ¿La activas?';
  }

  @override
  String get gifAskTurnOn => 'Activar';

  @override
  String get gifSearchOff => 'La búsqueda de GIFs está desactivada';

  @override
  String get gifSavedOnPhone => 'Los GIFs guardados en tu teléfono están en *En este teléfono*.';

  @override
  String get gifSavedOnPhoneDesk => 'Los GIFs guardados en tu ordenador están en *En este ordenador*.';

  @override
  String get gifTab => 'GIFs';

  @override
  String get gifPhoneTab => 'En este teléfono';

  @override
  String get gifPhoneTabDesk => 'En este ordenador';

  @override
  String get gifSearchHint => 'Buscar GIFs';

  @override
  String get gifClear => 'Borrar búsqueda';

  @override
  String get gifServiceNeverSeesYou => 'El servicio de GIFs nunca te ve';

  @override
  String get gifTrending => 'Tendencias';

  @override
  String get gifOffline => 'Tor todavía se está conectando. Los GIFs llegan en cuanto esté listo.';

  @override
  String get gifBusy => 'Hay demasiadas búsquedas ahora. Inténtalo en un momento.';

  @override
  String get gifUnreachable => 'No se pudo contactar con el servicio de GIFs de Kryfo.';

  @override
  String get gifNothingFound => 'No hay GIFs. Prueba con otras palabras.';

  @override
  String get gifCouldNotLoadMore => 'No se pudieron cargar más';

  @override
  String get gifLoading => 'Cargando GIFs';

  @override
  String get gifCouldNotGet => 'No se pudo obtener ese GIF. Inténtalo de nuevo.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Buscado a través de Kryfo, $brand nunca te ve.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIFs guardados en este teléfono. Nada sale a internet.';

  @override
  String get gifPhoneLineDesk => 'GIFs guardados en este ordenador. Nada sale a internet.';

  @override
  String get gifPhoneChoose => 'Elegir un GIF';

  @override
  String get settingsGifSearch => 'Búsqueda de GIFs';

  @override
  String get settingsGifSearchHint => 'Apagada hasta que la actives. El servidor de Kryfo busca por ti, así el servicio de GIFs nunca te ve.';

  @override
  String get shareChooseChat => 'Elegir un chat';

  @override
  String get shareNoChats => 'Aún no hay chats';

  @override
  String get shareNoOne => 'No hay nadie con quien compartir';

  @override
  String get shareCheckPhoto => 'Revisar esta foto';

  @override
  String get shareCheckVideo => 'Revisar este vídeo';

  @override
  String get shareSendCleanLine => 'Antes se le quitan los datos ocultos';

  @override
  String get shareCheckLine => 'Mira lo que lleva, aquí en este teléfono';

  @override
  String shareFileOverLimit(String max) {
    return 'Los archivos pueden pesar hasta $max. Este pesa más.';
  }

  @override
  String get shareSendFile => '¿Enviar este archivo?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Enviar estos $count archivos?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Esta foto pesa $size. Kryfo prepara fotos de hasta $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Esta foto aún pesa $size reducida. Los archivos de este chat pueden pesar hasta $max.';
  }

  @override
  String get valveStillConnecting => 'Todavía conectando… Tus mensajes saldrán en cuanto vuelva la conexión.';

  @override
  String get valveCouldNotReconnect => 'Kryfo no pudo reconectarse. Un reinicio lo arregla y tus mensajes se conservan.';

  @override
  String get valveRestartKryfo => 'Reiniciar Kryfo';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String updateReady(String version) {
    return 'Kryfo $version está listo para descargar';
  }

  @override
  String get settingsCheckForUpdates => 'Buscar actualizaciones';

  @override
  String get settingsCheckForUpdatesHint => 'Una vez al día por Tor. Pide a kryfo.app la versión más reciente y no envía nada sobre ti.';

  @override
  String get settingsCheckNow => 'Comprobar ahora';

  @override
  String get settingsCheckNowBusy => 'Comprobando…';

  @override
  String get updateOpenPage => 'Abrir la página de descarga';

  @override
  String get updateNewest => 'Tienes el Kryfo más reciente';

  @override
  String get updateCouldNotCheck => 'No se pudo comprobar. Vuelve a intentarlo más tarde.';

  @override
  String get voiceDisguiseHere => 'Disfrazar mi voz aquí';

  @override
  String get chatBlockScreenshots => 'Bloquear capturas';

  @override
  String get chatShotsWhenTheyUpdate => 'Disponible cuando use la última versión de Kryfo en un teléfono';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Disponible en Kryfo para Android';

  @override
  String get chatShotsBothPhones => 'Kryfo bloquea las capturas y la grabación de pantalla de este chat en los dos teléfonos, y copiar, reenviar o guardar los mensajes del otro.';

  @override
  String get chatShotsBlocksBoth => 'Bloquea las capturas y la grabación de pantalla en los dos teléfonos, y copiar, reenviar o guardar los mensajes del otro.';

  @override
  String get chatShotsBlockedHere => 'Kryfo bloquea las capturas en este chat';

  @override
  String get chatShotsMenuNote => 'Copiar, reenviar y guardar sus mensajes está desactivado en este chat';

  @override
  String get chatShotsKeptOpen => 'Abrir sus archivos en otras apps está desactivado en este chat';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString coincidencias · abre el chat para verlas',
      one: '$countString coincidencia · abre el chat para verla',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Guardado de un chat que bloquea capturas · abre el chat para verlo';

  @override
  String get roomShotsMenuNote => 'Copiar, reenviar y guardar los mensajes de los demás está desactivado en esta sala';

  @override
  String get roomShotsKeptOpen => 'Abrir archivos de los demás en otras apps está desactivado en esta sala';

  @override
  String get chatShotsYouTurnedOn => 'Activaste el bloqueo de capturas. Copiar, reenviar y guardar los mensajes del otro también queda desactivado.';

  @override
  String get chatShotsYouTurnedOff => 'Desactivaste el bloqueo de capturas';

  @override
  String get chatNowPostQuantum => 'Los mensajes de este chat ahora usan cifrado poscuántico';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name activó el bloqueo de capturas. Copiar, reenviar y guardar los mensajes del otro también queda desactivado.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name desactivó el bloqueo de capturas';
  }

  @override
  String get roomShotsBlocked => 'Kryfo bloquea las capturas y la grabación de pantalla de esta sala en todos sus teléfonos, y copiar, reenviar o guardar los mensajes de los demás.';

  @override
  String get roomShotsBlockedDesk => 'Copiar, reenviar y guardar los mensajes de los demás está desactivado en esta sala. Kryfo para Android también bloquea las capturas y la grabación de pantalla.';

  @override
  String get roomShotsAlwaysOn => 'Siempre activado en una sala, en todos sus teléfonos';

  @override
  String get roomShotsAlwaysOnDesk => 'Siempre activado en una sala, en Kryfo para Android';

  @override
  String get homeShotsPerChat => 'El bloqueo de capturas ahora es por chat.';

  @override
  String get homeShotsTurnOnForAll => '¿Activarlo en todos tus chats?';

  @override
  String get homeShotsTurnOn => 'Activar en todos';

  @override
  String get homeShotsLeaveOff => 'Dejarlo apagado';

  @override
  String get homeShotsTheySeeIt => 'Kryfo también las bloquea en el otro teléfono, y copiar, reenviar y guardar los mensajes del otro queda desactivado. La otra persona verá que lo activaste.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kryfo ahora bloquea las capturas en $countString chats',
      one: 'Kryfo ahora bloquea las capturas en $countString chat',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Tu voz va disfrazada en este chat';

  @override
  String get voiceSlideUpToLock => 'Desliza hacia arriba para bloquear';

  @override
  String get voiceStopRecording => 'Detener la grabación';

  @override
  String get voiceDeleteNote => 'Borrar la nota de voz';

  @override
  String get voiceDisguised => 'Disfrazada';

  @override
  String get voiceYourVoice => 'Tu voz';

  @override
  String get voiceDisguiseThisNote => 'Disfrazar esta nota';

  @override
  String get voiceNotDisguised => 'No se pudo disfrazar esta nota, así que no se envió';

  @override
  String get voiceNoRoom => 'No hay suficiente espacio libre en este teléfono. Libera algo de espacio y vuelve a intentarlo.';

  @override
  String get voiceNoRoomDesk => 'No hay suficiente espacio libre en este ordenador. Libera algo de espacio y vuelve a intentarlo.';

  @override
  String get voiceNoRoomNotSent => 'No había espacio suficiente para disfrazar esta nota, así que no se envió';

  @override
  String get voiceDisguising => 'Disfrazando';

  @override
  String get voiceLockedNotSent => 'Kryfo se bloqueó antes de que saliera tu mensaje de voz, así que no se envió';

  @override
  String get voiceNotSent => 'Tu mensaje de voz no se envió';

  @override
  String get settingsDisguiseByDefault => 'Disfrazar mi voz por defecto';

  @override
  String get settingsDisguiseByDefaultHint => 'Cada chat puede cambiarlo en su menú';

  @override
  String get fileInstallerLine => 'Esto es el instalador de una app. Instala apps solo de personas en las que confíes.';

  @override
  String get fileAppInstaller => 'Instalador de app';

  @override
  String get fileSaveToDevice => 'Guardar en el dispositivo';

  @override
  String get fileOpenHint => 'Se abre en otra app';

  @override
  String get fileSaved => 'Guardado';

  @override
  String fileSavedIn(String place) {
    return 'Guardado en $place';
  }

  @override
  String get fileSavedUnchecked => 'Guardado, pero Kryfo no pudo comprobar la copia';

  @override
  String get fileNotSaved => 'No se pudo guardar el archivo';

  @override
  String get fileNotSavedNoSpace => 'No se guardó: no hay espacio suficiente ahí';

  @override
  String fileTooBig(String size, String max) {
    return 'Este archivo pesa $size. Los archivos pueden pesar hasta $max.';
  }

  @override
  String get fileGoesAsItIs => 'Este archivo sale tal cual. Kryfo limpia fotos, vídeos, archivos PDF, Office y OpenDocument, y audio.';

  @override
  String get fileSomeGoAsTheyAre => 'Las fotos, los vídeos, los documentos y el audio se limpian. Los demás archivos se envían tal cual.';

  @override
  String get voiceStoppedAtLimit => 'Las notas de voz se detienen a los 30 minutos. Escúchala y luego envíala.';

  @override
  String get gettingMessagesHelperBody => 'Su servidor ve tu dirección IP y cuándo llegan mensajes.\nNunca lo que dicen. Al instante y ligero.';

  @override
  String get gettingMessagesHelperUseOnion => 'Cambiar a Privado';

  @override
  String get gettingMessagesHelperSetUp => 'Configurar';

  @override
  String get gettingMessagesHelperNote => 'Se mezclan activaciones falsas, lo que le pone más difícil al servidor de la app auxiliar saber cuándo llegan los mensajes reales. Un servidor auxiliar propio le da su dirección a nuestro repetidor. Los chats ocultos, las salas después de las primeras y, de vez en cuando, un contacto normal, más o menos un mes de cada cinco, esperan a la consulta que Kryfo sigue haciendo cada 15 minutos.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Necesita Privado';

  @override
  String get gettingMessagesHelperChecking => 'Comprobando…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Nuestro repetidor aún no lo ofrece';

  @override
  String get helperSheetNeedTitle => 'Necesitas una app auxiliar';

  @override
  String get helperSheetNeedLine => 'Una app auxiliar mantiene una conexión ligera para todas tus apps y activa Kryfo cuando llega algo. Sirve cualquier app de UnifiedPush; ntfy es un buen comienzo.';

  @override
  String get helperSheetGetNtfy => 'Instalar ntfy';

  @override
  String get helperSheetOtherApps => 'Otras apps auxiliares';

  @override
  String get helperSheetPickTitle => 'Elige una app auxiliar';

  @override
  String get helperSheetPickLine => 'Kryfo solo le pide que active la app. Tus mensajes nunca pasan por ella.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name está listo';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name no respondió. Inténtalo de nuevo.';
  }

  @override
  String get homeHelperGoneTitle => 'Tu app auxiliar ya no está';

  @override
  String get homeHelperGoneLine => 'Kryfo hace una consulta cada 15 minutos hasta que elijas otra forma.';

  @override
  String get homeHelperGoneChoose => 'Elegir otra forma';

  @override
  String get homeHelperRelayTitle => 'El repetidor ya no activa Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Nuestro repetidor no está aceptando algunos registros de este teléfono por ahora. Esos chats llegan con la consulta cada 15 minutos, y Kryfo sigue intentándolo. Elegir otra app auxiliar u otro servidor también puede ayudar.';

  @override
  String albumLabel(Object count) {
    return 'Álbum, $count elementos';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at de $total';
  }

  @override
  String albumMore(Object count) {
    return '$count más';
  }

  @override
  String get albumOnItsWay => 'En camino';

  @override
  String get albumQuoted => 'Álbum';

  @override
  String get albumUnsendTitle => '¿Anular el envío del álbum?';

  @override
  String get mediaSendAddMore => 'Añadir más';

  @override
  String get mediaSendRemove => 'Quitar';

  @override
  String get mediaSendProtect => 'Proteger de capturas de pantalla';

  @override
  String get mediaSendProtectedOn => 'Protegidas · las capturas de pantalla están bloqueadas';

  @override
  String mediaSendUpTo(Object count) {
    return 'Hasta $count a la vez';
  }

  @override
  String get mediaSendVideo => 'Enviar video';

  @override
  String get requestSenderMediaLater => 'Las fotos y los archivos se desbloquean cuando te acepte, para que los dos estéis a salvo.';

  @override
  String get requestReceiverMediaLater => 'Las fotos y los archivos se desbloquean cuando lo aceptes, para mantenerte a salvo.';

  @override
  String get groupEndedYou => 'Terminaste este grupo';

  @override
  String groupEndedBy(Object name) {
    return '$name terminó este grupo';
  }

  @override
  String get groupEndedBar => 'Este grupo terminó';

  @override
  String get groupInfoEndGroup => 'Terminar grupo';

  @override
  String get groupInfoEndThisGroup => '¿Terminar este grupo para todos?';

  @override
  String get groupInfoEndGroupLine => 'Se elimina para todos: sus mensajes y archivos se quitan del teléfono de cada miembro que haya actualizado.';

  @override
  String get groupInfoEndGroupLineDesk => 'Se elimina para todos: sus mensajes y archivos se quitan del dispositivo de cada miembro que haya actualizado.';

  @override
  String get groupInfoDeleteGroup => 'Eliminar grupo';

  @override
  String get groupInfoDeleteThisGroup => '¿Eliminar este grupo?';

  @override
  String get groupInfoDeleteGroupLine => 'El grupo terminado desaparece de tu lista de chats.';

  @override
  String get groupEndedOldNotice => 'Terminé este grupo, así que ya nadie puede enviar nada en él. Actualiza Kryfo para verlo como terminado.';

  @override
  String get groupInfoEndGroupDetail => 'Kryfo lo quita del teléfono de cada miembro que tenga la actualización.';

  @override
  String get groupInfoEndGroupDetailDesk => 'Kryfo lo quita del dispositivo de cada miembro que tenga la actualización.';

  @override
  String get translateAction => 'Traducir';

  @override
  String get translateShowOriginal => 'Ver original';

  @override
  String translateBarTo(Object language) {
    return 'Traducir · $language';
  }

  @override
  String get translateBarMore => 'Opciones de traducción';

  @override
  String translateBarNever(Object language) {
    return 'No ofrecer nunca · $language';
  }

  @override
  String get translateBarHide => 'Ocultar en este chat';

  @override
  String get translateWorking => 'Traduciendo…';

  @override
  String get translateFailed => 'No se pudo traducir';

  @override
  String translateNotAvailable(String language) {
    return 'Aún no hay traducción para $language';
  }

  @override
  String translateFrom(Object language) {
    return 'Traducido · $language';
  }

  @override
  String get translateViaEnglish => 'Traducido a través del inglés';

  @override
  String get translateLangZh => 'Chino';

  @override
  String translatePackTitle(Object language) {
    return 'Traducción en este teléfono: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Traducción en este ordenador: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'Los mensajes se traducen en este teléfono y nunca salen de él. Para eso hace falta el paquete de idioma $language, de unos $size, descargado una sola vez por Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'Los mensajes se traducen en este ordenador y nunca salen de él. Para eso hace falta el paquete de idioma $language, de unos $size, descargado una sola vez por Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'Los mensajes se traducen en este teléfono y nunca salen de él. Para eso hace falta el paquete de idioma $language, de unos $size, descargado una sola vez desde nuestro servidor.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'Los mensajes se traducen en este ordenador y nunca salen de él. Para eso hace falta el paquete de idioma $language, de unos $size, descargado una sola vez desde nuestro servidor.';
  }

  @override
  String get translatePackNoLib => 'La traducción no funciona en este teléfono.';

  @override
  String get translatePackNoLibDesk => 'La traducción no funciona en este ordenador.';

  @override
  String translateDownload(Object size) {
    return 'Descargar · unos $size';
  }

  @override
  String get translateDownloadAnyway => 'Descargar ahora de todos modos';

  @override
  String get translateResume => 'Reanudar descarga';

  @override
  String translateProgress(Object done, Object total) {
    return '$done de $total';
  }

  @override
  String get translateFinishing => 'Comprobando los archivos…';

  @override
  String translateInstalled(Object size) {
    return 'En este teléfono · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'En este ordenador · $size';
  }

  @override
  String get translateNeedsWifi => '«Solo con Wi-Fi» está activado y este teléfono no está en Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => '«Solo con Wi-Fi» está activado y este ordenador no está en Wi-Fi.';

  @override
  String get translateFailNoTor => 'Tor aún no está conectado. Vuelve a intentarlo cuando lo esté.';

  @override
  String get translateFailNetwork => 'La descarga se detuvo. Vuelve a intentarlo y seguirá donde se quedó.';

  @override
  String get translateFailBadFile => 'Un archivo no coincidía con lo que Kryfo espera y se descartó. Vuelve a intentarlo.';

  @override
  String get translateFailNoEngine => 'En este teléfono no se pueden descargar paquetes de idioma.';

  @override
  String get translateFailNoEngineDesk => 'En este ordenador no se pueden descargar paquetes de idioma.';

  @override
  String translatePaused(Object size) {
    return 'En pausa · $size hasta ahora';
  }

  @override
  String get translateSettingsTitle => 'Traducción';

  @override
  String get translateSettingsRow => 'Traducir mensajes';

  @override
  String get translateSettingsHint => 'En este teléfono, nunca en un servidor';

  @override
  String get translateSettingsHintDesk => 'En este ordenador, nunca en un servidor';

  @override
  String get translatePacksSection => 'Paquetes de idioma';

  @override
  String translateNotDownloaded(Object size) {
    return 'Sin descargar · unos $size';
  }

  @override
  String get translateDownloading => 'Descargando por Tor';

  @override
  String get translateDownloadingFast => 'Descargando...';

  @override
  String get translateLanguagesSection => 'Idiomas';

  @override
  String get translateMyLanguages => 'Idiomas que leo';

  @override
  String get translateMyLanguagesHint => 'Los mensajes en estos idiomas no se ofrecen para traducir.';

  @override
  String get translateInto => 'Traducir a';

  @override
  String get translateAppLanguage => 'El idioma de la app';

  @override
  String get translateBehaviourSection => 'Descargas y chats';

  @override
  String get translateAutoDefault => 'Traducir chats automáticamente';

  @override
  String get translateAutoDefaultHint => 'Para los chats que no hayas configurado tú. Cada chat puede activarlo o desactivarlo.';

  @override
  String get translateWifiOnly => 'Descargar paquetes solo con Wi-Fi';

  @override
  String get translatePrivacyTitle => 'Lo que queda en privado';

  @override
  String get translatePrivacyNote => 'La traducción ocurre en este teléfono. Ningún mensaje se envía a ningún sitio para traducirlo. Descargar un paquete le dice al servidor qué paquete es. Llega por Tor, así que el servidor no sabe quién lo pidió.';

  @override
  String get translatePrivacyNoteDesk => 'La traducción ocurre en este ordenador. Ningún mensaje se envía a ningún sitio para traducirlo. Descargar un paquete le dice al servidor qué paquete es. Llega por Tor, así que el servidor no sabe quién lo pidió.';

  @override
  String get translatePrivacyNoteFast => 'La traducción ocurre en este teléfono. Ningún mensaje se envía a ningún sitio para traducirlo. Descargar un paquete le dice al servidor qué paquete es. En Rápido, llega directo desde nuestro servidor. Vemos qué paquete es y no guardamos ningún registro.';

  @override
  String get translatePrivacyNoteFastDesk => 'La traducción ocurre en este ordenador. Ningún mensaje se envía a ningún sitio para traducirlo. Descargar un paquete le dice al servidor qué paquete es. En Rápido, llega directo desde nuestro servidor. Vemos qué paquete es y no guardamos ningún registro.';

  @override
  String get translateAutoInChat => 'Traducir automáticamente';

  @override
  String get translateAutoInChatHint => 'Los mensajes en otros idiomas se muestran traducidos. El original está a un toque.';

  @override
  String get translateAlwaysChat => 'Traducir siempre este chat';

  @override
  String translateNeverDone(Object language) {
    return 'Los mensajes quedan como están · $language';
  }

  @override
  String get translateUndo => 'Deshacer';

  @override
  String get translateNeverSection => 'Nunca ofrecidos';

  @override
  String get translateOfferAllAgain => 'Volver a ofrecer todos';

  @override
  String get translateOfferAgain => 'Volver a ofrecer';

  @override
  String get translateOnHint => 'Se ofrece bajo los mensajes en otros idiomas';

  @override
  String get translatePrivacyKept => 'Las traducciones se guardan cifradas con su chat en este teléfono y se borran con él.';

  @override
  String get translatePrivacyKeptDesk => 'Las traducciones se guardan cifradas con su chat en este ordenador y se borran con él.';

  @override
  String get translateOffDeletes => 'Al desactivarlo se borran las traducciones guardadas.';

  @override
  String get bridgesNoneUntilOnion => 'Nada hasta activar Onion';

  @override
  String get bridgesRelayThisNetworkSees => 'Rápido pasa donde Tor está bloqueado, pero esta red puede ver que te conectas a Kryfo.';

  @override
  String get settingsLicences => 'Licencias';

  @override
  String get settingsLicencesValue => 'De qué está hecho Kryfo';

  @override
  String get licencesKryfoLine => 'Kryfo es software libre bajo la Licencia Pública General de GNU, versión 3 o posterior. Cualquiera puede leer, cambiar y compartir su código.';

  @override
  String get licencesSourceCode => 'Código fuente';

  @override
  String get licencesSignalTitle => 'Protocolo Signal';

  @override
  String licencesSignalLine(String version) {
    return 'Kryfo incluye libsignal $version, creado por Signal, bajo la Licencia Pública General Affero de GNU, versión 3. Su código fuente está en github.com/signalapp/libsignal y junto a cada versión de Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, texto completo';

  @override
  String get licencesSignalSource => 'Código fuente de libsignal';

  @override
  String get licencesParts => 'Componentes de código abierto';

  @override
  String get licencesInSignal => 'En la biblioteca de Signal';

  @override
  String get licencesInApp => 'En la app';

  @override
  String licencesPartCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString componentes',
      one: '$countString componente',
    );
    return '$_temp0';
  }

  @override
  String get licencesGplText => 'GNU GPL 3.0, texto completo';

  @override
  String get licencesInEngine => 'En el motor de red';

  @override
  String get licencesLoadFailed => 'No se pudo cargar';

  @override
  String get licencesInVoice => 'En la transcripción de voz';

  @override
  String get licencesInTranslation => 'En la traducción de mensajes';

  @override
  String get settingsCopyLinkHint => 'Copiar enlace';

  @override
  String get motionNoRelayYet => 'AÚN SIN REPETIDOR';

  @override
  String get motionTheRouteIsUp => 'La ruta está abierta';

  @override
  String get motionMessagesGoOnceARelay => 'Los mensajes salen en cuanto un repetidor responda por esta ruta.';

  @override
  String get motionOffline => 'SIN CONEXIÓN';

  @override
  String get motionNoNetwork => 'Sin red';

  @override
  String get motionTorPicksUpAgain => 'Sin red no sale nada. Tor sigue en cuanto vuelva la red.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en espera · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Icono y notificaciones';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, notificaciones neutras';
  }

  @override
  String get iconSectionTitle => 'Icono de la app';

  @override
  String get iconHint => 'Tu pantalla de inicio y tu lista de apps muestran este icono y este nombre en lugar de Kryfo.';

  @override
  String get iconHintKryfo => 'Elige un icono y un nombre corrientes para tu pantalla de inicio y tu lista de apps.';

  @override
  String get iconWhatChanges => 'Qué cambia con esto';

  @override
  String iconConfirmTitle(String name) {
    return '¿Cambiar el icono a $name?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'Kryfo se cierra y se vuelve a abrir. Si el icono desaparece de tu pantalla de inicio, busca $name entre tus apps y vuelve a colocarlo.';
  }

  @override
  String get iconConfirmButton => 'Cambiar icono';

  @override
  String get iconNoPinLine => 'Quien lo toque verá Kryfo. Con un PIN para la app, verá un teclado de PIN en su lugar.';

  @override
  String get iconSetPin => 'Elegir un PIN';

  @override
  String iconChanged(String name) {
    return 'Icono cambiado a $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Tu pantalla de inicio mostrará $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, icono de la app';
  }

  @override
  String get notifShowAll => 'Nombre y mensaje';

  @override
  String get notifShowNew => 'Solo «Nuevo mensaje»';

  @override
  String get notifShowPlain => 'Neutras';

  @override
  String get notifPlainHint => 'Sin nombre, sin mensaje, sin los colores de Kryfo. Un icono neutro y una línea.';

  @override
  String get notifPlainLine => 'Algo nuevo';

  @override
  String get notifPlainChannel => 'Avisos';

  @override
  String get notifHeaderLimit => 'La parte de arriba de cada notificación sigue diciendo Kryfo. Android no deja que una app cambie eso.';

  @override
  String get gettingMessagesWhatShows => 'Qué muestran las notificaciones';

  @override
  String get iconSheetChangesTitle => 'Qué cambia';

  @override
  String get iconSheetChanges => 'El icono y el nombre en tu pantalla de inicio y en tu lista de apps, el menú de compartir y la vista de apps abiertas. Con Neutras, lo que muestran las notificaciones.';

  @override
  String get iconSheetStaysTitle => 'Qué sigue siendo Kryfo';

  @override
  String get iconSheetStays => 'La línea de arriba de cada notificación, las páginas de ajustes y de batería de tu teléfono, la tienda de apps y Kryfo mismo cuando alguien lo abre.';

  @override
  String get iconSheetGlance => 'Aguanta un vistazo a tu pantalla de inicio. No oculta Kryfo a quien revise los ajustes de tu teléfono.';

  @override
  String get iconSheetPrivateSpace => 'Puede que tu teléfono tenga su propia forma de ocultar apps: el espacio privado, en sus ajustes.';

  @override
  String get iconSheetSecureFolder => 'Puede que tu teléfono tenga su propia forma de ocultar apps: la Carpeta segura, en sus ajustes.';

  @override
  String get iconSheetXiaomi => 'Puede que tu teléfono tenga su propia forma de ocultar apps: ocultar aplicaciones, en sus ajustes.';

  @override
  String get androidIconNotes => 'Notas';

  @override
  String get androidIconWeather => 'Tiempo';

  @override
  String get androidIconTasks => 'Tareas';

  @override
  String get androidIconNews => 'Noticias';

  @override
  String get androidServiceTitlePlain => 'Activo';

  @override
  String get lockStateUnlockPlain => 'Desbloquear';

  @override
  String get iconSheetSaves => 'Mientras un icono neutro esté activo, las fotos, los vídeos y los archivos nuevos se guardan con nombres corrientes en las carpetas habituales de tu teléfono. Lo que ya se guardó se queda donde está.';

  @override
  String get deliveryModeGooglePush => 'Push de Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Cómo llegan los mensajes nuevos a este teléfono, cómo suenan y qué muestran. Puedes cambiarlo cuando quieras.';

  @override
  String get notificationsLeadDesk => 'Cómo llegan los mensajes nuevos a este ordenador, cómo suenan y qué muestran. Puedes cambiarlo cuando quieras.';

  @override
  String get notificationsHowTheyReachYou => 'Cómo te llegan los mensajes';

  @override
  String get notificationsRecommended => 'Recomendado';

  @override
  String get notificationsGoogleBody => 'Google ve cuándo se despierta tu teléfono.\nNunca quién escribió ni qué se dijo.\nAl instante y ligero para la batería.';

  @override
  String get notificationsGoogleOnFast => 'En Rápido, nuestros servidores ven tu IP mientras despiertan tu teléfono, pero nunca la guardamos.';

  @override
  String get notificationsGoogleStarting => 'Activando…';

  @override
  String get notificationsGoogleNoStart => 'El push de Google no pudo empezar. Revisa la conexión y vuelve a intentarlo.';

  @override
  String get notificationsGoogleNote => 'Se mezclan activaciones falsas, lo que le pone más difícil a Google saber cuándo llegan los mensajes reales. Nuestro repetidor solo guarda direcciones que no puede unir entre sí. El servicio de push funciona en nuestro segundo servidor. Los dos servidores juntos podrían unirlas, y con ayuda de Google, a tu cuenta de Google. Incautar uno solo no basta, pero gestionamos los dos, así que nosotros podríamos. Si eso te importa, elige otra forma. Los chats ocultos, las salas después de las primeras y, de vez en cuando, un contacto normal, más o menos un mes de cada cinco, esperan a la consulta que Kryfo sigue haciendo cada 15 minutos.';

  @override
  String get notificationsGoogleRefused => 'Nuestro repetidor no está aceptando algunos registros de este teléfono por ahora. Esos chats llegan con la consulta cada 15 minutos, y Kryfo sigue intentándolo.';

  @override
  String get notificationsSoundAndVibration => 'Sonido y vibración';

  @override
  String get notificationsSoundHint => 'En los ajustes de Android';

  @override
  String get notificationsEachShows => 'Cada notificación muestra';

  @override
  String get notificationsBatteryTips => 'Consejos de batería';

  @override
  String get notificationsBatteryAllowed => 'Permitido';

  @override
  String get notificationsBatteryNotYet => 'No permitido';

  @override
  String get notificationsMakerSwitch => 'El interruptor de tu fabricante';

  @override
  String get onboardingHowYourMessages => 'Cómo *viajan* tus mensajes.';

  @override
  String get onboardingRouteLead => 'Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get onboardingRoutePrivateCost => 'Por Tor. Un mensaje tarda unos segundos.';

  @override
  String get onboardingRoutePrivateGain => 'Nadie sabe tu dirección IP, ni siquiera nuestros servidores.';

  @override
  String get onboardingRouteFastCost => 'Nuestros servidores ven tu dirección IP mientras estás conectado.\nTu red puede ver que usas Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Se salta Tor: más rápido y gasta menos batería.';

  @override
  String get onboardingRouteBlockedLead => 'Kryfo sigue en Tor, con un puente cuando hace falta.\nRápido está en Ajustes si lo necesitas.';

  @override
  String get onboardingRouteBlockedGain => 'Encuentra solo la forma de esquivar bloqueos.';

  @override
  String get onboardingDeliveryHeadline => 'Cuándo *llegan* los mensajes.';

  @override
  String get onboardingDeliveryLead => 'Puedes cambiarlo cuando quieras en Notificaciones.';

  @override
  String get homeGoogleTitle => 'Ya está el push de Google';

  @override
  String get homeGoogleLine => 'Al instante y cuida la batería. Google puede ver cuándo se despierta tu teléfono, nunca quién escribió ni qué se dijo.';

  @override
  String get homeGoogleUse => 'Usarlo';

  @override
  String get homeGoogleOn => 'El push de Google está activado';

  @override
  String get homeGoogleGoneTitle => 'El push de Google no está disponible';

  @override
  String get appNotificationsLink => 'Notificaciones →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Push de Google $got · rebajados $low';
  }

  @override
  String get passFieldLabel => 'Frase de contraseña';

  @override
  String get padUseLetters => 'Usar letras';

  @override
  String get padUseDigits => 'Usar números';

  @override
  String get passWeak => 'Débil';

  @override
  String get passFair => 'Aceptable';

  @override
  String get passStrong => 'Fuerte';

  @override
  String passStrengthIs(Object level) {
    return 'Seguridad: $level';
  }

  @override
  String get lockKeyBusy => 'El chip de seguridad del teléfono está ocupado. Vuelve a intentarlo en un momento.';

  @override
  String get lockKeyLocked => 'Desbloquea el teléfono una vez con su propio PIN y vuelve a intentarlo.';

  @override
  String get lockKeyWaiting => 'El chip de seguridad del teléfono sigue comprobando';

  @override
  String get lockKeyLost => 'Este teléfono perdió la clave que comprueba tus PIN, así que puede que algunos PIN no abran. Puedes restablecer Kryfo y restaurar una copia de seguridad.';

  @override
  String get lockKeyReset => 'Restablecer Kryfo';

  @override
  String get lockKeyResetTitle => '¿Restablecer Kryfo?';

  @override
  String get lockKeyResetLine => 'Se borra todo lo de Kryfo en este teléfono y Kryfo se cierra. Después puedes restaurar una copia de seguridad. Los chats ocultos solo vuelven de una copia hecha mientras estaban abiertos.';

  @override
  String get lockKeyResetSureTitle => 'Esto no se puede deshacer';

  @override
  String get lockKeyResetSureLine => 'Todos los chats, claves y ajustes de Kryfo en este teléfono se borran ahora.';

  @override
  String get lockKeyResetSure => 'Borrar todo';

  @override
  String get flowVaultPassLine => 'Al menos 12 caracteres. El teclado del teléfono ve lo que escribes, así que usa uno que no aprenda ni sincronice palabras.';

  @override
  String get flowVaultPassLineDesk => 'Al menos 12 caracteres. Usa una que no uses en ningún otro sitio.';

  @override
  String get flowVaultPassAgain => 'La misma frase otra vez';

  @override
  String get cardTitle => 'Termina la actualización de seguridad';

  @override
  String get cardLine => 'Si usas otros PIN, escríbelos aquí una vez.';

  @override
  String get cardType => 'Escribir un PIN';

  @override
  String get cardAnswer => 'Listo. Escribe otro, o toca Listo cuando termines.';

  @override
  String get keyLine => 'Tus PIN solo funcionan en este teléfono. Si el teléfono pierde alguna vez la clave que los comprueba, tendrás que restablecer Kryfo y restaurar una copia de seguridad. Los chats ocultos solo vuelven de una copia hecha mientras estaban abiertos.';

  @override
  String get keyLineUnlocked => 'Tus PIN solo funcionan en este teléfono, y solo mientras está desbloqueado. Si el teléfono pierde alguna vez la clave que los comprueba, tendrás que restablecer Kryfo y restaurar una copia de seguridad. Los chats ocultos solo vuelven de una copia hecha mientras estaban abiertos.';

  @override
  String get keyLineScreenLock => 'Pon un bloqueo de pantalla en el teléfono para que esta protección siga en pie cuando esté bloqueado.';

  @override
  String get fileServerTryLater => 'El servidor de archivos está lleno por ahora. Vuelve a intentarlo un poco más tarde.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Este archivo pesa $size. En este chat se pueden enviar archivos de hasta $max hasta que todos actualicen Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'En este chat se pueden enviar archivos de hasta $max hasta que todos actualicen Kryfo. Este pesa más.';
  }

  @override
  String get fileDayLimit => 'Hoy ya has enviado muchos archivos grandes. Vuelve a intentarlo mañana.';

  @override
  String get groupShotsBlocksAll => 'Bloquea las capturas y la grabación de pantalla en todos los teléfonos de este grupo, y copiar, reenviar o guardar los mensajes de los demás.';

  @override
  String get groupShotsBlocksAllDesk => 'Desactiva aquí copiar, reenviar y guardar los mensajes de los demás. Kryfo para Android también bloquea las capturas y la grabación de pantalla.';

  @override
  String get groupShotsStartsWhenAll => 'Esperando a que todos aquí puedan bloquear capturas en su dispositivo';

  @override
  String get groupShotsOnForAll => 'Activado para todos aquí';

  @override
  String get groupShotsOnForAllDesk => 'Activado en Kryfo para Android';

  @override
  String get groupShotsOffAdminOnly => 'Desactivado. Solo el admin puede cambiarlo';

  @override
  String get groupShotsWaitAdminOnly => 'Esperando a que todos aquí puedan bloquear capturas en su dispositivo. Solo el admin puede cambiarlo';

  @override
  String get groupShotsOnAdminOnly => 'Activado para todos aquí. Solo el admin puede cambiarlo';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Activado en Kryfo para Android. Solo el admin puede cambiarlo';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esperando a $countString personas',
      one: 'Esperando a $countString persona',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Aún sin cubrir';

  @override
  String get groupShotsWaitingHint => 'El bloqueo de capturas cubre a todos cuando los dispositivos de estas personas puedan bloquear capturas. Toca a alguien para quitarlo del grupo.';

  @override
  String get groupShotsNeedsUpdate => 'Aún no puede bloquear capturas en su dispositivo, o no se ha conectado desde entonces';

  @override
  String get groupShotsBlockedByYou => 'Lo bloqueaste';

  @override
  String get groupShotsYouTurnedOnWait => 'Activaste el bloqueo de capturas. Cubre a todos cuando todos aquí puedan bloquear capturas en su dispositivo.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name activó el bloqueo de capturas. Cubre a todos cuando todos aquí puedan bloquear capturas en su dispositivo.';
  }

  @override
  String get groupShotsStarted => 'El bloqueo de capturas está activado para todos aquí. Copiar, reenviar y guardar los mensajes de los demás también queda desactivado.';

  @override
  String get groupShotsStartedDesk => 'El bloqueo de capturas está activado en Kryfo para Android. Copiar, reenviar y guardar los mensajes de los demás también queda desactivado.';

  @override
  String get groupShotsPaused => 'Alguien aquí aún no puede bloquear capturas en su dispositivo. Vuelve a cubrir a todos cuando pueda.';

  @override
  String get groupShotsCantYet => 'Todavía no puede bloquear capturas';

  @override
  String get groupShotsAddTitle => '¿Añadir de todos modos?';

  @override
  String get groupShotsAddPauses => 'El bloqueo de capturas no cubrirá a todos aquí hasta que puedan bloquear capturas en su dispositivo.';

  @override
  String get groupShotsLeaveStays => 'El bloqueo de capturas se queda como está.';

  @override
  String get groupShotsBlockedHere => 'Kryfo bloquea las capturas en este grupo';

  @override
  String get groupShotsBlockedHereDesk => 'Copiar, reenviar y guardar está desactivado en este grupo';

  @override
  String get groupShotsMenuNote => 'Copiar, reenviar y guardar los mensajes de los demás está desactivado en este grupo';

  @override
  String get groupShotsKeptOpen => 'Abrir archivos de los demás en otras apps está desactivado en este grupo';

  @override
  String get groupShotsOldNotice => 'Activé el bloqueo de capturas en este grupo. Tu Kryfo todavía no puede hacerlo, así que actualízalo, por favor.';

  @override
  String get captureShotTaken => 'Captura hecha. No se avisó a nadie más.';

  @override
  String get captureRecording => 'Se está grabando esta pantalla. No se avisó a nadie más.';

  @override
  String get settingsDevices => 'Dispositivos';

  @override
  String get devicesLinkedDevices => 'Dispositivos vinculados';

  @override
  String get devicesThisPhoneOnly => 'Solo este teléfono';

  @override
  String get devicesThisPhoneOnlyDesk => 'Solo esta computadora';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Este teléfono';

  @override
  String get devicesThisPhoneDesk => 'Esta computadora';

  @override
  String get devicesOnlyThisPhone => 'Solo este teléfono puede vincular o quitar dispositivos';

  @override
  String get devicesOnlyThisPhoneDesk => 'Solo esta computadora puede vincular o quitar dispositivos';

  @override
  String devicesLinkedOn(Object date) {
    return 'Vinculado el $date';
  }

  @override
  String get devicesUsedToday => 'Usado hoy';

  @override
  String get devicesUsedThisWeek => 'Usado esta semana';

  @override
  String get devicesUsedThisMonth => 'Usado este mes';

  @override
  String get devicesNotUsedYet => 'Aún sin usar';

  @override
  String get devicesUnlinksToday => 'Se desvincula hoy si no lo abres';

  @override
  String get devicesUnlinksTomorrow => 'Se desvincula mañana si no lo abres';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Se desvincula en $daysString días si no lo abres',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo en tu computadora';

  @override
  String get devicesEmptyLine => 'Vincula una computadora para leer y enviar tus mensajes desde ella.';

  @override
  String get devicesContactsSeeNothing => 'Las apps de tus contactos no muestran tus dispositivos.';

  @override
  String get devicesUnusedRule => 'Un dispositivo que no abres en 30 días se desvincula solo y borra tus chats de él.';

  @override
  String get devicesFull => 'Todos tus espacios para dispositivos están en uso. Quita uno para vincular otro.';

  @override
  String get devicesLinkADevice => 'Vincular un dispositivo';

  @override
  String get devicesRemoveAll => 'Quitar todos los demás dispositivos';

  @override
  String get devicesRemoveAllTitle => '¿Quitar todos los demás dispositivos?';

  @override
  String get devicesRemoveAllLine => 'Cuando las apps de tus contactos reciban el cambio, dejarán de recibir mensajes nuevos y no podrán enviar como tú. Este teléfono lo conserva todo.';

  @override
  String get devicesRemoveAllYes => 'Quitar todos';

  @override
  String get devicesRemovedAll => 'Ahora solo este teléfono';

  @override
  String devicesRemoveTitle(Object name) {
    return '¿Quitar $name?';
  }

  @override
  String get devicesRemoveLine => 'Cuando las apps de tus contactos reciban el cambio, dejará de recibir mensajes nuevos y no podrá enviar como tú. Borra tus chats la próxima vez que se conecte.';

  @override
  String get devicesRemove => 'Quitar';

  @override
  String devicesRemoved(Object name) {
    return '$name quitado';
  }

  @override
  String get devicesRename => 'Renombrar';

  @override
  String devicesRenameTitle(Object name) {
    return 'Renombrar $name';
  }

  @override
  String get devicesRenameLine => 'Solo tú ves este nombre. Tus contactos nunca.';

  @override
  String get devicesNameComputer => 'Computadora';

  @override
  String get devicesDeviceCode => 'Código del dispositivo';

  @override
  String get devicesDeviceCodeLine => 'El mismo código aparece en el propio dispositivo, en Ajustes.';

  @override
  String get devicesLinkStep1 => 'Abre Kryfo en tu computadora. Muestra un código.';

  @override
  String get devicesLinkStep2 => 'Escanea el código con este teléfono.';

  @override
  String get devicesLinkStep3 => 'Comprueba que las dos pantallas muestran los mismos seis números.';

  @override
  String get devicesHistory => 'Historial';

  @override
  String get devicesHistoryCopy => 'Copiar mis chats';

  @override
  String get devicesHistoryCopyHint => 'Tus mensajes, con las fotos, los videos y las notas de voz de los últimos 30 días.';

  @override
  String get devicesHistoryNone => 'Solo contactos y grupos';

  @override
  String get devicesHistoryNoneHint => 'Pasan sin ningún mensaje.';

  @override
  String get devicesSkipMedia => 'Omitir fotos y videos';

  @override
  String get devicesSkipMediaHint => 'Solo pasa el texto. Más rápido y con menos que guardar en el dispositivo.';

  @override
  String get devicesHiddenStay => 'Los chats ocultos y el señuelo se quedan en este teléfono.';

  @override
  String get devicesHiddenStayDesk => 'Los chats ocultos y el señuelo se quedan en esta computadora.';

  @override
  String get devicesScanCode => 'Escanear el código';

  @override
  String get devicesLinkReaching => 'Buscando el dispositivo';

  @override
  String get devicesLinkReachingLine => 'Mantén Kryfo abierto en los dos. Por Tor puede tardar un minuto.';

  @override
  String get devicesLinkCompare => '¿Coinciden los números?';

  @override
  String get devicesLinkCompareLine => 'El nuevo dispositivo también muestra seis números. Vincúlalo solo si son los mismos.';

  @override
  String get devicesLinkMatch => 'Coinciden';

  @override
  String get devicesLinkNoMatch => 'No coinciden';

  @override
  String get devicesLinkLinking => 'Vinculando';

  @override
  String get devicesLinkLinkingLine => 'Preparando el nuevo dispositivo. Mantén los dos abiertos.';

  @override
  String get devicesLinkDone => 'Dispositivo vinculado';

  @override
  String get devicesLinkDoneLine => 'Aparece en Dispositivos vinculados, donde puedes cambiarle el nombre o quitarlo.';

  @override
  String get devicesLinkUnreached => 'No se pudo llegar al dispositivo';

  @override
  String get devicesLinkUnreachedLine => 'Comprueba que Kryfo está abierto en el nuevo dispositivo y muestra su código, y vuelve a intentarlo.';

  @override
  String get devicesLinkStopped => 'No se vinculó nada';

  @override
  String get devicesLinkStoppedLine => 'Los números tienen que coincidir. Empieza de nuevo con un código nuevo.';

  @override
  String get devicesLinkInterruptedLine => 'Algo interrumpió la vinculación. Empieza de nuevo con un código nuevo.';

  @override
  String get devicesLinkAlreadyLine => 'Esta computadora ya está vinculada. Quítala en Dispositivos vinculados y vuelve a vincularla.';

  @override
  String get scanLinkTitle => 'Escanear el código del dispositivo';

  @override
  String get scanLinkPoint => 'Apunta al código del nuevo dispositivo';

  @override
  String get scanLinkNotOne => 'Eso no es un código para vincular';

  @override
  String get onboardingLinkToMyPhone => 'Vincular con mi teléfono';

  @override
  String get joinTitle => 'Vincular con tu teléfono';

  @override
  String get joinStep1 => 'Abre Kryfo en tu teléfono.';

  @override
  String get joinStep2 => 'Ve a Ajustes, luego Dispositivos vinculados y luego Vincular un dispositivo.';

  @override
  String get joinStep3 => 'Escanea este código con tu teléfono.';

  @override
  String get joinWaiting => 'Esperando a tu teléfono';

  @override
  String get joinPreparing => 'Preparando tu código';

  @override
  String get joinPreparingLine => 'Kryfo se está conectando. Tu código aparece en cuanto esta computadora esté en línea.';

  @override
  String get joinPreparingSlow => 'El primer inicio puede tardar uno o dos minutos mientras Tor se conecta.';

  @override
  String get homeLinkedChatsComing => 'Tus chats todavía están llegando desde tu teléfono.';

  @override
  String get joinCodeLife => 'El código sirve durante diez minutos.';

  @override
  String get joinCompareLine => 'Tu teléfono también muestra seis números. Sigue solo si son los mismos.';

  @override
  String get joinLinking => 'Vinculando con tu teléfono';

  @override
  String get joinLinkingLine => 'Mantén Kryfo abierto en tu teléfono hasta que termine.';

  @override
  String get joinDone => 'Vinculado con tu teléfono';

  @override
  String get joinDoneLine => 'Los mensajes nuevos también llegan a este dispositivo. El número de clave de tu cuenta:';

  @override
  String get joinOpen => 'Abrir Kryfo';

  @override
  String get joinUnreached => 'No se pudo llegar a tu teléfono';

  @override
  String get joinUnreachedLine => 'Comprueba que tu teléfono está en línea con Kryfo abierto y prueba con un código nuevo.';

  @override
  String get devicesNewNotice => 'Nuevo dispositivo vinculado';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name se vinculó a tu cuenta el $date. Abre Dispositivos vinculados para verlo.';
  }

  @override
  String get devicesNewNoticeMany => 'Nuevos dispositivos vinculados';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names se vincularon a tu cuenta. Abre Dispositivos vinculados para verlos.';
  }

  @override
  String get devicesNewNoticeOpen => 'Abrir';

  @override
  String get settingsLinkedToLine => 'Vinculado con tu teléfono. Las copias de seguridad y las invitaciones se quedan en el teléfono.';

  @override
  String get devicesYourPhone => 'Tu teléfono';

  @override
  String get desktopLockTitle => 'Kryfo está bloqueado';

  @override
  String get desktopLockBody => 'Escribe la frase de contraseña de este ordenador.';

  @override
  String get desktopLockNewTitle => 'Bloquea Kryfo en este ordenador';

  @override
  String get desktopLockNewBody => 'Kryfo te pedirá esta frase de contraseña cada vez que se inicie. Bloquea tus mensajes, fotos, notas de voz, archivos, contactos y claves en este ordenador.';

  @override
  String get desktopLockHonest => 'Quien copie la carpeta de Kryfo puede probar frases de contraseña en su propio ordenador, tan rápido como este lo permita. Cuatro o más palabras al azar resisten. Una frase corta, no.';

  @override
  String get desktopLockForgot => 'Sin la frase de contraseña no se puede abrir aquí ninguno de tus mensajes, archivos ni claves, ni siquiera nosotros.';

  @override
  String get desktopLockField => 'Frase de contraseña';

  @override
  String get desktopLockRepeat => 'La misma frase de contraseña otra vez';

  @override
  String get desktopLockSet => 'Bloquear con esta frase';

  @override
  String get desktopLockOpen => 'Abrir Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Al menos $countString caracteres';
  }

  @override
  String get desktopLockMismatch => 'Las dos frases no coinciden';

  @override
  String get desktopLockWrong => 'Esa no es la frase de contraseña';

  @override
  String get desktopLockFailed => 'Kryfo no pudo abrir su bloqueo aquí. Prueba a iniciarlo de nuevo.';

  @override
  String get desktopTrayQuit => 'Salir de Kryfo';

  @override
  String get desktopTrayTip => 'Kryfo está abierto y recibe mensajes';

  @override
  String get desktopTrayLockedTip => 'Abre Kryfo para empezar a recibir mensajes';

  @override
  String get desktopTrayStillRunning => 'Kryfo sigue abierto en la bandeja del sistema. Para salir, usa su icono en la bandeja.';

  @override
  String get desktopRunSection => 'En este ordenador';

  @override
  String get desktopTrayHint => 'Los mensajes siguen llegando con la ventana cerrada.';

  @override
  String get desktopTrayOffLine => 'Al cerrar la ventana, Kryfo se cierra.\nLos mensajes llegan cuando vuelvas a abrirlo.';

  @override
  String get desktopTrayNoneLine => 'Este escritorio no tiene icono en la bandeja del sistema.\nAl cerrar la ventana, Kryfo se cierra.';

  @override
  String get desktopStartRow => 'Abrir al iniciar el ordenador';

  @override
  String get desktopStartHint => 'Kryfo se inicia en la bandeja del sistema cuando inicias sesión en este ordenador.';

  @override
  String get desktopStartRefused => 'Este ordenador no dejó que Kryfo se inicie con él.\nKryfo se abre cuando lo inicias tú.';

  @override
  String get desktopStartHeldOff => 'Windows tiene Kryfo desactivado en sus aplicaciones de inicio.\nActívalo en Configuración de Windows, Aplicaciones, Inicio.';

  @override
  String get desktopMicBlocked => 'Kryfo puede grabar cuando Windows deje a las aplicaciones de escritorio usar el micrófono, en Configuración, Privacidad y seguridad, Micrófono.';

  @override
  String get desktopMicNone => 'Conecta un micrófono para grabar una nota de voz.';

  @override
  String get desktopNoCamera => 'Kryfo aún no puede usar una cámara en este ordenador. Usa el enlace o el código.';

  @override
  String get desktopAlreadyOpen => 'Kryfo ya está abierto en este ordenador.';

  @override
  String get desktopFolderNotYours => 'La carpeta de Kryfo pertenece a otra cuenta de este ordenador, así que Kryfo no la abrirá.';

  @override
  String get desktopFolderNotPrivate => 'Kryfo no pudo hacer que su carpeta fuera solo tuya, así que no se abrirá.';

  @override
  String get desktopLockOtherVersion => 'Este bloqueo lo hizo otra versión de Kryfo, que esta no puede leer.';

  @override
  String get desktopNoMemoryFolder => 'Kryfo necesita una carpeta privada en memoria mientras funciona, y este ordenador no ofrece ninguna, así que no se abrirá.';

  @override
  String get inviteNotYet => 'Esta invitación aún no es válida. Revisa la hora de tu teléfono.';

  @override
  String get inviteNotYetDesk => 'Esta invitación aún no es válida. Revisa la hora de tu ordenador.';

  @override
  String get inviteExpired => 'Esta invitación ha caducado. Pide una nueva.';

  @override
  String get inviteDamaged => 'Esta invitación está dañada. Pide una nueva.';

  @override
  String get helloSent => 'Solicitud enviada. La verá cuando esté en línea.';

  @override
  String get inviteNeeds06 => 'Necesita Kryfo 0.6 o posterior.';

  @override
  String get helloSentOld => 'Solicitud enviada. Si usa una versión anterior de Kryfo, primero tendrá que actualizarla.';

  @override
  String get modesPickHow => 'Elige cómo viajan tus mensajes. Puedes cambiarlo cuando quieras.';

  @override
  String get modesPrivate => 'Privado';

  @override
  String get modesPrivateTag => 'Tor · puentes si hacen falta';

  @override
  String get modesPrivateLine => 'Nadie sabe tu dirección IP ni quién eres, ni siquiera nuestros servidores. Encuentra solo la forma de esquivar bloqueos.';

  @override
  String get modesDefault => 'Predeterminado';

  @override
  String get modesFastTag => 'Directo a nuestros servidores';

  @override
  String get modesFastLine => 'Se salta Tor, así que los mensajes llegan antes y gastan menos batería. Nuestros servidores ven tu dirección IP solo mientras estás conectado, y nunca la registran ni la guardan. Tus contactos nunca la ven. Tu red puede ver que te conectas a Kryfo.';

  @override
  String get modesFastConnected => 'Rápido · conectado';

  @override
  String get modesFastConnecting => 'Rápido · conectando';

  @override
  String get modesFastDown => 'Rápido · nuestros servidores no responden';

  @override
  String get modesBackupReady => 'Siempre hay uno de reserva listo, así sigues conectado aunque uno se caiga.';

  @override
  String get modesDetails => 'Detalles';

  @override
  String get modesBothLine => 'Los dos cifran cada mensaje de extremo a extremo. Solo cambia quién puede ver tu dirección IP.';

  @override
  String get modesConnectionBridges => 'Conexión y puentes';

  @override
  String get modesWhatServersSee => 'Lo que pueden ver nuestros servidores';

  @override
  String get serversTitle => 'Servidores de Rápido';

  @override
  String get serversLine => 'Cada mensaje va a los dos servidores a la vez. El que responde primero lo lleva, y el otro toma el relevo si uno se detiene.';

  @override
  String get serversOne => 'Servidor 1';

  @override
  String get serversTwo => 'Servidor 2 · segundo proveedor';

  @override
  String get serversConnected => 'Conectado';

  @override
  String get serversConnecting => 'Conectando';

  @override
  String get serversNotAnswering => 'No responde';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Más rápido';

  @override
  String get serversBackups => 'Repetidores públicos';

  @override
  String get serversBackupsLine => 'Se usan mientras el Servidor 1 está caído, y solo a través de Tor, así que nunca ven tu dirección IP.';

  @override
  String get serversStandingBy => 'En espera';

  @override
  String get serversInUse => 'En uso';

  @override
  String get homeMergedTitle => 'Repetidor y Rápido ahora son uno';

  @override
  String get homeMergedLine => 'Estás en Rápido. Siempre hay un servidor de reserva listo, así sigues conectado aunque uno se caiga. Nuestros servidores ven tu dirección IP, nunca lo que dices.';

  @override
  String get homeMergedGotIt => 'Entendido';

  @override
  String get homeMergedUsePrivate => 'Usar Privado en su lugar';

  @override
  String get homeOursDownTitle => 'Nuestros servidores no responden';

  @override
  String get homeOursDownLine => 'En unos minutos, cuando Tor consigue pasar, los mensajes también van por repetidores públicos, y vuelven a nuestros servidores en cuanto uno responde.';

  @override
  String get homeUsePrivate => 'Usar Privado';

  @override
  String get homeSwitchedToPrivate => 'Cambiado a Privado';

  @override
  String get homeUseFast => 'Usar Rápido';

  @override
  String get homeSwitchedToFastRoute => 'Cambiado a Rápido';

  @override
  String get bridgesBridgeFirstFastSeen => 'Deja que Kryfo encuentre un puente que pase. Rápido también funciona, pero esta red puede ver que te conectas a Kryfo.';

  @override
  String get appServersNotAnswering => 'Los servidores no responden';

  @override
  String get settingsPrivateTor => 'Privado · Tor';

  @override
  String get seenOurServers => 'Nuestros servidores';

  @override
  String get seenOurServersCould => 'Nuestros servidores podrían';

  @override
  String get seenIpWhy => 'En Privado todo sale por Tor y nuestros servidores ven un nodo de salida, nunca a ti. En Rápido la conexión va directa a nuestros dos servidores: ven tu dirección IP mientras estás conectado y no guardan ningún registro. Mientras el primero está caído, Rápido también usa repetidores públicos, solo a través de Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Se elimina para todos.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Se elimina para todos.';

  @override
  String get homeInviteSomeone => 'Invitar a un amigo a Kryfo';

  @override
  String get onboardingInviteHeadline => 'Ahora, *invita a alguien*.';

  @override
  String get onboardingInviteLead => 'Envía un enlace por cualquier app de mensajería.\nAbre Kryfo o muestra dónde conseguirlo.';

  @override
  String get onboardingInviteSomeone => 'Invitar a alguien →';

  @override
  String get onboardingInviteGettingReady => 'Preparando tu enlace…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Añádeme en Kryfo. Allí me llamo $myId\n\nToca para añadirme:\n$link\n\n¿Aún no tienes Kryfo? Consíguelo aquí:\n$download\n\nKryfo es una app de mensajería privada. Sin número de teléfono, sin correo.';
  }

  @override
  String get inviteNotReady => 'Tu enlace está casi listo. Vuelve a intentarlo en un momento.';

  @override
  String get photoCropTitle => 'Mover y ajustar';

  @override
  String get photoCropUse => 'Usar foto';

  @override
  String get photoCropLabel => 'Tu foto en el círculo. Pellizca para ampliar, arrastra para mover';

  @override
  String get photoCouldNotUse => 'Prueba con otra foto. Esta no se pudo leer.';

  @override
  String get photoTake => 'Hacer una foto';

  @override
  String get photoChoose => 'Elegir de la galería';

  @override
  String get photoPickFace => 'Elegir una cara';

  @override
  String get photoView => 'Ver foto';

  @override
  String get photoRemove => 'Quitar foto';

  @override
  String get photoYourPhoto => 'Tu foto';

  @override
  String get photoYourPhotoLine => 'Solo tus contactos la ven, cifrada de extremo a extremo.';

  @override
  String get photoSetTheirs => 'Poner una foto';

  @override
  String get photoChangeTheirs => 'Cambiar foto';

  @override
  String get photoOnlyHere => 'Solo en este teléfono';

  @override
  String get photoOnlyHereDesk => 'Solo en este ordenador';

  @override
  String photoForThem(Object name) {
    return 'Una foto para $name';
  }

  @override
  String get photoOnlyHereLine => 'Solo tú la ves. Se queda en este teléfono.';

  @override
  String get photoOnlyHereLineDesk => 'Solo tú la ves. Se queda en este ordenador.';

  @override
  String photoOf(Object name) {
    return 'Foto de $name';
  }

  @override
  String get groupPhotoTitle => 'Foto del grupo';

  @override
  String get groupPhotoLine => 'La ven todos en el grupo, cifrada de extremo a extremo.';

  @override
  String get historyChatStaysShots => 'Este chat se queda en tu teléfono porque las capturas están bloqueadas en él.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name usa un Kryfo más antiguo. Responde desde tu teléfono hasta que lo actualice.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name aún no puede recibir mensajes desde este ordenador. Responde desde tu teléfono.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Esperando a que la app de $name vea este ordenador. Por ahora, responde desde tu teléfono.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name lleva un tiempo sin escribir. Por ahora, responde desde tu teléfono.';
  }

  @override
  String get linkedClearHereOnly => 'Todos los mensajes de aquí se borran solo de este ordenador. Tu teléfono los conserva.';

  @override
  String get linkedDeleteHereOnly => 'Todos los mensajes y el contacto se van solo de este ordenador. Tu teléfono conserva el chat.';

  @override
  String get linkedBlockHereOnly => 'Sus mensajes dejan de llegar a este ordenador. No se le avisa. Bloquéalo en tu teléfono para que tampoco lleguen allí.';

  @override
  String get historyCopyTitle => 'Historial de chats';

  @override
  String get historyCopyMaking => 'Preparando tus chats';

  @override
  String get historyCopyMakingLine => 'Tu teléfono reúne lo que se va a copiar. Empieza en un momento.';

  @override
  String get historyCopyGoing => 'Copiando tus chats';

  @override
  String get historyCopyGoingLine => 'Mantén ambos dispositivos en línea hasta que termine.';

  @override
  String historyCopySize(Object size) {
    return '$size en total';
  }

  @override
  String get historyCopyWaiting => 'Esperando al otro dispositivo';

  @override
  String get historyCopyWaitingLine => 'La copia sigue sola cuando ambos dispositivos están en línea.';

  @override
  String get historyCopyPaused => 'La copia hace una breve pausa';

  @override
  String get historyCopyPausedLine => 'Sigue en un minuto.';

  @override
  String get historyCopyWhole => 'Llegaron todos los mensajes y archivos';

  @override
  String get historyCopyWholeLine => 'No falta nada.';

  @override
  String get historyCopyRows => 'Llegaron tus contactos y grupos';

  @override
  String get historyCopyRowsLine => 'Llegaron sin ningún mensaje. Los mensajes nuevos se ven en el dispositivo desde ahora.';

  @override
  String get historyCopyGaps => 'Llegaron casi todos tus chats';

  @override
  String get historyCopyGapsLine => 'Estos chats tienen menos en el nuevo dispositivo que en tu teléfono.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Mensajes: $got de $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Archivos: $got de $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementos se quedaron en tu teléfono',
      one: '1 elemento se quedó en tu teléfono',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Demasiado grandes o ilegibles para copiar.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chats se quedaron en tu teléfono',
      one: '1 chat se quedó en tu teléfono',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'La copia se detuvo';

  @override
  String get historyCopyEndedLine => 'No llega nada más. Vuelve a vincular el dispositivo para una copia nueva.';

  @override
  String get historyCopyFailed => 'La copia no pudo terminar';

  @override
  String get historyCopyFailedLine => 'Vuelve a vincular el dispositivo para una copia nueva.';

  @override
  String get historyCopyStays => 'Se quedó en tu teléfono';

  @override
  String get historyCopySee => 'Ver la copia';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dígitos',
      one: '1 dígito',
      zero: 'Ningún dígito',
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
      other: '$countString caracteres',
      one: '1 carácter',
      zero: 'Ningún carácter',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Progreso de la copia de seguridad';

  @override
  String get a11yRestoreProgress => 'Progreso de la restauración';

  @override
  String get a11yExportProgress => 'Progreso de la exportación';

  @override
  String get a11yLockFileProgress => 'Progreso del bloqueo';

  @override
  String get a11yCleanProgress => 'Progreso de la limpieza';

  @override
  String get a11yMessageActions => 'Acciones del mensaje';

  @override
  String get a11yRecordVoiceNote => 'Grabar un mensaje de voz';

  @override
  String get a11yRecording => 'Grabando';

  @override
  String a11yPhotoOn(String date) {
    return 'Foto, $date';
  }

  @override
  String a11yPhotoFrom(String name, String date) {
    return 'Foto de $name, $date';
  }

  @override
  String a11yVideoOn(String date) {
    return 'Video, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Video de $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos',
      one: 'Mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Elige un chat';

  @override
  String get wideSelectChatLine => 'Elige un chat de la lista para empezar a escribir.';

  @override
  String get wideListWidth => 'Ancho de la lista de chats';

  @override
  String transferDoneOf(String done, String total) {
    return '$done de $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'queda menos de un minuto';

  @override
  String transferLeftMinutes(String n) {
    return 'quedan unos $n min';
  }

  @override
  String transferLeftHours(String n) {
    return 'quedan unas $n h';
  }

  @override
  String transferSending(String detail) {
    return 'Enviando · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Recibiendo · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Enviando y recibiendo · $detail';
  }

  @override
  String get transferPause => 'Pausa';

  @override
  String get transferPauseDownload => 'Pausar la descarga';

  @override
  String get transferDownload => 'Descargar';

  @override
  String get transferResume => 'Reanudar';

  @override
  String get transferOnWifi => 'Se descarga con Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'En pausa · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Esperando Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Toca para traerlo';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Transferencia de archivos';

  @override
  String get transferChannel => 'Transferencias de archivos';

  @override
  String get transferChannelLine => 'Aparece mientras se envían o descargan archivos. Nunca nombra un chat ni un archivo.';

  @override
  String get autoGetTitle => 'Descarga automática';

  @override
  String get autoGetLine => 'Los archivos llegan sin tocar, según lo que elijas aquí. Uno que espera se queda en el servidor de archivos para ti, una semana como mucho.';

  @override
  String get autoGetPhotos => 'Fotos';

  @override
  String get autoGetVideos => 'Videos';

  @override
  String get autoGetFiles => 'Archivos';

  @override
  String get autoGetAlways => 'Con Wi-Fi y datos móviles';

  @override
  String get autoGetWifi => 'Solo con Wi-Fi';

  @override
  String get autoGetNever => 'Nunca, toco para descargar';

  @override
  String get autoGetVoice => 'Las notas de voz siempre se descargan.';

  @override
  String get settingsFiles => 'Archivos';

  @override
  String get desktopLockAccountBody => 'Todo lo que Kryfo guarda en este ordenador está cifrado. Se abre con tu cuenta de usuario.';

  @override
  String get desktopLockAddPassphrase => 'Añadir una frase de contraseña';

  @override
  String get desktopLockWithoutPassphrase => 'Sin ella, cualquiera que use tu cuenta de usuario puede abrir Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'Kryfo no pudo guardar su clave en el llavero de este ordenador. Añade una frase de contraseña en su lugar.';

  @override
  String get desktopKeyMissing => 'Esta cuenta de usuario no tiene la clave de los datos de Kryfo. Una copia de seguridad de Kryfo lo recupera todo. Si moviste la carpeta de Kryfo, añade una frase de contraseña en la cuenta de usuario de la que viene y vuelve a copiarla.';

  @override
  String get desktopKeyUnreachable => 'Kryfo no puede llegar a su clave en este ordenador ahora mismo. Desbloquea tu llavero si el ordenador te lo pide y vuelve a intentarlo.';

  @override
  String get desktopPassRow => 'Frase de contraseña en este ordenador';

  @override
  String get desktopPassWindowsAccount => 'Protegido con tu cuenta de Windows';

  @override
  String get desktopPassKeyring => 'Protegido con tu llavero';

  @override
  String get desktopPassOffBody => 'Kryfo se abre con tu cuenta de usuario.';

  @override
  String get desktopPassOnBody => 'Kryfo pide esta frase de contraseña cada vez que se inicia.';

  @override
  String get desktopPassChange => 'Cambiar la frase de contraseña';

  @override
  String get desktopPassRemove => 'Quitar la frase de contraseña';

  @override
  String get desktopPassCurrent => 'Frase de contraseña actual';

  @override
  String get desktopPassNew => 'Nueva frase de contraseña';

  @override
  String get desktopPassStays => 'Este ordenador no tiene un llavero que Kryfo pueda usar, así que la frase de contraseña se queda.';

  @override
  String get desktopPassAdded => 'Frase de contraseña añadida';

  @override
  String get desktopPassRemoved => 'Frase de contraseña quitada';

  @override
  String get desktopPassChanged => 'Frase de contraseña cambiada';

  @override
  String get desktopPassRemoveBody => 'Escribe tu frase de contraseña para quitarla. Después Kryfo se abrirá con tu cuenta de usuario.';

  @override
  String get desktopKeyUnreachableWindows => 'Kryfo no puede llegar a su clave en el chip de seguridad de este ordenador ahora mismo. Vuelve a intentarlo en un momento.';

  @override
  String get desktopLockAccountRefused => 'Kryfo no pudo guardar su clave con tu cuenta de Windows. Añade una frase de contraseña en su lugar.';

  @override
  String get desktopPassStaysWindows => 'Kryfo no pudo guardar su clave con tu cuenta de Windows, así que la frase de contraseña se queda.';

  @override
  String get desktopBackupCardTitle => 'Haz una copia de vez en cuando';

  @override
  String get desktopBackupCardLine => 'Si pasa algo, una copia de seguridad lo recupera todo.';

  @override
  String get desktopBackupHint => 'Lo recupera todo si alguna vez se restablece este ordenador.';

  @override
  String chatHealRestored(Object name) {
    return '$name configuró Kryfo de nuevo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'El dispositivo de $name inició una nueva sesión segura';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Ya habías verificado a $name. No se envía nada hasta que compruebes el número o sigas chateando. Sus mensajes siguen llegando.';
  }

  @override
  String get chatKeepChatting => 'Seguir chateando';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name tiene que actualizar Kryfo para seguir chateando';
  }

  @override
  String get restoreOlderTitle => 'Algunos chats se pausarán';

  @override
  String restoreOlderOne(Object name) {
    return '$name usa una versión anterior de Kryfo. Tu chat se pausará hasta que actualice.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first y $second usan una versión anterior de Kryfo. Tus chats con ellos se pausarán hasta que actualicen.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas más',
      one: '1 persona más',
    );
    return '$first, $second y $_temp0 usan una versión anterior de Kryfo. Tus chats con ellos se pausarán hasta que actualicen.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alfa';
  }

  @override
  String get settingsDeskInTray => 'Abierto en la bandeja del sistema';

  @override
  String get settingsDeskWhileOpen => 'Mientras Kryfo está abierto';

  @override
  String get onboardingDeskRunTitle => 'Kryfo sigue *abierto*.';

  @override
  String get onboardingDeskRunLead => 'Cierra la ventana y Kryfo espera en la bandeja del sistema.\nLos mensajes siguen llegando.\nPuedes cambiar ambas cosas en Ajustes, Notificaciones.';

  @override
  String get savedLongPressAnyMessageDesk => 'Haz clic derecho en cualquier mensaje y elige guardar para tenerlo aquí.';

  @override
  String get chatFailedTapToRetryDesk => 'Falló · haz clic para reintentar';

  @override
  String get groupChatTapToRetryDesk => '! Haz clic para reintentar';

  @override
  String get chatDropHereToSend => 'Suelta aquí para enviar';

  @override
  String get chatDropHereToAdd => 'Suelta aquí para añadir';

  @override
  String trayRemove(String name) {
    return 'Quitar $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Listo para enviar: $count';
  }

  @override
  String get trayPastedPicture => 'Imagen pegada';

  @override
  String get voiceSeeTranscription => 'Ver transcripción';

  @override
  String get voiceTranscribing => 'Transcribiendo…';

  @override
  String get voiceHideTranscription => 'Ocultar';

  @override
  String get voiceShowOriginalOnly => 'Ver solo el original';

  @override
  String get voiceCouldNotTranscribe => 'No se entienden las palabras';

  @override
  String get voiceNoSpeech => 'No se habla en este mensaje';

  @override
  String get voiceTxNoMemory => 'Ahora no hay suficiente memoria libre';

  @override
  String get voiceTranscriptLabel => 'Transcripción';

  @override
  String get voiceSettingsTitle => 'Transcripción de voz';

  @override
  String get voiceOnRow => 'Transcribir mensajes de voz';

  @override
  String get voiceOnHint => 'Se ofrece bajo cada mensaje de voz';

  @override
  String get voiceOffDeletes => 'Al desactivarlo se borran las transcripciones guardadas.';

  @override
  String get voiceModelTitle => 'Modelo de voz';

  @override
  String voiceModelLine(Object size) {
    return 'Una sola descarga de unos $size, para todos los idiomas.';
  }

  @override
  String get voiceModelPrivacy => 'Se descarga por Tor y se queda en este teléfono. Tus mensajes de voz nunca salen de él.';

  @override
  String get voiceModelPrivacyDesk => 'Se descarga por Tor y se queda en este ordenador. Tus mensajes de voz nunca salen de él.';

  @override
  String get voiceModelFailNoTor => 'Tor aún no está conectado. El modelo solo se descarga por Tor, así que vuelve a intentarlo cuando lo esté.';

  @override
  String get voiceModelRemoveTitle => '¿Quitar el modelo de voz?';

  @override
  String get voiceModelRemoveLine => 'Las transcripciones ya hechas se quedan. Las nuevas necesitan el modelo otra vez.';

  @override
  String get voiceKeptNote => 'Las transcripciones se guardan cifradas con su chat en este teléfono y se borran con él.';

  @override
  String get voiceKeptNoteDesk => 'Las transcripciones se guardan cifradas con su chat en este ordenador y se borran con él.';

  @override
  String get voiceNotNow => 'Ahora no';

  @override
  String get linkCheckWaitLine => 'El envío espera hasta confirmar que este ordenador está vinculado.';

  @override
  String get unlinkedTitle => 'Este dispositivo está desvinculado';

  @override
  String get unlinkedRemovedLine => 'Tu teléfono lo quitó de tu cuenta, así que Kryfo borró todo lo que guardaba aquí.';

  @override
  String get unlinkedUnusedLine => 'No se abrió en 30 días, así que Kryfo borró todo lo que guardaba aquí.';

  @override
  String get unlinkedSilentLine => 'No supo nada de tu teléfono en 30 días, así que Kryfo borró todo lo que guardaba aquí.';

  @override
  String get unlinkedClockLine => 'Su reloj se atrasó, así que Kryfo borró todo lo que guardaba aquí para proteger tus chats.';

  @override
  String get unlinkedBrokenLine => 'Kryfo no pudo saber cuándo se abrió por última vez, así que borró todo lo que guardaba aquí para proteger tus chats.';

  @override
  String get unlinkedSelfLine => 'Lo desvinculaste, así que Kryfo borró todo lo que guardaba aquí.';

  @override
  String get unlinkedAgainLine => 'Tu teléfono conserva tus chats. Para volver a usar Kryfo aquí, vincula este dispositivo a tu teléfono.';

  @override
  String get unlinkedClose => 'Cerrar Kryfo';

  @override
  String get devicesLeave => 'Desvincular este dispositivo';

  @override
  String get devicesLeaveTitle => '¿Desvincular este dispositivo?';

  @override
  String get devicesLeaveLine => 'Kryfo avisa a tu teléfono y borra todo lo que guarda aquí. Tu teléfono conserva tus chats.';

  @override
  String get devicesLeaveYes => 'Desvincular y borrar';

  @override
  String get devicesGoneNotice => 'Dispositivo quitado';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name se quitó de tu cuenta el $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name no se usó en 30 días, así que se quitó de tu cuenta el $date.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name se desvinculó solo el $date y borró lo que guardaba.';
  }

  @override
  String get devicesChangedNotice => 'Tus dispositivos cambiaron';

  @override
  String get devicesChangedLine => 'Abre Dispositivos vinculados para ver qué cambió.';

  @override
  String get devicesUnknownNotice => 'Dispositivo vinculado en otro lugar';

  @override
  String get devicesUnknownLine => 'Otra copia de Kryfo vinculó un dispositivo a tu cuenta. Este teléfono lo quitó de tu lista.';

  @override
  String get albumPrevious => 'Anterior';

  @override
  String get albumNext => 'Siguiente';

  @override
  String get notesHoldHintDesk => 'Haz clic derecho en una nota para copiarla o borrarla.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Aún no hay nada fijado. Haz clic derecho en un mensaje y elige Fijar, y quedará aquí para todos en el chat.';

  @override
  String get chatGalleryDesk => 'Imágenes';

  @override
  String get groupChatGalleryDesk => 'Imágenes';

  @override
  String get photoChooseDesk => 'Elegir un archivo de imagen';

  @override
  String get wallpaperFromYourPhotosDesk => 'Desde un archivo de imagen';

  @override
  String get notificationsSoundAndVibrationDesk => 'Sonido';

  @override
  String get notificationsDeskSound => 'Sonido de notificación';

  @override
  String get notificationsDeskSoundKryfo => 'Sonidos de Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Sonido del sistema';

  @override
  String get notificationsPlaySoundHint => 'Con cada notificación en este ordenador';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Compartir puente $n';
  }

  @override
  String get bridgesShareThisBridge => 'Compartir este puente';

  @override
  String get bridgesShareItPrivately => 'Compártelo en privado, con gente de confianza. Un puente que no se publica sigue funcionando más tiempo.';

  @override
  String get bridgesCopyBridge => 'Copiar puente';

  @override
  String get bridgesBridgeCopied => 'Puente copiado';

  @override
  String get bridgesSendBridgeTo => 'Enviar el puente a';

  @override
  String get linkedAddOnPhone => 'Añade personas desde tu teléfono. También aparecen aquí.';

  @override
  String get linkedGroupOnPhone => 'Crea grupos desde tu teléfono. También aparecen aquí.';

  @override
  String get linkedLinkOnPhone => 'Abre este enlace en tu teléfono.';

  @override
  String get linkedDoOnPhone => 'Hazlo desde tu teléfono.';

  @override
  String get linkedAskSent => 'Enviado a tu teléfono. Aparecerá aquí en cuanto lo añada.';

  @override
  String linkedAskAdded(String name) {
    return '$name ya está en tus contactos.';
  }

  @override
  String get linkedGroupAskSent => 'Enviado a tu teléfono. El grupo aparecerá aquí en cuanto tu teléfono lo cree.';

  @override
  String get linkedChangeAskSent => 'Enviado a tu teléfono. El cambio aparecerá aquí en cuanto tu teléfono lo haga.';

  @override
  String linkedGroupMade(String name) {
    return '$name ya está en tus grupos.';
  }

  @override
  String get linkedRemoveOnPhone => 'Quita a personas desde tu teléfono.';

  @override
  String get groupMadeFromComputer => 'Creado desde tu ordenador.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Creado desde $name.';
  }

  @override
  String get tipsTitle => 'Apoyar Kryfo';

  @override
  String get tipsHeadline => 'Mantén Kryfo *gratis para todos*';

  @override
  String get tipsLine => 'Sin anuncios, sin inversores, sin cuentas. Una propina ayuda a pagar los servidores y el trabajo en Kryfo.';

  @override
  String get tipsLeave => 'Dar una propina';

  @override
  String get tipsYours => 'Tuya';

  @override
  String get tipsAsking => 'Pidiendo los precios a Google Play';

  @override
  String get tipsBadgeOnly => 'Una propina te da una insignia de colaborador y nada más. Todo en Kryfo sigue gratis para todo el mundo, con propina o sin ella.';

  @override
  String get tipsThroughPlay => 'El pago pasa por Google Play. Nunca vemos los datos de tu tarjeta ni tu nombre.';

  @override
  String get tipsBadgeStays => 'La insignia vive en este teléfono. En Yo eliges si se muestra y si tus contactos la ven.';

  @override
  String get tipsRestore => 'Recuperar mi insignia';

  @override
  String get tipsRestoreLine => '¿Ya diste una propina? Tu insignia vuelve en cualquier teléfono con la misma cuenta de Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Tu insignia de colaborador ha vuelto',
        'patron': 'Tu insignia de mecenas ha vuelto',
        'guardian': 'Tu insignia de guardián ha vuelto',
        'other': 'Tu insignia de colaborador ha vuelto',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Esta cuenta de Google aún no tiene ninguna propina';

  @override
  String get tipsUnavailable => 'Las propinas pasan por Google Play. Aparecen aquí en cuanto Google Play funcione en este teléfono.';

  @override
  String get tipsSoon => 'Las propinas llegan aquí pronto.';

  @override
  String get tipsPending => 'Google Play aún está terminando tu pago. Tu insignia llega en cuanto se complete.';

  @override
  String get tipsFailed => 'Google Play no terminó el pago. Vuelve a intentarlo en un momento.';

  @override
  String get tipsThanks => 'Gracias';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Ya tienes la insignia de colaborador. No desbloquea nada más: todo en Kryfo sigue gratis para todo el mundo.',
        'patron': 'Ya tienes la insignia de mecenas. No desbloquea nada más: todo en Kryfo sigue gratis para todo el mundo.',
        'guardian': 'Ya tienes la insignia de guardián. No desbloquea nada más: todo en Kryfo sigue gratis para todo el mundo.',
        'other': 'Ya tienes la insignia de colaborador. No desbloquea nada más: todo en Kryfo sigue gratis para todo el mundo.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Gracias por la propina. Conservas tu insignia de colaborador, la más alta.',
        'patron': 'Gracias por la propina. Conservas tu insignia de mecenas, la más alta.',
        'guardian': 'Gracias por la propina. Conservas tu insignia de guardián, la más alta.',
        'other': 'Gracias por la propina. Conservas tu insignia de colaborador, la más alta.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Da una propina para que Kryfo siga siendo independiente';

  @override
  String chatDeviceLinked(Object name) {
    return '$name vinculó un dispositivo nuevo';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name quitó un dispositivo';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'No se pudo comprobar la lista de dispositivos de $name';
  }

  @override
  String get notesDropToKeep => 'Suelta aquí para guardarlo';

  @override
  String get notesKeepAnything => 'Guarda aquí textos, fotos y archivos. Aparecen en todos tus dispositivos.';

  @override
  String get notesGoneEverywhere => 'Se borra de todos tus dispositivos para siempre.';

  @override
  String get notesDeleteAllEverywhere => 'Todas las notas se borran de todos tus dispositivos para siempre.';

  @override
  String get notesDeleteAllHereOnly => 'Todas las notas se borran solo de este dispositivo. Tu teléfono las conserva.';

  @override
  String get notesAddItem => 'Añadir una foto o un archivo';

  @override
  String get notesVoiceNotKept => 'Tu mensaje de voz no se guardó';

  @override
  String get handleOlderKryfo => 'Usa una versión anterior de Kryfo. Pídele que la actualice y luego añádelo.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name usa una versión anterior de Kryfo. Tendrá que actualizarla para recibir mensajes aquí.';
  }

  @override
  String get groupMembersNeedUpdate => 'Algunos miembros usan una versión anterior de Kryfo. Tendrán que actualizarla para recibir mensajes aquí.';

  @override
  String get onboardingAlwaysOnNotice => 'Android necesita una notificación silenciosa fija para que los mensajes lleguen con Kryfo cerrado.';

  @override
  String get toolsSendToAChat => 'Enviar a un chat';

  @override
  String get toolsOneFileAtATime => 'Un archivo cada vez';

  @override
  String get toolsLockThisFile => 'Bloquear este archivo';

  @override
  String get toolsLockThisFileLine => 'Kryfo puede bloquearlo con una contraseña, para que solo lo abra quien la sepa.';

  @override
  String get toolsDropHere => 'Suelta aquí un archivo para abrirlo en una herramienta';

  @override
  String get toolsCopyPicture => 'Copiar imagen';

  @override
  String get toolsPictureCopied => 'Imagen copiada';

  @override
  String get toolsCouldNotCopy => 'No se pudo copiar la imagen';

  @override
  String get cleanNotYetHere => 'Esta imagen aún no se puede limpiar aquí';

  @override
  String get cleanNotYetHereLine => 'Una próxima actualización limpia imágenes como esta en el ordenador. Tu imagen sigue tal como estaba.';

  @override
  String get deskLinkRowHint => 'Usa aquí el Kryfo de tu teléfono';

  @override
  String get deskLinkHead => 'Usa aquí el Kryfo de tu teléfono';

  @override
  String get deskLinkLine => 'Esta computadora mostrará los chats y contactos de tu teléfono y enviará como tú.';

  @override
  String get deskLinkGoesTitle => 'Primero se borra esta computadora';

  @override
  String get deskLinkGoesLine => 'Se eliminan su propia identidad, sus chats y sus contactos en esta computadora. Los chats ocultos, el señuelo y Notas también se van. Los archivos que guardaste en tus propias carpetas se quedan.';

  @override
  String get deskLinkBackupRow => 'Hacer copia primero';

  @override
  String get deskLinkBackupHint => 'Guarda los chats de esta computadora en un archivo, con una frase de contraseña de 12 caracteres o más';

  @override
  String get deskLinkConfirmLine => 'Se borran la identidad y los chats de esta computadora. Luego Kryfo se abre de nuevo con el código para escanear.';

  @override
  String get deskLinkConfirmYes => 'Borrar y vincular';

  @override
  String get deskLinkReplace => 'Reemplazar la identidad de esta computadora';

  @override
  String get deskLinkErasing => 'Borrando esta computadora';

  @override
  String get deskLinkErasingLine => 'Kryfo se abre de nuevo en un momento con el código para escanear.';

  @override
  String get deskLinkNotStarted => 'No se pudo iniciar la vinculación. Vuelve a intentarlo más tarde.';

  @override
  String get settingsLinkedToYourPhone => 'Vinculado con tu teléfono';

  @override
  String get settingsLinkedPhoneHint => 'Las copias de seguridad y las invitaciones se quedan en el teléfono';

  @override
  String get settingsUnlinkComputer => 'Desvincular esta computadora';

  @override
  String get settingsUnlinkComputerTitle => '¿Desvincular esta computadora?';

  @override
  String get settingsUnlinkComputerLine => 'Se eliminan los chats de esta computadora. Tu teléfono lo conserva todo.';

  @override
  String get metaReaderColourProfileName => 'nombre del perfil de color';

  @override
  String get cleanPixelMarksStay => 'Las marcas ocultas en los propios píxeles, como las marcas de agua que esconden los generadores de imágenes, y todo lo que se ve en la imagen se quedan como están.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return '¿Descargar · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Descargando · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Esperando Wi-Fi · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Traducción de mensajes aún no disponible · $language';
  }

  @override
  String get translateWaitsWifi => 'Esperando Wi-Fi. La descarga empieza sola en cuanto este teléfono esté en Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Esperando Wi-Fi. La descarga empieza sola en cuanto este ordenador esté en Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Esperando Wi-Fi';

  @override
  String get translateWaitingTor => 'Esperando Tor';

  @override
  String get translateStalled => 'No llega nada desde hace un minuto. Seguimos intentándolo.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'Los mensajes se traducen en este teléfono y nunca salen de él. Para eso hacen falta los paquetes de idioma $language y $other, unos $size en total, descargados una vez por Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'Los mensajes se traducen en este ordenador y nunca salen de él. Para eso hacen falta los paquetes de idioma $language y $other, unos $size en total, descargados una vez por Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'Los mensajes se traducen en este teléfono y nunca salen de él. Para eso hacen falta los paquetes de idioma $language y $other, unos $size en total, descargados una vez desde nuestro servidor.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'Los mensajes se traducen en este ordenador y nunca salen de él. Para eso hacen falta los paquetes de idioma $language y $other, unos $size en total, descargados una vez desde nuestro servidor.';
  }

  @override
  String get translateLanguagesHint => 'Cada uno se descarga una vez y luego traduce en este teléfono';

  @override
  String get translateLanguagesHintDesk => 'Cada uno se descarga una vez y luego traduce en este ordenador';

  @override
  String get translateSuggested => 'Sugeridos';

  @override
  String get translateMoreLanguages => 'Más idiomas';

  @override
  String get translateWaysBoth => 'Desde y hacia el inglés';

  @override
  String get translateWaysInto => 'Solo traduce al inglés';

  @override
  String get translateWaysFrom => 'Solo traduce desde el inglés';

  @override
  String get translateGet => 'Descargar';

  @override
  String get translateRemove => 'Quitar';

  @override
  String translateRemoveTitle(Object language) {
    return '¿Quitar · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Esto libera $size. Las traducciones guardadas con él también se eliminan. Puedes volver a descargarlo cuando quieras.';
  }

  @override
  String get translateResumeShort => 'Reanudar';

  @override
  String get translateTagApp => 'Idioma de la app';

  @override
  String get translateTagRead => 'Lo lees';

  @override
  String get chatInboxAnswerFromPhone => 'Responde a este chat desde tu teléfono.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Se envía cuando tu teléfono esté en línea.';

  @override
  String get chatInboxFilesFromPhone => 'Envía archivos desde tu teléfono.';

  @override
  String get devicesManyAnswersNotice => 'Revisa tu ordenador';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name intentó enviar más de $count respuestas en una hora. Si no fuiste tú, quítalo.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name intentó borrar más de $count de tus mensajes en una hora. Si no fuiste tú, quítalo.';
  }

  @override
  String get fileViewInKryfo => 'Ver en Kryfo';

  @override
  String get fileOpenWith => 'Abrir con…';

  @override
  String get fileOpenWithNote => 'La otra app puede ver este archivo. Kryfo lo mantiene cifrado hasta entonces.';

  @override
  String get fileOtherAppKeepsCopy => 'La otra app guarda una copia.';

  @override
  String fileFrom(String name) {
    return 'De $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n líneas',
      one: '$n línea',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Este archivo no es texto. Puedes guardarlo o abrirlo con otra app.';

  @override
  String fileShowsFirst(String size) {
    return 'Aquí se ven los primeros $size. Guarda el archivo para leerlo entero.';
  }

  @override
  String filePages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n páginas',
      one: '$n página',
    );
    return '$_temp0';
  }

  @override
  String filePageOf(String page, String total) {
    return '$page / $total';
  }

  @override
  String filePage(String page) {
    return 'Página $page';
  }

  @override
  String get fileSearchIn => 'Buscar en el archivo';

  @override
  String get fileSearchHint => 'Buscar palabras en este PDF';

  @override
  String get fileCopyOutside => 'Se guarda una copia fuera de Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n hojas',
      one: '$n hoja',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n diapositivas',
      one: '$n diapositiva',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Buscar en este archivo';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n filas',
      one: '$n fila',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Ver como tabla';

  @override
  String get fileShowText => 'Ver como texto';

  @override
  String fileTableRow(String n) {
    return 'Fila $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Aquí se ven las primeras $n filas. Otra app puede abrirlas todas.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Aquí se ven las primeras $n columnas. Otra app puede abrirlas todas.';
  }

  @override
  String get filePictureNotHere => 'Kryfo no puede mostrar esta imagen aquí. Puedes guardarla o abrirla con otra app.';

  @override
  String get fileSvgSimple => 'Se muestra en forma sencilla. Otra app puede mostrar cada detalle.';

  @override
  String get fileZoomIn => 'Acercar';

  @override
  String get fileZoomOut => 'Alejar';

  @override
  String get filePdfLocked => 'Este PDF tiene contraseña. Ábrelo con otra app para leerlo.';

  @override
  String get filePdfUnreadable => 'Kryfo no puede mostrar este PDF. Puedes guardarlo o abrirlo con otra app.';

  @override
  String get soundOpenPlayer => 'Abre el reproductor';

  @override
  String get soundSpeed => 'Velocidad de reproducción';

  @override
  String get soundClosePlayer => 'Cerrar reproductor';

  @override
  String get soundPlayingInKryfo => 'Sonando en Kryfo';

  @override
  String get soundBack15 => 'Atrás 15 segundos';

  @override
  String get soundForward15 => 'Adelante 15 segundos';

  @override
  String get soundRepeat => 'Repetir';

  @override
  String get soundUpNext => 'A continuación';

  @override
  String soundVoiceFrom(String name) {
    return 'Mensaje de voz de $name';
  }

  @override
  String get sendSheetTo => 'Enviar a';

  @override
  String get sendSheetCleaned => 'Limpio antes de enviar';

  @override
  String get sendSheetCleanedSome => 'Las fotos y los vídeos se limpian';

  @override
  String get sendSheetFiles => 'Archivos';

  @override
  String get sendSheetRecent => 'Recientes';

  @override
  String get sendSheetChoosePhotos => 'Elegir fotos y vídeos';

  @override
  String get sendSheetBrowseFiles => 'Ver todos los archivos de este teléfono';

  @override
  String get sendSheetNoRecent => 'Aquí aparecen los archivos que envías y recibes en tus chats.';

  @override
  String sendSheetChosen(String n) {
    return 'Elegido, número $n';
  }

  @override
  String get sendSheetAsFile => 'Enviar como archivo';

  @override
  String get sendSheetAsFileLine => 'Calidad original, sin compresión';

  @override
  String sendSheetSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $n',
    );
    return '$_temp0';
  }

  @override
  String sharedWith(String name) {
    return 'Compartido con $name';
  }

  @override
  String sharedIn(String name) {
    return 'Compartido en $name';
  }

  @override
  String get sharedTabMedia => 'Fotos';

  @override
  String get sharedTabFiles => 'Archivos';

  @override
  String get sharedTabVoice => 'Voz';

  @override
  String get sharedTabLinks => 'Enlaces';

  @override
  String get sharedNoPhotos => 'Aquí aparecen las fotos enviadas en este chat.';

  @override
  String get sharedNoFiles => 'Aquí aparecen los archivos enviados en este chat.';

  @override
  String get sharedNoVoice => 'Aquí aparecen los mensajes de voz de este chat.';

  @override
  String get sharedNoLinks => 'Aquí aparecen los enlaces enviados en este chat.';

  @override
  String get sharedYourVoice => 'Tu mensaje de voz';

  @override
  String get sharedOpensLink => 'Abre el enlace en otra app';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Velocidad de reproducción $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at de $total';
  }

  @override
  String get chatReactHeart => 'Reaccionar con un corazón';

  @override
  String get homeDraftLabel => 'Borrador:';

  @override
  String homeDraftA11y(String text) {
    return 'Borrador: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle está libre, úsalo';
  }

  @override
  String get notifRequestsChannel => 'Solicitudes de mensajes';

  @override
  String get notifRequestsChannelLine => 'Primeros mensajes de personas que aún no has añadido';

  @override
  String get notifRequestPopups => 'Avisos emergentes de solicitudes';

  @override
  String get notifRequestPopupsHint => 'Activado, una solicitud nueva aparece con sonido. Desactivado, espera en silencio en tus notificaciones.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Abrir el chat';

  @override
  String bannerOpenWith(String name) {
    return 'Abrir el chat con $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos',
      one: '$countString mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Enviar sin sonido';

  @override
  String get composerSendHoldHint => 'Mantén pulsado para más opciones';

  @override
  String get homeGroupShotsLine => 'Mensaje';

  @override
  String get autoGetFilesWait => 'Los archivos se descargan cuando los tocas.';

  @override
  String fileSetGetAll(String size) {
    return 'Descargar todo · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Descargando $done de $total';
  }

  @override
  String fileUntil(String date) {
    return 'hasta el $date';
  }

  @override
  String trayToSend(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n para enviar',
    );
    return '$_temp0';
  }

  @override
  String get trayHint => 'Mantén pulsado un archivo para cambiarle el nombre. Cada archivo se limpia antes de enviarse.';

  @override
  String get trayHintSome => 'Mantén pulsado un archivo para cambiarle el nombre. Las fotos y los vídeos se limpian. Los demás archivos se envían tal cual.';

  @override
  String get trayTimeSoon => 'Menos de un minuto por Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Unos $n min por Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Menos de un minuto';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Unos $n min';
  }

  @override
  String get torNeedsTrying => 'Necesita una conexión Tor, intentándolo…';

  @override
  String trayMost(String size) {
    return 'hasta $size por archivo';
  }

  @override
  String get trayRenameHint => 'Mantén pulsado para renombrar';

  @override
  String get trayRenameTitle => 'Cambiar nombre';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Buscar archivos por nombre';

  @override
  String get filesClearSearch => 'Borrar búsqueda';

  @override
  String get filesAllTypes => 'Todos los tipos';

  @override
  String get filesTypeTitle => 'Mostrar archivos de tipo';

  @override
  String get filesTypeDocs => 'Documentos';

  @override
  String get filesTypeCode => 'Código y texto';

  @override
  String get filesTypeAudio => 'Audio';

  @override
  String get filesTypeVideo => 'Vídeos';

  @override
  String get filesTypeArchives => 'Archivos comprimidos';

  @override
  String get filesTypeOther => 'Otros archivos';

  @override
  String get filesFromAnyone => 'De cualquiera';

  @override
  String filesFrom(String name) {
    return 'De: $name';
  }

  @override
  String get filesFromTitle => 'Mostrar archivos de';

  @override
  String get filesSomeone => 'Un miembro';

  @override
  String get filesNewest => 'Más recientes';

  @override
  String get filesOldest => 'Más antiguos';

  @override
  String get filesLargest => 'Más grandes';

  @override
  String get filesOrderTitle => 'Ordenar archivos por';

  @override
  String get filesOnPhone => 'En este teléfono';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n archivos',
      one: '$n archivo',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Prueba otro nombre u otro filtro.';

  @override
  String get filesOpen => 'Abrir';

  @override
  String get filesShowInChat => 'Ver en el chat';

  @override
  String get spoilerLabel => 'Foto con spoiler';

  @override
  String get spoilerTapToSee => 'Toca para ver';

  @override
  String get selectStart => 'Seleccionar';

  @override
  String get selectDone => 'Dejar de seleccionar';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n seleccionados',
      one: '$n seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Quitar descarga';

  @override
  String get filesRemoveDownloadLine => 'Libera su espacio en este teléfono. El mensaje se queda. El archivo no se puede volver a descargar: pide que te lo envíen de nuevo si lo necesitas.';

  @override
  String get filesRemoveDownloadYes => 'Quitar';

  @override
  String get fileNotHere => 'Quitado de este teléfono';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Descartar $n archivos?',
      one: '¿Descartar 1 archivo?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Todavía no se ha enviado nada.';

  @override
  String get sendSheetDiscard => 'Descartar';

  @override
  String get sendSheetKeep => 'Conservarlos';

  @override
  String get fileDocUnreadable => 'Este documento no se puede mostrar aquí. Puedes guardarlo o abrirlo con otra app.';

  @override
  String get fileDocCut => 'El resto de este documento es demasiado largo para mostrarlo aquí.';

  @override
  String get mediaProgressPreparingNow => 'Preparando';

  @override
  String get mediaProgressFinishing => 'Terminando';

  @override
  String archiveMore(String n) {
    return '+ $n más';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size descomprimido';
  }

  @override
  String get archiveProtected => 'Protegido';

  @override
  String get settingsShareMenu => 'Mostrar chats en el menú de compartir';

  @override
  String get settingsShareMenuHint => 'Tus chats más recientes aparecen con su nombre cuando compartes desde otra app.';

  @override
  String get settingsShareMenuHintLocked => 'Tus chats más recientes aparecen con su nombre en el menú de compartir de otras apps solo mientras Kryfo está desbloqueado.';

  @override
  String get settingsShareMenuDisguised => 'Tus chats quedan fuera del menú de compartir mientras Kryfo lleva otro icono.';

  @override
  String get connCheckTitle => 'Revisar mi conexión';

  @override
  String get connCheckLine => 'Esto es todo lo que se compartiría: cómo sale Tor desde aquí, cuánto tardó y qué no pasó. Sin dirección IP, sin ubicación, sin líneas de puente, sin identificadores del dispositivo. Nada sale hasta que lo copies o lo envíes.';

  @override
  String get connCheckEnglish => 'La revisión está en inglés, para que se lea igual en todas partes.';

  @override
  String get connCheckAgain => 'Revisar de nuevo';

  @override
  String get connCheckSend => 'Enviar a Marios';

  @override
  String get storyRow => 'Comparte tu historia';

  @override
  String get storyHint => 'Por qué usas Kryfo, con tus propias palabras. Las historias solo se comparten con tu consentimiento.';

  @override
  String get storyHintAnon => 'Por qué usas Kryfo, con tus propias palabras. Puedes escribir de forma anónima, y las historias solo se comparten con tu consentimiento.';

  @override
  String get storyTemplate => 'Por qué uso Kryfo:\n\nQué está bloqueado donde vivo:\n\nRegión (opcional):\n';

  @override
  String get chatFindingMessage => 'Buscando el mensaje';

  @override
  String get chatMessageGone => 'Ese mensaje ya no está.';

  @override
  String get gifFavTab => 'Favoritos';

  @override
  String get gifFavAdd => 'Añadir a favoritos';

  @override
  String get gifFavAdded => 'Añadido a favoritos';

  @override
  String get gifFavCouldNotAdd => 'No se pudo añadir a favoritos. Inténtalo de nuevo.';

  @override
  String get gifFavRemove => 'Quitar de favoritos';

  @override
  String get gifFavRemoved => 'Quitado de favoritos';

  @override
  String get gifFavEdit => 'Editar favoritos';

  @override
  String get gifFavEditTitle => 'Tus *favoritos*';

  @override
  String get gifFavEditHint => 'Mantén y arrastra para ordenar. Toca la cruz para quitar.';

  @override
  String get gifFavKept => 'Guardados en este teléfono, cifrados. Funciona sin la búsqueda de GIF.';

  @override
  String get gifFavKeptDesk => 'Guardados en este ordenador, cifrados. Funciona sin la búsqueda de GIF.';

  @override
  String get gifFavEmptyTitle => 'Aún no hay favoritos';

  @override
  String get gifFavEmptyLine => 'Mantén pulsado un GIF en un chat o en GIF para añadirlo aquí.';

  @override
  String get gifFavMoveEarlier => 'Mover antes';

  @override
  String get gifFavMoveLater => 'Mover después';

  @override
  String gifFavTileA11y(String number) {
    return 'GIF favorito $number';
  }

  @override
  String get groupPhotoRowHint => 'La ven todos en el grupo';

  @override
  String get groupPhotoYouChanged => 'Cambiaste la foto del grupo';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name cambió la foto del grupo';
  }

  @override
  String get groupPhotoYouRemoved => 'Quitaste la foto del grupo';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name quitó la foto del grupo';
  }

  @override
  String get docTraceNames => 'nombres de autor';

  @override
  String get docTraceDates => 'fechas';

  @override
  String get docTraceApp => 'nombres de app y dispositivo';

  @override
  String get docTraceHistory => 'historial de edición';

  @override
  String get docTracePaths => 'rutas de carpetas';

  @override
  String get docTracePreview => 'imagen de vista previa';

  @override
  String get docTraceTags => 'datos de la canción';

  @override
  String get docTracePhotoDetails => 'datos de fotos';

  @override
  String get docTraceOther => 'otros datos ocultos';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Limpiado antes de enviar: $list';
  }

  @override
  String get docSendAsItIsTitle => '¿Enviarlo tal cual?';

  @override
  String get docCantCleanLine => 'Kryfo no puede limpiar este archivo. Sale tal cual.';

  @override
  String get docCantCleanLocked => 'Está protegido con contraseña, así que Kryfo no puede limpiarlo. Sale tal cual.';

  @override
  String get docCantCleanSigned => 'Está firmado, y limpiarlo rompería la firma. Sale tal cual.';

  @override
  String get docCantCleanPhoto => 'Kryfo no puede limpiar esta foto. Sale tal cual.';

  @override
  String get docSendAsItIs => 'Enviar tal cual';

  @override
  String get deskBarMinimize => 'Minimizar';

  @override
  String get deskBarMaximize => 'Maximizar';

  @override
  String get deskBarRestore => 'Restaurar';

  @override
  String get appearanceSystemBar => 'Usar la barra de título del sistema';

  @override
  String get appearanceSystemBarHint => 'Se aplica la próxima vez que se inicie Kryfo';

  @override
  String get reactHeart => 'Corazón';

  @override
  String get reactThumbsUp => 'Pulgar arriba';

  @override
  String get reactLaughing => 'Risa';

  @override
  String get reactSurprised => 'Sorpresa';

  @override
  String get reactSad => 'Tristeza';

  @override
  String get reactFire => 'Fuego';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, la tuya';
  }

  @override
  String get reactHoldHint => 'Reproducir el efecto grande';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, incluida la tuya. Toca para quitarla';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Toca para añadir la tuya';
  }

  @override
  String get fmtBarLabel => 'Formato';

  @override
  String get fmtBold => 'Negrita';

  @override
  String get fmtItalic => 'Cursiva';

  @override
  String get fmtUnderline => 'Subrayado';

  @override
  String get fmtStrike => 'Tachado';

  @override
  String get fmtCode => 'Código';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Enlace';

  @override
  String get fmtQuote => 'Cita';

  @override
  String get fmtList => 'Lista';

  @override
  String get fmtLinkHint => 'Pega o escribe un enlace';

  @override
  String get fmtLinkAdd => 'Añadir enlace';

  @override
  String get fmtLinkCancel => 'Dejar las palabras como están';

  @override
  String get fmtLinkSheetTitle => '¿Abrir este enlace?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'El texto dice «$words». Aquí es adonde lleva de verdad:';
  }

  @override
  String get fmtLinkOpen => 'Abrir';

  @override
  String get fmtLinkCopy => 'Copiar la dirección';

  @override
  String get fmtLinkCopied => 'Dirección copiada';

  @override
  String get fmtSpoilerHidden => 'Palabras ocultas, toca para verlas';

  @override
  String get fmtCodeLabel => 'Código';

  @override
  String get fmtCopy => 'Copiar';

  @override
  String get fmtCopied => 'Copiado';

  @override
  String get fmtCopyCode => 'Copiar código';

  @override
  String get reactHoldPill => 'Mantén ❤️ 🔥 😂 o Fokia para el efecto grande';

  @override
  String get fmtTipLead => 'Selecciona texto para darle formato, o escribe';

  @override
  String get fmtTipSamples => '**negrita** _cursiva_ ||spoiler||';

  @override
  String get backupTipPill => 'Haz una copia de seguridad de vez en cuando, por si pasa algo';

  @override
  String get linkCheckPillChecking => 'Comprobando vínculo…';

  @override
  String get linkCheckPillRetrying => 'No se pudo comprobar, reintentando';

  @override
  String get sendSheetOpenInGallery => 'Abrir en la galería';

  @override
  String get pickNotOnPhone => 'No llegó ninguna foto. Si solo está en la nube, ábrela primero en Google Fotos.';

  @override
  String get settingsBlockAi => 'Bloquear IA y capturas';

  @override
  String get settingsBlockAiLine => 'Impide las capturas de pantalla e impide que Gemini y otros asistentes lean Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Impide las capturas y la grabación de pantalla de la ventana de Kryfo, y la mantiene fuera de Windows Recall.';

  @override
  String get shareOfflineRow => 'Compartir Kryfo sin conexión';

  @override
  String get shareOfflineRowHint => 'Sin internet';

  @override
  String get shareNoKryfoYet => '¿Aún no tiene Kryfo?';

  @override
  String get shareGiveOffline => 'Dáselo sin conexión, de teléfono a teléfono';

  @override
  String get sharePickTitle => 'Compartir Kryfo';

  @override
  String get sharePickHead => '¿Sin internet?\n*Pásalo.*';

  @override
  String get sharePickLine => 'Dale Kryfo a alguien a tu lado. Sin tienda de apps, sin internet, sin nadie en medio.';

  @override
  String get shareHow => 'Cómo';

  @override
  String get sharePhoneToPhone => 'De teléfono a teléfono';

  @override
  String get shareBest => 'Mejor';

  @override
  String get sharePhoneHint => 'Tu teléfono crea un Wi-Fi pequeño. Escanean y descargan.';

  @override
  String get sharePhoneHintOwn => 'Activa tu punto de acceso. Escanean y descargan.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth o cualquier app';

  @override
  String get shareUsb => 'Guardar en una memoria USB o tarjeta SD';

  @override
  String get shareUsbHint => 'Para alguien que verás más tarde';

  @override
  String get shareYourWords => 'Las 4 palabras de tu Kryfo';

  @override
  String get shareTheirsShowSame => 'Su Kryfo muestra las mismas 4 palabras cuando está instalado.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · para teléfonos Android. Los iPhone solo instalan desde la App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Paso 1 de 2 · su teléfono';

  @override
  String get shareMakingWifi => 'Creando un Wi-Fi pequeño';

  @override
  String get shareMakingWifiLine => 'Solo para este teléfono y el suyo. Unos segundos.';

  @override
  String get shareScanToJoin => 'Escanea para unirte a mi Wi-Fi';

  @override
  String get shareQrJoinLabel => 'Código QR para unirse al Wi-Fi';

  @override
  String get shareNetwork => 'Red';

  @override
  String get sharePassword => 'Contraseña';

  @override
  String get shareOnlyTheseTwo => 'Solo para este teléfono y el suyo. No está conectado a internet.';

  @override
  String get shareLeftWifi => 'Tu teléfono dejó su propio Wi-Fi para esto. Kryfo usa datos móviles hasta que dejes de compartir.';

  @override
  String get shareTheyreConnected => 'Ya está conectado';

  @override
  String get shareStepOneHotspot => 'Paso 1 de 2 · tu punto de acceso';

  @override
  String get shareTurnOnHotspot => 'Activa tu punto de acceso';

  @override
  String get shareOwnLine => 'En esta versión de Android, Kryfo no puede crear el Wi-Fi por sí mismo. Es un solo interruptor en ajustes.';

  @override
  String get shareOpenHotspotSettings => 'Abrir ajustes del punto de acceso';

  @override
  String get shareOwnStep2 => 'Activa el punto de acceso Wi-Fi';

  @override
  String get shareOwnStep3 => 'Vuelve a Kryfo';

  @override
  String get shareHotspotOn => 'Tu punto de acceso está activado';

  @override
  String get shareWaitingHotspot => 'Esperando tu punto de acceso';

  @override
  String get shareOwnJoinLine => 'Se unen desde sus ajustes de Wi-Fi, con el nombre y la contraseña que muestran tus ajustes. Si tus datos móviles están activados, pueden usarlos mientras estén conectados.';

  @override
  String get shareStepTwo => 'Paso 2 de 2 · su cámara';

  @override
  String get shareScanToDownload => 'Escanea para descargar';

  @override
  String get shareQrPageLabel => 'Código QR para descargar Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'O abre $link';
  }

  @override
  String get shareWhileOpen => 'Este código funciona mientras esta pantalla esté abierta.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'descargas completas',
      one: 'descarga completa',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Descargando · $doneString de $totalString MB';
  }

  @override
  String get shareReadyNext => 'Listo para la siguiente persona';

  @override
  String get shareWaitingThem => 'Esperando';

  @override
  String get shareTheirsWillShow => 'Su Kryfo mostrará';

  @override
  String get shareCheckTogether => 'Comprobar juntos';

  @override
  String get shareKeepOpen => 'Mantén esta pantalla abierta hasta que terminen.';

  @override
  String get shareStop => 'Dejar de compartir';

  @override
  String get shareCheckTitle => 'Comprobar las 4 palabras';

  @override
  String get shareSameWords => '¿Las mismas *4 palabras?*';

  @override
  String get shareSameOk => 'Las 4 palabras te ayudan a notar una confusión. Para asegurarte de que es auténtica, compártela por tu propio Wi-Fi o con un cable.';

  @override
  String get shareSameBad => 'Palabras distintas: dile que no la use y que la borre.';

  @override
  String get shareBackToSharing => 'Volver a compartir';

  @override
  String get shareDoneHead => 'Kryfo *pasado*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personas lo recibieron de ti.',
      one: '1 persona lo recibió de ti.',
    );
    return '$_temp0 Pídeles que comprueben las 4 palabras antes de usarlo.';
  }

  @override
  String get shareDoneOwn => 'Ya no se comparte. Tu punto de acceso sigue activado, apágalo cuando termines.';

  @override
  String get shareNothingKept => 'No se guarda nada sobre quién descargó.';

  @override
  String get shareWifiOffKept => 'El Wi-Fi pequeño está apagado de nuevo. No se guarda nada sobre quién descargó.';

  @override
  String shareCheckVersionLine(String version) {
    return 'El suyo también debe decir Kryfo $version. ¿Una versión más antigua? Pídele que la borre.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Esta copia es Kryfo $version. La pantalla de tu amigo debe mostrar la misma versión.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Esto es Kryfo $version. Muestra la misma versión la primera vez que lo abres.';
  }

  @override
  String get sharePageAfter => 'Después de instalar, borra el archivo descargado y olvida este Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Aún no comprobado con la versión publicada. Kryfo lo comprueba cuando Tor esté conectado.';

  @override
  String get shareDeskOwnOther => 'No coincide con la versión publicada, así que Kryfo no lo entrega.';

  @override
  String get shareDeskOwnCheckHead => 'Kryfo solo entrega instaladores que ha comprobado';

  @override
  String get shareWifiOffKryfoKept => 'El Wi-Fi pequeño está apagado de nuevo. Kryfo no guarda nada sobre quién descargó.';

  @override
  String get shareShowMyQr => 'Mostrar mi QR para agregarme';

  @override
  String get shareStopped => 'Se dejó de compartir';

  @override
  String get shareStoppedZero => 'Nadie descargó esta vez. El Wi-Fi pequeño está apagado de nuevo.';

  @override
  String get shareStoppedZeroOwn => 'Nadie descargó esta vez. Tu punto de acceso sigue activado, apágalo en ajustes cuando quieras.';

  @override
  String get shareStoppedLeft => 'Saliste de la pantalla de compartir, así que Kryfo dejó de compartir. Una descarga en curso tuvo 2 minutos para terminar.';

  @override
  String get shareStoppedLock => 'Kryfo se bloqueó, así que se dejó de compartir. Una descarga en curso tuvo 2 minutos para terminar.';

  @override
  String get shareStoppedGuess => 'Alguien probó demasiados enlaces equivocados, así que Kryfo se detuvo por seguridad. Empieza de nuevo para tener un código nuevo.';

  @override
  String get shareStartAgain => 'Empezar de nuevo';

  @override
  String get shareFailedHead => 'Tu teléfono no inició el Wi-Fi';

  @override
  String get shareFailedLine => 'Pasa cuando tu punto de acceso u otro Wi-Fi compartido ya está activado. Apágalo y vuelve a intentarlo.';

  @override
  String get shareFileInstead => 'Enviar el archivo de la app';

  @override
  String shareSignedSize(String size) {
    return '$size · firmado por Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share y Bluetooth funcionan sin internet. Cuando lo instalen, comprueben juntos las 4 palabras.';

  @override
  String get shareChooseApp => 'Elegir una app';

  @override
  String get shareUsbLine => 'Conecta la memoria o mete la tarjeta y elígela. Kryfo guarda el archivo de la app y una nota corta con las 4 palabras.';

  @override
  String get shareUsbNoteHint => 'Las 4 palabras y cómo comprobarlas';

  @override
  String get shareChooseWhere => 'Elegir dónde';

  @override
  String get shareUsbPlace => 'la memoria o la tarjeta';

  @override
  String get shareSaveToUsb => 'Guardar en USB';

  @override
  String shareCopyingTo(String place) {
    return 'Copiando Kryfo a $place';
  }

  @override
  String get shareKeepPlugged => 'Déjala conectada hasta que termine.';

  @override
  String shareSavedTo(String place) {
    return 'Guardado en *$place*';
  }

  @override
  String get shareSavedLater => 'Quien lo reciba después: instala la app y comprueba que sus 4 palabras coinciden con la nota.';

  @override
  String shareNoSpace(String place) {
    return 'No hay espacio suficiente en $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'Kryfo necesita $need ahí. Hay $free libres.';
  }

  @override
  String get shareSaveFailed => 'Kryfo no pudo guardar ahí';

  @override
  String get shareSaveFailedLine => 'Puede que se haya sacado la memoria o la tarjeta. Vuelve a intentarlo o elige otro lugar.';

  @override
  String get shareChooseAnother => 'Elegir otro lugar';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version para Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Instala $file y ábrelo. Kryfo muestra 4 palabras la primera vez que se abre. Deben ser:';
  }

  @override
  String get shareNoteSame => 'Cada copia de F-Droid, GitHub y kryfo.app muestra estas mismas palabras. ¿Palabras distintas? No la uses. Bórrala.';

  @override
  String shareWordsSaid(String words) {
    return 'Las 4 palabras: $words';
  }

  @override
  String get sharePageFriend => 'Alguien comparte Kryfo contigo. Sin internet.';

  @override
  String sharePageDownload(String size) {
    return 'Descargar Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Para teléfonos Android';

  @override
  String get sharePageForAndroidNewer => 'Para teléfonos Android. Este archivo es para teléfonos nuevos. Si un teléfono antiguo dice «No se instaló la aplicación», consigue Kryfo más tarde en kryfo.app o F-Droid.';

  @override
  String get sharePageThen => 'Después';

  @override
  String get sharePageStep1 => 'Si tu navegador pregunta, toca Conservar';

  @override
  String get sharePageStep2 => 'Abre el archivo y permite instalar desde este navegador';

  @override
  String get sharePageStep3 => 'Abre Kryfo y comprueba las 4 palabras con quien te lo comparte';

  @override
  String get sharePageWordsLabel => 'El Kryfo de quien te lo comparte muestra estas 4 palabras';

  @override
  String get sharePageWordsLine => 'Kryfo las muestra la primera vez que lo abres. ¿Palabras distintas? No lo uses. Bórralo.';

  @override
  String sharePageVerifier(String start, String end) {
    return '¿Tienes AppVerifier? La huella empieza por $start y termina en $end.';
  }

  @override
  String get sharePageIosA => 'Esta página tiene Kryfo para teléfonos Android.';

  @override
  String get sharePageIosB => 'Los iPhone solo instalan apps desde la App Store.';

  @override
  String get shareRxIsReal => '¿Es este el Kryfo de verdad?';

  @override
  String get shareRxCompare => 'Compara estas *4 palabras*';

  @override
  String get shareRxLine => 'Quien te lo compartió ve las mismas 4 palabras. Te ayudan a notar una confusión. Para asegurarte de que es auténtica, consíguela por el propio Wi-Fi de esa persona o con un cable.';

  @override
  String get shareRxSigned => 'Las mismas palabras en cada copia de Android de F-Droid, GitHub y kryfo.app';

  @override
  String get shareRxDifferent => '¿Palabras distintas? No lo uses. Bórralo y consigue Kryfo de nuevo.';

  @override
  String get shareRxTheyDont => 'No coinciden';

  @override
  String get shareRxTheyMatch => 'Coinciden';

  @override
  String get shareRxWelcome => 'Te damos la bienvenida a *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'Las palabras coinciden. Vamos a configurarlo.';

  @override
  String get shareRxSetUp => 'Configurar Kryfo';

  @override
  String get shareGiveOfflinePc => 'Dáselo sin internet, desde este ordenador';

  @override
  String get shareKryfoWindows => 'Kryfo para Windows';

  @override
  String get shareKryfoLinux => 'Kryfo para Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo para teléfonos Android';

  @override
  String get shareDeskPickLine => 'Dale Kryfo a la gente cerca de ti, directamente desde este ordenador. Sin tienda de apps, sin nadie en medio.';

  @override
  String get shareDeskSmallWifi => 'Crear un Wi-Fi pequeño';

  @override
  String get shareDeskSmallHintWin => 'Solo para este ordenador y el suyo, lo más seguro en sitios públicos. Si Windows no puede, abrimos sus ajustes de zona con cobertura.';

  @override
  String get shareDeskSmallHintLinux => 'Solo para este ordenador y el suyo, lo más seguro en sitios públicos.';

  @override
  String get shareDeskLan => 'En este Wi-Fi o red';

  @override
  String get shareDeskLanHint => 'Para otros ordenadores. Abren un enlace y descargan.';

  @override
  String get shareDeskLanPhones => 'Los teléfonos Android lo reciben por un Wi-Fi pequeño o una memoria USB, así nadie en esta red puede cambiar el archivo.';

  @override
  String get shareDeskLanPhonesUsb => 'Los teléfonos Android lo reciben por una memoria USB, así nadie en esta red puede cambiar el archivo.';

  @override
  String get sharePageAndroidLan => 'Este ordenador da Kryfo para Android solo por su propio Wi-Fi o una memoria USB, así nadie en una red compartida puede cambiar el archivo. Pide a tu amigo una de las dos.';

  @override
  String get shareDeskReplaceHead => '¿Reemplazar archivos con el mismo nombre?';

  @override
  String get shareDeskReplaceLine => 'Esta carpeta ya tiene archivos con estos nombres. Las copias de Kryfo ocupan su lugar.';

  @override
  String get shareDeskReplace => 'Reemplazar';

  @override
  String get shareDeskUsb => 'Guardar en una memoria USB o carpeta';

  @override
  String get shareDeskWhat => 'Lo que comparte este ordenador';

  @override
  String get shareDeskReady => 'Listo';

  @override
  String get shareDeskNoCopy => 'Aún no hay copia de su instalador en este ordenador';

  @override
  String get shareDeskAndroidRow => 'Teléfonos Android';

  @override
  String get shareDeskAndroidGet => 'Aún no está en este ordenador. Consíguelo una vez, por Tor.';

  @override
  String get shareDeskMakingLine => 'Solo para este ordenador y su teléfono. Unos segundos.';

  @override
  String get shareDeskOnlyTwo => 'Solo para este ordenador y su teléfono. No está conectado a internet.';

  @override
  String get shareDeskOnlineLine => 'Solo para este ordenador y su teléfono. Mientras estén conectados, pueden usar el internet de este ordenador.';

  @override
  String get shareDeskLeftWifi => 'Este ordenador dejó su propio Wi-Fi para esto. Vuelve a conectarse cuando dejes de compartir.';

  @override
  String get shareDeskStepWin => 'Paso 1 de 2 · zona con cobertura de Windows';

  @override
  String get shareDeskTurnOnWin => 'Activa la zona con cobertura inalámbrica móvil en Windows';

  @override
  String get shareDeskWinLine => 'El Wi-Fi de este ordenador no puede crear uno para Kryfo. Windows sí, con un interruptor.';

  @override
  String get shareDeskWinStep2 => 'Activa la zona con cobertura inalámbrica móvil';

  @override
  String get shareDeskWinOn => 'La zona con cobertura inalámbrica móvil está activada';

  @override
  String get shareDeskWinWaiting => 'Esperando la zona con cobertura inalámbrica móvil';

  @override
  String get shareDeskWinJoin => 'Se conectan con el nombre y la contraseña que muestra Windows allí. Si este ordenador tiene internet, pueden usarlo mientras estén conectados.';

  @override
  String get shareDeskOnWifi => 'En este Wi-Fi';

  @override
  String get shareDeskFirewall => 'Windows pregunta si deja que Kryfo llegue a esta red. Elige redes privadas.';

  @override
  String get shareDeskOnlyNetwork => 'Solo en esta red. No se puede llegar desde internet.';

  @override
  String get shareDeskOnlySmall => 'Solo en este Wi-Fi pequeño.';

  @override
  String get shareDeskNewLink => 'El enlace es nuevo cada vez que abres esto.';

  @override
  String get shareDeskPublicHint => 'En una cafetería u otro Wi-Fi público, mejor crea un Wi-Fi pequeño o usa una memoria USB.';

  @override
  String get shareDeskPublicHintUsb => 'En una cafetería u otro Wi-Fi público, mejor usa una memoria USB.';

  @override
  String get shareDeskCanGet => 'Lo que pueden conseguir · comprobad las 4 palabras';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command empieza por $hex';
  }

  @override
  String get shareDeskSameAndroid => 'Las mismas palabras en cada copia de Android de F-Droid, GitHub y kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Los teléfonos que abren el enlace ven «Este ordenador solo tiene $name».';
  }

  @override
  String get shareDeskKeepOpen => 'Deja esta ventana abierta hasta que terminen.';

  @override
  String get shareDeskBlockedHead => 'El otro dispositivo no llega a este ordenador';

  @override
  String get shareDeskBlockedWin => 'Comprobad que estáis en el mismo Wi-Fi. Si Windows preguntó por Kryfo, permítelo en redes privadas.';

  @override
  String get shareDeskBlockedLinux => 'Puede que un cortafuegos de este ordenador esté bloqueando Kryfo. Permítelo, o usa una memoria USB.';

  @override
  String get shareDeskUseUsb => 'Mejor usar una memoria USB';

  @override
  String get shareDeskUseUsbShort => 'Usar una memoria USB';

  @override
  String get shareDeskPublicHead => 'Esta red no sirve para compartir';

  @override
  String get shareDeskPublicLine => 'Aquí se puede llegar a este ordenador desde internet, así que Kryfo no abre una página. Mejor crea un Wi-Fi pequeño o usa una memoria USB.';

  @override
  String get shareDeskPublicLineUsb => 'Aquí se puede llegar a este ordenador desde internet, así que Kryfo no abre una página. Mejor usa una memoria USB.';

  @override
  String get shareDeskOfflineHead => 'Este ordenador no está en ninguna red';

  @override
  String get shareDeskOfflineLine => 'Conéctate a un Wi-Fi, crea un Wi-Fi pequeño o usa una memoria USB.';

  @override
  String get shareDeskOfflineLineUsb => 'Conéctate a un Wi-Fi o a una red, o usa una memoria USB.';

  @override
  String get shareDeskFailedHead => 'Este ordenador no inició el Wi-Fi';

  @override
  String get shareDeskFailedLine => 'Puede que su Wi-Fi esté ocupado o apagado. Inténtalo de nuevo, o comparte en este Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'Kryfo no pudo abrir su página';

  @override
  String get shareDeskNoPageLine => 'Inténtalo de nuevo. Si sigue pasando, usa una memoria USB.';

  @override
  String get shareDeskPageOff => 'La página está apagada y su puerto cerrado.';

  @override
  String get shareDeskWinOffLine => 'La página de Kryfo está apagada. Desactiva la zona con cobertura inalámbrica móvil en la configuración de Windows cuando termines.';

  @override
  String get shareDeskStoppedZero => 'Esta vez nadie descargó. La página está apagada y su puerto cerrado.';

  @override
  String get shareDeskUsbLine => 'Elige qué guardar y luego la memoria o carpeta. Va con una nota corta con las 4 palabras.';

  @override
  String get shareDeskNoteHint => 'Las 4 palabras y los comandos de hash';

  @override
  String get shareDeskTotal => 'Total';

  @override
  String get shareDeskChooseFolder => 'Elegir una carpeta';

  @override
  String get shareDeskOpenFolder => 'Abrir carpeta';

  @override
  String get shareDeskSavedLater => 'Quien lo reciba después: que compare las 4 palabras o el hash del archivo con la nota antes de abrirlo.';

  @override
  String get shareDeskSpaceFewer => 'Desmarca un archivo o elige otro sitio.';

  @override
  String get shareDeskSpaceOther => 'Elige otro sitio.';

  @override
  String get shareDeskPickFewer => 'Elegir menos archivos';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, compartido sin internet';
  }

  @override
  String get shareDeskNoteCheck => 'Comprueba un archivo antes de abrirlo o instalarlo. El hash SHA-256 de un archivo de ordenador empieza por los mismos caracteres que abajo. Un archivo de Android muestra sus 4 palabras la primera vez que se abre Kryfo.';

  @override
  String get shareDeskNoCopyHead => 'Este ordenador aún no tiene copia de su instalador';

  @override
  String get shareDeskNoCopyWin => 'Kryfo guarda una cuando se instala con el archivo de instalación. Las instalaciones zip y las más antiguas no la tienen.';

  @override
  String get shareDeskNoCopyLinux => 'Kryfo guarda una cuando install.sh recibe el tar.gz del que vino.';

  @override
  String get shareDeskStillAndroid => 'Aun así puede dar Kryfo para teléfonos Android.';

  @override
  String get shareDeskGetAndroidLine => 'Puede dar Kryfo para teléfonos Android cuando lo consigas, por Tor.';

  @override
  String get shareDeskGetAndroid => 'Conseguir la versión de Android';

  @override
  String get shareDeskOtherTitle => 'Conseguir las otras versiones';

  @override
  String get shareDeskOtherHead => 'Consíguelas *por Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Consiguiéndolas *por Tor*';

  @override
  String get shareDeskOtherLine => 'Desde la página de versiones de Kryfo. Cada archivo se comprueba con las sumas de comprobación y la clave de firma de Kryfo antes de guardarlo.';

  @override
  String get shareDeskOtherKeep => 'Mientras tanto puedes seguir usando Kryfo.';

  @override
  String get shareDeskOtherTor => 'Solo los archivos de esta versión de Kryfo. Nada empieza solo.';

  @override
  String shareDeskAlready(String size) {
    return 'Ya en este ordenador · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · la mayoría de teléfonos';

  @override
  String get shareDeskAndroidOlder => 'Android · teléfonos antiguos';

  @override
  String get shareDeskMostHint => 'El archivo más pequeño, para la mayoría de teléfonos';

  @override
  String get shareDeskChecked => 'Comprobado';

  @override
  String get shareDeskNext => 'Siguiente';

  @override
  String get shareDeskNotKept => 'No guardado';

  @override
  String get shareDeskConnecting => 'Conectando por Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done de $total';
  }

  @override
  String get shareDeskFetchSig => 'No está firmado por Kryfo, así que se borró';

  @override
  String get shareDeskFetchHash => 'No coincidía con las sumas de comprobación de Kryfo, así que se borró';

  @override
  String get shareDeskFetchSpace => 'No hay espacio suficiente en este ordenador';

  @override
  String get shareDeskFetchNet => 'Se cortó la conexión. Inténtalo de nuevo para seguir donde se quedó.';

  @override
  String get shareDeskStoppedGetting => 'Detenido. Inténtalo de nuevo para seguir donde se quedó.';

  @override
  String get shareDeskGetThem => 'Conseguirlas';

  @override
  String get shareDeskStopGetting => 'Dejar de conseguirlas';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Descargar $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'También aquí:';

  @override
  String get sharePageBeforeRun => 'Antes de abrirlo';

  @override
  String get sharePageCheckPs => 'Comprueba el archivo en PowerShell:';

  @override
  String get sharePageCheckTerm => 'Comprueba el archivo en una terminal:';

  @override
  String sharePageHashStarts(String hex) {
    return 'El hash empieza por $hex. La pantalla de tu amigo muestra lo mismo, con estas 4 palabras:';
  }

  @override
  String get sharePageSmartScreen => 'Puede que Windows diga que protegió tu PC. Elige «Más información» y luego «Ejecutar de todas formas».';

  @override
  String get sharePageDiffStart => '¿Empieza distinto? No lo abras. Bórralo.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Este ordenador solo tiene $name.';
  }

  @override
  String get sharePageAskAndroid => 'Pide a tu amigo que consiga primero la versión de Android, o que te envíe el archivo de la app de otra forma.';

  @override
  String get shareRxBadHead => 'No uses esta copia';

  @override
  String get shareRxBadLine => 'Bórrala ahora. Luego consigue Kryfo en kryfo.app, F-Droid o de alguien de confianza.';

  @override
  String get shareRxDelete => 'Borrar esta app';

  @override
  String get shareRxCompareAgain => 'Comparar otra vez';

  @override
  String get shareRxRedHead => 'Esta copia no está firmada por Kryfo';

  @override
  String get shareRxRedLine => 'Sus 4 palabras no son las de Kryfo. No la uses. Bórrala y consigue Kryfo de nuevo.';

  @override
  String shareRxRedCard(String words) {
    return 'Las palabras de Kryfo son $words, en cada copia de F-Droid, GitHub y kryfo.app.';
  }

  @override
  String get shareAppFile => 'Enviar el archivo de la app';

  @override
  String get shareWordsAskLine => 'Pídele que lea en voz alta las 4 palabras que muestra su Kryfo. Estas son las tuyas.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotos guardadas',
      one: '$n foto guardada',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n vídeos guardados',
      one: '$n vídeo guardado',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotos y vídeos guardados',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return 'Guardados $saved de $total. Abre los demás en el visor para guardarlos.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'unos $size';
  }

  @override
  String get voiceHowTitle => 'Cómo funciona';

  @override
  String get voiceHowWhat => 'Los mensajes de voz se convierten en texto que puedes leer justo debajo de cada uno.';

  @override
  String get voiceHowHere => 'Todo funciona en este teléfono, incluso sin internet. Nada de lo que escuchas se envía a ningún sitio.';

  @override
  String get voiceHowHereDesk => 'Todo funciona en este ordenador, incluso sin internet. Nada de lo que escuchas se envía a ningún sitio.';

  @override
  String voiceHowSize(String size) {
    return 'El modelo de voz, Whisper, ocupa unos $size. Eso le permite entender muchos idiomas sin conexión. Se descarga una vez, solo por Wi-Fi salvo que lo cambies.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Para borrarlo, toca la papelera junto a $model. Las transcripciones ya hechas se quedan.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n mensajes nuevos',
      one: '$n mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m mensajes nuevos en $c chats',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Al cerrar la ventana';

  @override
  String get desktopCloseKeep => 'Seguir en marcha';

  @override
  String get desktopCloseQuit => 'Salir de Kryfo';

  @override
  String get desktopCloseKeepLine => 'Kryfo se queda en la bandeja y los mensajes siguen llegando.';

  @override
  String get desktopCloseQuitLine => 'Kryfo se cierra. Los mensajes llegan cuando lo vuelves a abrir.';

  @override
  String get desktopStartRowWindows => 'Iniciar Kryfo con Windows';

  @override
  String get shareInChat => 'Enviar en un chat de Kryfo';

  @override
  String get shareInChatHint => 'A un contacto con la última versión de Kryfo, que pueda pasarlo';

  @override
  String get shareChatLimit => 'Los archivos llegan hasta 50 MB. Solo el archivo de la app de Kryfo puede pasar de ahí.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version para Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo para Android';

  @override
  String get shareChatNeedsLatest => 'Necesita la última versión de Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name necesita la última versión de Kryfo para recibirlo. Cuando actualice, inténtalo de nuevo.';
  }

  @override
  String get shareChatUnknown => 'Kryfo verá su versión cuando te escriba';

  @override
  String shareChatUnknownLine(String name) {
    return 'Kryfo verá qué versión tiene $name cuando te escriba. Luego inténtalo de nuevo.';
  }

  @override
  String get shareChatCantTake => 'Su Kryfo no puede recibir archivos de la app';

  @override
  String get shareChatOnPhone => 'Ábrelo en tu teléfono';

  @override
  String get shareChatNotSent => 'Kryfo no pudo confirmar la firma de esta copia, así que se queda aquí.';

  @override
  String shareChatSending(int done, int total) {
    return 'Enviando · $done de $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Descargar · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done de $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'No hay espacio suficiente. Necesita $need y hay $free libres.';
  }

  @override
  String shareChatWords(String words) {
    return 'Sus 4 palabras: $words';
  }

  @override
  String get shareChatSave => 'Guardar';

  @override
  String get shareChatPass => 'Pásalo';

  @override
  String get shareChatInstallLine => 'Los archivos guardados se instalan desde tu app Archivos.';

  @override
  String get shareChatRefused => 'Este archivo no estaba firmado por Kryfo, así que Kryfo lo borró.';

  @override
  String get linkConfirmTitle => 'Confirma desde tu teléfono';

  @override
  String get linkConfirmLine => 'Abre Kryfo en tu teléfono. Cuando confirme que este ordenador sigue vinculado, tus mensajes se enviarán desde aquí.';

  @override
  String get devicesLinkOwnWarning => 'Vincula solo un ordenador que sea tuyo y que tengas delante. Quien vincules podrá leer y enviar todos tus mensajes.';

  @override
  String get devicesNewComputerNotice => 'Nuevo ordenador vinculado';

  @override
  String get devicesNewComputerShade => 'Puede leer y enviar tus mensajes. Si no es tuyo, abre Kryfo y quítalo.';

  @override
  String get notesSyncedWithDevices => 'Sincronizado con tus dispositivos';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'Kryfo $version está listo';
  }

  @override
  String get pcUpdateReadyLine => 'Descargado y comprobado. Kryfo se reinicia para actualizarse.';

  @override
  String get pcUpdateNow => 'Actualizar';

  @override
  String get pcUpdateLater => 'Más tarde';

  @override
  String get pcUpdateRefused => 'Esta descarga no coincidía con la versión firmada, así que no se instaló nada. Consigue Kryfo en la página de descarga.';

  @override
  String get pcUpdateNoFolder => 'Kryfo no puede actualizar su propia carpeta aquí. La página de descarga tiene la nueva versión.';

  @override
  String get pcUpdateCouldNotStart => 'No se pudo iniciar la actualización. Inténtalo de nuevo en un momento.';

  @override
  String get findNameRow => 'Buscar por @name';

  @override
  String get findNameRowLine => 'Busca a alguien por su nombre público';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Escribe al menos 3 letras o cifras';

  @override
  String get settingsCantStop => 'Lo que Kryfo no puede impedir';

  @override
  String get cantStopLede => 'Cada función de Kryfo hace lo que dice. Aquí está dónde termina cada una.';

  @override
  String get cantStopShotsHead => 'El bloqueo de capturas en chats, grupos y salas';

  @override
  String get cantStopShotsA11y => 'Las apps a las que diste permiso para leer la pantalla (apps de accesibilidad) pueden seguir leyendo el chat.';

  @override
  String get cantStopShotsMod => 'Un teléfono rooteado o modificado, o una copia de Kryfo cambiada para ignorar el bloqueo.';

  @override
  String get cantStopShotsDesk => 'En computadoras con Linux las capturas no se pueden bloquear. En Windows lo cubre Bloquear IA y capturas.';

  @override
  String get cantStopAiHead => 'Bloquear IA y capturas';

  @override
  String get cantStopAiA11y => 'En Android 8 a 13, las apps a las que diste acceso a la pantalla (accesibilidad) pueden seguir leyendo Kryfo. Desde Android 14, solo pueden las herramientas de accesibilidad reales como TalkBack.';

  @override
  String get cantStopAiGemini => 'La automatización de pantalla más reciente de Gemini (Android 16, algunos teléfonos Pixel y Galaxy) solo funciona en las apps que tú eliges, y Kryfo no es una de ellas. Aún no hemos podido probarla.';

  @override
  String get cantStopAiKeyboard => 'La app de tu teclado ve lo que escribes, en Kryfo como en cualquier app. Usa un teclado en el que confíes.';

  @override
  String get cantStopAiDesk => 'En Windows, Recall y la captura de pantalla están bloqueados. Linux no puede bloquearlos.';

  @override
  String get cantStopIconHead => 'Ocultar el icono de la app';

  @override
  String get cantStopIconApps => 'Otras apps de tu teléfono pueden seguir viendo que Kryfo está instalado.';

  @override
  String get cantStopIconAndroid => 'Los propios diálogos y avisos de Android pueden mostrar su nombre.';

  @override
  String get cantStopDeviceHead => 'Quitar un dispositivo vinculado';

  @override
  String get cantStopDeviceKept => 'Un dispositivo que alguien haya manipulado puede quedarse con los mensajes que ya tiene.';

  @override
  String get cantStopCleanHead => 'Limpiar fotos y videos';

  @override
  String get cantStopCleanMarks => 'Las marcas de agua invisibles y la huella propia del sensor de la cámara se quedan en la imagen.';

  @override
  String get cantStopCleanShown => 'Lo que muestra la imagen (caras, lugares, reflejos) también se queda.';

  @override
  String get cantStopPassHead => 'La frase de contraseña en una computadora';

  @override
  String get cantStopPassGuess => 'Quien copie la carpeta de Kryfo puede probar frases de contraseña en su propia computadora. Cuatro o más palabras al azar aguantan; una frase corta no.';

  @override
  String get cantStopOnSite => 'Leerlo en kryfo.app';

  @override
  String get trayVideoDeskLine => 'Desde un ordenador, los videos van en calidad completa.';

  @override
  String get fileNeedsTor => 'Los archivos grandes van por Tor. Tócalo para enviarlo cuando Tor esté conectado.';

  @override
  String get shareKryfoOlder => 'Kryfo para teléfonos antiguos';

  @override
  String get sharePickFirst => 'Elige el primero. Si no se instala, prueba el otro.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Consíguelo primero · $size';
  }

  @override
  String get shareOlderHint => 'Para teléfonos donde el primero no se instala';

  @override
  String get shareFetchSpacePhone => 'No hay suficiente espacio en este teléfono';

  @override
  String shareGetFirstAbout(String size) {
    return 'Consíguelo primero · unos $size';
  }

  @override
  String get nameOfferTitle => 'Consigue un @name';

  @override
  String get nameOfferLine => 'Para que te agreguen por nombre';

  @override
  String get nameOfferYours => 'Tu @name';

  @override
  String handleRemoveLock(Object handle) {
    return 'Nadie puede reservar @$handle durante 30 días.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle quitado';
  }

  @override
  String get handleListOff => 'Desactivado: aún pueden agregarte escribiendo tu @name exacto.';

  @override
  String get handleListOn => 'Activado: tu @name aparece cuando alguien escribe parte de él en la búsqueda.';

  @override
  String get handleTakeBack => 'Lo soltaste hace poco. Solo tú puedes recuperarlo.';

  @override
  String get contactWhoTheyAre => 'Quién es';

  @override
  String get contactWordsAreTheirs => 'Sus tres palabras. El número de seguridad demuestra que es esa persona.';
}
