// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get atmosphereNone => 'Nenhuma';

  @override
  String get atmosphereEmber => 'Brasa';

  @override
  String get atmosphereDusk => 'Crepúsculo';

  @override
  String get atmosphereMoss => 'Musgo';

  @override
  String get atmosphereRose => 'Rosa';

  @override
  String get atmosphereDots => 'Bolinhas';

  @override
  String get atmosphereGrid => 'Grade';

  @override
  String get atmosphereWaves => 'Ondas';

  @override
  String get atmosphereDoodle => 'Rabiscos';

  @override
  String get atmosphereRain => 'Chuva';

  @override
  String get atmosphereLateNight => 'Madrugada';

  @override
  String get atmosphereWarmAfternoon => 'Tarde quente';

  @override
  String get atmosphereSnow => 'Neve';

  @override
  String get atmosphereDesert => 'Deserto';

  @override
  String get atmospherePaper => 'Papel';

  @override
  String get accentYellow => 'Amarelo';

  @override
  String get accentGrey => 'Cinza';

  @override
  String get accentPurple => 'Roxo';

  @override
  String get accentLime => 'Lima';

  @override
  String get accentVelvet => 'Veludo';

  @override
  String get accentBlue => 'Azul';

  @override
  String get appearancePreview => 'Prévia das suas conversas nesta cor';

  @override
  String get appearanceSampleIn => 'Ainda está de pé hoje à noite?';

  @override
  String get appearanceSampleOut => 'Sim. Às oito, no lugar de sempre.';

  @override
  String get appearanceSampleButton => 'Responder';

  @override
  String get appearanceAccentHint => 'Os botões, suas próprias mensagens e os links usam essa cor. O ícone do app continua amarelo.';

  @override
  String get appearanceChatWallpaper => 'Papel de parede das conversas';

  @override
  String get appearanceEveryChat => 'Todas as conversas';

  @override
  String get appearanceWallpaperHint => 'O papel de parede próprio de uma conversa, escolhido no menu dela, vem primeiro. As fotos ficam neste celular, criptografadas com suas conversas.';

  @override
  String get appearanceWallpaperHintDesk => 'O papel de parede próprio de uma conversa, escolhido no menu dela, vem primeiro. As fotos ficam neste computador, criptografadas com suas conversas.';

  @override
  String get backupThatPassphraseDoesNot => 'Essa frase-senha não abre este arquivo';

  @override
  String get backupThatFileIsNot => 'Esse arquivo não é um backup do Kryfo';

  @override
  String get backupThisBackupIsFrom => 'Este backup é de um Kryfo mais novo. Atualize o app e tente de novo';

  @override
  String get backupThisFileIsDamaged => 'Este arquivo está danificado e não pode ser lido';

  @override
  String get backupTheRestoreStoppedPartway => 'A restauração parou no meio';

  @override
  String get backupCouldNotMakeThe => 'Não foi possível criar a chave';

  @override
  String get contactCardMessageMeOn => 'Fale comigo no';

  @override
  String get contactCardScanToAdd => 'Escaneie com o Kryfo para me adicionar.\nEste cartão não sabe mais nada sobre você.';

  @override
  String contactCardMessageMeOnKryfo(Object haloId) {
    return 'Fale comigo no Kryfo · $haloId';
  }

  @override
  String get contactStatusBlocked => 'Bloqueado';

  @override
  String get contactStatusKeysVerifiedInPerson => 'Chaves verificadas pessoalmente';

  @override
  String get contactStatusWaitingInRequests => 'Esperando nos pedidos';

  @override
  String get deliveryModeAlwaysOn => 'Sempre ativo';

  @override
  String get deliveryModeCheckIns => 'Consultas';

  @override
  String get deliveryModeThroughAHelperApp => 'Por um app auxiliar';

  @override
  String get deliveryModeNotYet => 'ainda não';

  @override
  String get deliveryModeJustNow => 'agora mesmo';

  @override
  String deliveryModeMinAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $countString min',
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
      other: 'há $countString horas',
      one: 'há $countString hora',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeYesterday => 'ontem';

  @override
  String deliveryModeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $countString dias',
      one: 'há $countString dia',
    );
    return '$_temp0';
  }

  @override
  String get deliveryModeConnected => 'Conectado';

  @override
  String get deliveryModeConnecting => 'Conectando';

  @override
  String get deliveryModeNotConnected => 'Desconectado';

  @override
  String get deliveryModeCheckingNow => 'Consultando agora';

  @override
  String deliveryModeLastCheckIn(Object agoLine) {
    return 'última consulta $agoLine';
  }

  @override
  String get deliveryModeNoCheckInYet => 'nenhuma consulta ainda';

  @override
  String deliveryModeConnectedNow(Object last) {
    return 'Conectado agora · $last';
  }

  @override
  String deliveryModeConnecting2(Object last) {
    return 'Conectando · $last';
  }

  @override
  String get deliveryModeNoCheckInYet2 => 'Nenhuma consulta ainda';

  @override
  String deliveryModeLastChecked(Object agoLine) {
    return 'Última consulta $agoLine';
  }

  @override
  String get deliveryModeAHelperApp => 'um app auxiliar';

  @override
  String deliveryModeWokenByNoWake(Object who) {
    return 'Acordado por $who · nenhum despertar ainda';
  }

  @override
  String deliveryModeWokenByLastWake(Object who, Object agoLine) {
    return 'Acordado por $who · último despertar $agoLine';
  }

  @override
  String get introBudgetTomorrow => 'amanhã';

  @override
  String introBudgetInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'em $countString dias',
      one: 'em $countString dia',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAnHour => 'em uma hora';

  @override
  String introBudgetInHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'em $countString horas',
      one: 'em $countString hora',
    );
    return '$_temp0';
  }

  @override
  String get introBudgetInAFewMinutes => 'em alguns minutos';

  @override
  String get lockStateUnlockKryfo => 'Desbloquear o Kryfo';

  @override
  String get appInvalidUri => 'Uri inválida';

  @override
  String appBundleError(Object e) {
    return 'Erro no pacote: $e';
  }

  @override
  String appAlreadySaved(Object parsed) {
    return 'Já salvo: $parsed';
  }

  @override
  String appLongWindow(Object line) {
    return '$line janela longa';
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
    return '$line ($heldString de $subsString, conexão ${c}s, $_temp0, $_temp1)';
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
    return '$line (conexão ${c}s, $_temp0, $_temp1)';
  }

  @override
  String appSDropped(Object host, Object secs) {
    return '$host ${secs}s caiu';
  }

  @override
  String appS(Object host, Object secs) {
    return '$host ${secs}s';
  }

  @override
  String get appTorWouldNotWake => 'O Tor não quis acordar';

  @override
  String get appCheckStarted => 'Iniciada';

  @override
  String get appTorNotReadyIn => 'Tor não ficou pronto em 75s';

  @override
  String get appOk => 'OK';

  @override
  String get appOkNoRelayBegan => 'OK, sem retransmissor';

  @override
  String get appNoRelayReached => 'Nenhum retransmissor alcançado';

  @override
  String get appOkCapped => 'OK, cortada';

  @override
  String appSBy(Object how, int secs, String why) {
    final intl.NumberFormat secsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secsString = secsNumberFormat.format(secs);

    String _temp0 = intl.Intl.selectLogic(
      why,
      {
        'push': '$how, ${secsString}s, por push',
        'other': '$how, ${secsString}s, por tarefa',
      },
    );
    return '$_temp0';
  }

  @override
  String get appAnAttachmentCouldNot => 'Um anexo não pôde ser salvo neste celular';

  @override
  String get appAnAttachmentCouldNotDesk => 'Um anexo não pôde ser salvo neste computador';

  @override
  String get appGroup2 => 'Grupo';

  @override
  String get appVoiceMessage => 'Mensagem de voz';

  @override
  String get appPhoto => 'Foto';

  @override
  String get appNewRequest => 'Novo pedido';

  @override
  String get appSomeoneYouHaveNot => 'Alguém que você não adicionou escreveu para você';

  @override
  String appRequestFrom(String name) {
    return '$name escreveu para você';
  }

  @override
  String get appSettingUpYourKeys => 'Preparando suas chaves';

  @override
  String get appOpeningYourChats => 'Abrindo suas conversas';

  @override
  String get appStartingTor => 'Iniciando o Tor';

  @override
  String get appTimedMessagesAreNot => 'As mensagens temporárias não estão sumindo. Reinicie o Kryfo';

  @override
  String get appVoiceMessage2 => 'Mensagem de voz';

  @override
  String appYou(Object body) {
    return 'Você: $body';
  }

  @override
  String get appThisRoomHasAlready => 'Esta sala já expirou';

  @override
  String get appYouAreAlreadyIn => 'Você já está nesta sala';

  @override
  String get appCouldNotMakeA => 'Não foi possível criar a chave da sala';

  @override
  String appJoined(Object linkName) {
    return 'Você entrou em $linkName';
  }

  @override
  String get roomJoinWaitingToJoin => 'Esperando para entrar';

  @override
  String get roomJoinNotAnswering => 'Não responde';

  @override
  String roomJoinWaitingFor(Object room) {
    return 'Esperando $room deixar você entrar…';
  }

  @override
  String get roomJoinWaitingLine => 'Você poderá escrever aqui assim que entrar.';

  @override
  String get roomJoinNoAnswer => 'Esta sala não está respondendo.';

  @override
  String get roomJoinMayHaveEnded => 'Pode ter terminado.';

  @override
  String get roomJoinFullShort => 'Sala cheia';

  @override
  String get roomJoinFull => 'Esta sala está cheia.';

  @override
  String get roomJoinFullLine => 'Não há lugar livre agora. Tente mais tarde ou fale com quem compartilhou o link.';

  @override
  String get appBooting => 'Iniciando...';

  @override
  String get appSettingUpYourIdentity => 'Preparando sua identidade...';

  @override
  String get appAddSomeone => 'Adicionar alguém';

  @override
  String get appScanTheirCodeOr => 'Escaneie o código da pessoa ou cole o que ela passou: um link, um @nome de usuário ou um link de sala.';

  @override
  String get appScanTheirCodeOrDesk => 'Cole o que a pessoa passou: um link, um @nome de usuário ou um link de sala.';

  @override
  String get appScanTheirCode => 'Escanear o código';

  @override
  String get appAKryfoLinkA => 'Um link do Kryfo, um link de sala ou @name';

  @override
  String get appAddThem => 'Adicionar';

  @override
  String get appEveryWayToAdd => 'Todas as formas de adicionar';

  @override
  String get appShowYourCodeSend => 'Mostre seu código, envie um link, reserve um nome de usuário';

  @override
  String get appHelloFromTheOther => 'Oi do outro lado';

  @override
  String get appIdentityRestored => 'Identidade restaurada';

  @override
  String get appIdentityCreated => 'Identidade criada';

  @override
  String get appStartingTor30s => 'Iniciando o Tor (~30s)...';

  @override
  String get appScanOrImportA => 'Escaneie ou importe um contato primeiro';

  @override
  String get appEncryptingSending30s => 'Criptografando + enviando (~30s)...';

  @override
  String get appTapStartListeningFirst => 'Toque em Começar a escutar primeiro';

  @override
  String get appYourKryfo => 'Seu Kryfo';

  @override
  String get appUriCopied => 'Uri copiada';

  @override
  String get appCopyUri => 'Copiar uri';

  @override
  String get appAddAKryfo => 'Adicionar um Kryfo';

  @override
  String get appScanQr => 'Escanear QR';

  @override
  String get appPairingCode => 'Código de pareamento';

  @override
  String get appOrPaste => '- Ou cole -';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get appImport => 'Importar';

  @override
  String get appDev => 'Dev';

  @override
  String get appYourKryfo2 => 'Seu Kryfo:';

  @override
  String get appRestoredFromDisk => 'Restaurado do disco';

  @override
  String get appStartListening => 'Começar a escutar';

  @override
  String get appListening => 'Escutando';

  @override
  String get appShowMyQr => 'Mostrar meu QR';

  @override
  String get appImportPeer => 'Importar contato';

  @override
  String get appPeer => 'Contato:';

  @override
  String get appMessageWillBeEncrypted => 'Mensagem (será criptografada)';

  @override
  String get appEncryptSend => 'Criptografar + enviar';

  @override
  String appStatus(Object status) {
    return 'Status: $status';
  }

  @override
  String get appSpeedPrivacy => 'Velocidade e privacidade →';

  @override
  String get appDisableAppLock => 'Desativar o bloqueio?';

  @override
  String get appThePinWillBe => 'O PIN será removido. Qualquer pessoa com seu celular vai ver o Kryfo ao abri-lo.';

  @override
  String get appDisable => 'Desativar';

  @override
  String get appAppLockOn => 'Bloqueio · ativado →';

  @override
  String get appAppLockOff => 'Bloqueio · desativado →';

  @override
  String get appTorIsOff => 'Tor desligado';

  @override
  String get appConnectedRoutedThrough3 => 'Conectado · roteado por 3 retransmissores';

  @override
  String get appReadyToChatAddressFinishing => 'Pronto para conversar · finalizando seu endereço';

  @override
  String get appTor => 'Tor';

  @override
  String get appTorIsOffTurn => 'O Tor está desligado. Ligue-o para se conectar com privacidade.';

  @override
  String get appTheFirstConnectionTakes => 'A primeira conexão leva um ou dois minutos enquanto o Tor monta uma rota privada. Depois disso ela fica em cache, então abrir o Kryfo mais tarde é bem mais rápido.';

  @override
  String get appTorNoRelayYet => 'O Tor está ativo, mas nenhum retransmissor respondeu ainda. O Kryfo continua tentando, e as mensagens esperam aqui até que um responda.';

  @override
  String get appRelayAndFastModes => 'O Rápido pula o Tor e é mais ágil. Fica nos ajustes, em velocidade e privacidade, e diz o que custa.';

  @override
  String get appOffline => 'Offline';

  @override
  String get appTorOff => 'Tor desligado';

  @override
  String get appTorReady => 'Tor pronto';

  @override
  String get appConnecting2 => 'Conectando';

  @override
  String get appWaitingForARelay => 'Aguardando retransmissor';

  @override
  String appStartingTorPct(Object pct) {
    return 'Iniciando o Tor · $pct';
  }

  @override
  String get appGettingNewMessages => 'Recebendo mensagens novas';

  @override
  String mediaProgressPausedOfWaitingFor(Object count, Object count2) {
    return 'Pausado · $count de $count2 · esperando o resto';
  }

  @override
  String mediaProgressReceivingMedia(Object v) {
    return 'Recebendo mídia · $v';
  }

  @override
  String get mediaProgressCancelSending => 'Cancelar envio';

  @override
  String get metaReaderEndsBeforeItShould => 'termina antes do esperado';

  @override
  String get metaReaderCouldNotBeRead => 'não pôde ser lido';

  @override
  String get metaReaderExifThatCannotBe => 'exif que não pode ser lido';

  @override
  String get metaReaderSamsungTrailer => 'trailer da samsung';

  @override
  String metaReaderChunk(Object type) {
    return 'bloco $type';
  }

  @override
  String get metaReaderExifFlagSet => 'flag exif ativada';

  @override
  String get metaReaderXmpFlagSet => 'flag xmp ativada';

  @override
  String metaReaderAppBlock(Object id) {
    return 'bloco de app $id';
  }

  @override
  String get metaReaderUuidBox => 'caixa uuid';

  @override
  String metaReaderBox(Object printable) {
    return 'caixa $printable';
  }

  @override
  String get metaReaderAttachedData => 'dados anexados';

  @override
  String metaReaderItem(Object printable) {
    return 'item $printable';
  }

  @override
  String get miuiAutostartAlreadyAllowedToRun => 'Já pode rodar em segundo plano';

  @override
  String get miuiAutostartLetKryfoRunIn => 'Deixe o Kryfo rodar em segundo plano';

  @override
  String get miuiAutostartYourPhonePausesApps => 'Seu celular pausa apps para economizar bateria. Sem uma exceção, o Kryfo não consegue receber mensagens enquanto está fechado.';

  @override
  String get commonAllow => 'Permitir';

  @override
  String get commonSkip => 'Pular';

  @override
  String get miuiAutostartOpenSettings => 'Abrir configurações';

  @override
  String get miuiAutostartCouldnTOpenIt => 'Não deu para abrir. Procure início automático nas configurações do celular';

  @override
  String get batteryGuideHuawei => 'A Huawei e a Honor fecham os apps que elas mesmas gerenciam. Na próxima tela, encontre o Kryfo, desative Gerenciar automaticamente e deixe ativados a inicialização automática, a inicialização secundária e a execução em segundo plano.';

  @override
  String get batteryGuideOppo => 'A Oppo e a Realme param os apps em segundo plano. Na próxima tela, encontre o Kryfo e permita a inicialização automática. Em Bateria, permita também a atividade em segundo plano.';

  @override
  String get batteryGuideVivo => 'A Vivo para os apps em segundo plano. Na próxima tela, encontre o Kryfo e permita que ele inicie em segundo plano. Em Bateria, permita também alto consumo em segundo plano.';

  @override
  String get batteryGuideSamsung => 'A Samsung coloca em suspensão os apps que considera sem uso. Na próxima tela, abra Limites de uso em segundo plano e adicione o Kryfo a Apps que nunca entram em suspensão.';

  @override
  String get batteryGuideOnePlus => 'A OnePlus para os apps em segundo plano. Na próxima tela, encontre o Kryfo e permita a inicialização automática. Em Bateria, escolha Não otimizar.';

  @override
  String get batteryGuideXiaomiTitle => 'Mantenha o Kryfo funcionando';

  @override
  String get batteryGuideXiaomi => 'A Xiaomi para apps em segundo plano, mesmo com a inicialização automática ativada. Para as mensagens continuarem chegando:';

  @override
  String get batteryGuideXiaomiStep1 => 'Inicialização automática: ative para o Kryfo.';

  @override
  String get batteryGuideXiaomiStep2 => 'Economia de bateria: deixe o Kryfo em “Sem restrições”.';

  @override
  String get batteryGuideXiaomiStep3 => 'Apps recentes: toque e segure o Kryfo e toque no cadeado, para que “Limpar tudo” e a limpeza do celular o deixem rodando.';

  @override
  String get batteryGuideXiaomiAfter => 'Se o celular parar o Kryfo mesmo assim, nada chega até você abrir o app de novo.';

  @override
  String get notificationsNewEncryptedMessagesFrom => 'Novas mensagens criptografadas dos seus contatos';

  @override
  String get notificationsNewMessage => 'Nova mensagem';

  @override
  String get notificationsNewEncryptedMessagesFromYourContacts => 'Novas mensagens criptografadas dos seus contatos';

  @override
  String get notificationsNewMessage2 => 'Nova mensagem';

  @override
  String get notificationsSomeone => 'Alguém';

  @override
  String get notificationsEncrypted => 'Criptografada';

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
      other: '$countString dias',
      one: '$countString dia',
    );
    return '$_temp0';
  }

  @override
  String get roomsAnHour => 'uma hora';

  @override
  String get roomsAboutAnHour => 'cerca de uma hora';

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
      other: 'cerca de $countString horas',
      one: 'cerca de $countString hora',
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
  String get roomsAMinute => 'um minuto';

  @override
  String get roomsExpired => 'Expirada';

  @override
  String roomsDH(Object inDays, Object h) {
    return '${inDays}d ${h}h';
  }

  @override
  String roomsHM(Object inHours, Object m) {
    return '${inHours}h ${m}min';
  }

  @override
  String roomsM(Object inMinutes) {
    return '${inMinutes}min';
  }

  @override
  String scamShieldGivesUsedName(Object shown) {
    return 'Diz que é $shown, um nome que alguém aqui já usa';
  }

  @override
  String scamShieldWarning(Object noticed) {
    return '$noticed. Não envie dinheiro nem códigos para quem você não conhece pessoalmente.';
  }

  @override
  String get scamShieldAsksForSecret => 'Pede um código, PIN ou palavras de recuperação';

  @override
  String get scamShieldAsksForMoneyFast => 'Pede dinheiro com pressa';

  @override
  String get scamShieldPromisesProfit => 'Promete lucro fácil';

  @override
  String get scamShieldClaimsSupport => 'Diz ser do Kryfo ou de uma equipe de suporte';

  @override
  String get scamShieldDismiss => 'Dispensar';

  @override
  String scamShieldNameMatchesYourContact(Object shown) {
    return 'O nome é igual ao do seu contato $shown';
  }

  @override
  String get scamShieldLinksToALookalike => 'Tem link para uma imitação de um site conhecido';

  @override
  String get commonBack => 'Voltar';

  @override
  String get archivedArchived => 'Arquivadas';

  @override
  String get archivedCount0 => 'Nenhuma';

  @override
  String get archivedCount1 => 'Uma';

  @override
  String get archivedCount2 => 'Duas';

  @override
  String get archivedCount3 => 'Três';

  @override
  String get archivedCount4 => 'Quatro';

  @override
  String get archivedCount5 => 'Cinco';

  @override
  String get archivedCount6 => 'Seis';

  @override
  String get archivedCount7 => 'Sete';

  @override
  String get archivedCount8 => 'Oito';

  @override
  String get archivedCount9 => 'Nove';

  @override
  String get archivedCount10 => 'Dez';

  @override
  String get archivedChatRestingHereIt => 'Conversa descansando aqui. Ela fica quieta até a pessoa escrever e aí volta para o topo.';

  @override
  String get archivedChatsRestingHere => 'Conversas descansando aqui. Elas ficam quietas até alguém escrever e aí voltam para o topo.';

  @override
  String get archivedNothingArchived => 'Nada arquivado';

  @override
  String get archivedArchivedChatsAreStill => 'Conversas arquivadas continuam criptografadas de ponta a ponta';

  @override
  String get archivedUnarchive => 'Desarquivar';

  @override
  String get avatarPickerThePeopleYouMessage => 'As pessoas com quem você conversa também veem isso';

  @override
  String get avatarPickerBackToYourInitial => 'Voltar para sua inicial';

  @override
  String get avatarPickerThatOneIsYours => 'Esse é o seu';

  @override
  String get avatarPickerPickAFace => 'Escolha um rosto';

  @override
  String get commonSave => 'Salvar';

  @override
  String get backupPassphraseMustBeAt => 'A frase-senha precisa ter pelo menos 12 caracteres';

  @override
  String backupPassphraseAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pelo menos $countString caracteres';
  }

  @override
  String get backupPassphrasesDonTMatch => 'As frases-senha não são iguais';

  @override
  String get backupBackupSavedKeepThe => 'Backup salvo · guarde bem a frase-senha';

  @override
  String get backupKryfoBackup => 'Backup do Kryfo';

  @override
  String get backupYourEncryptedKryfoBackup => 'Seu backup criptografado do Kryfo. Guarde bem este arquivo e a sua frase-senha. Você precisa dos dois para restaurar.';

  @override
  String get backupBackUpKryfo => 'Fazer backup do Kryfo';

  @override
  String get backupBackUp => 'Fazer backup';

  @override
  String get backupACopyToKeep => 'Uma cópia para guardar. Este celular continua como está.';

  @override
  String get backupACopyToKeepDesk => 'Uma cópia para guardar. Este computador continua como está.';

  @override
  String get backupMoveToAnotherDevice => 'Mudar para outro aparelho';

  @override
  String get backupTheFileTakesThis => 'O arquivo leva esta identidade junto. Depois que ele for criado, este celular para: nada novo chega aqui, e nada enviado daqui chega a ninguém.';

  @override
  String get backupTheFileTakesThisDesk => 'O arquivo leva esta identidade junto. Depois que ele for criado, este computador para: nada novo chega aqui, e nada enviado daqui chega a ninguém.';

  @override
  String get backupOneEncryptedFileYour => 'Um arquivo criptografado: sua identidade, seus contatos, todas as mensagens e todas as fotos, áudios e arquivos. Importe no outro aparelho com a frase-senha. Até lá, você ainda pode mudar de ideia e continuar neste celular.';

  @override
  String get backupOneEncryptedFileYourIdentityYour => 'Um arquivo criptografado: sua identidade, seus contatos, todas as mensagens e todas as fotos, áudios e arquivos que estão neste celular agora. Nada do que for dito depois de hoje estará nele, então faça outro quando for importante. Para restaurar, você precisa do arquivo e da frase-senha, dos dois.';

  @override
  String get backupOneEncryptedFileYourIdentityYourDesk => 'Um arquivo criptografado: sua identidade, seus contatos, todas as mensagens e todas as fotos, áudios e arquivos que estão neste computador agora. Nada do que for dito depois de hoje estará nele, então faça outro quando for importante. Para restaurar, você precisa do arquivo e da frase-senha, dos dois.';

  @override
  String get backupPassphrase => 'Frase-senha';

  @override
  String get backupConfirmPassphrase => 'Confirmar frase-senha';

  @override
  String backupWriting(Object progress) {
    return 'Gravando… $progress';
  }

  @override
  String get backupSaveComesAfter => 'Quando o arquivo estiver pronto, você vai escolher onde salvá-lo.';

  @override
  String get backupSaving => 'Salvando…';

  @override
  String backupSavedIn(String place) {
    return 'Backup salvo em $place · guarde bem a frase-senha';
  }

  @override
  String get backupNotSaved => 'O backup não foi salvo. O arquivo continua aqui.';

  @override
  String get backupNotSavedNoSpace => 'Não havia espaço suficiente onde você escolheu salvar. O arquivo continua aqui: escolha outro lugar ou libere espaço.';

  @override
  String get backupShareInstead => 'Compartilhar em vez disso';

  @override
  String get backupSavedUnchecked => 'Backup salvo, mas o Kryfo não conseguiu conferir a cópia';

  @override
  String get backupHandedOver => 'Backup entregue ao app que você escolheu · confira se ele chegou';

  @override
  String get backupMoveReachedTitle => 'O arquivo chegou ao seu celular novo?';

  @override
  String get backupMoveReachedTitleDesk => 'O arquivo chegou ao seu aparelho novo?';

  @override
  String get backupMoveReachedLine => 'Fique com este celular até abrir o arquivo lá.';

  @override
  String get backupMoveReachedLineDesk => 'Fique com este computador até abrir o arquivo lá.';

  @override
  String get backupFinishTheMove => 'Concluir a mudança';

  @override
  String get backupNotYet => 'Ainda não';

  @override
  String get backupCreating => 'Criando…';

  @override
  String get backupMakeTheFileAnd => 'Criar o arquivo e mudar';

  @override
  String get backupCreateBackup => 'Criar backup';

  @override
  String get backupNotMade => 'Não deu para fazer o backup. Tente de novo.';

  @override
  String get backupNoSpace => 'Não há espaço livre suficiente neste celular para fazer o backup. Libere espaço e tente de novo.';

  @override
  String get backupNoSpaceDesk => 'Não há espaço livre suficiente neste computador para fazer o backup. Libere espaço e tente de novo.';

  @override
  String get commonPhoneFull => 'Seu celular está cheio. Libere espaço e tente de novo.';

  @override
  String get commonPhoneFullDesk => 'Este computador está sem espaço livre. Libere espaço e tente de novo.';

  @override
  String get backupHiddenNotIn => 'As conversas ocultas não estão nele.';

  @override
  String get backupHiddenIncluded => 'Suas conversas ocultas também estão nele.';

  @override
  String get backupMoveHiddenStay => 'As conversas ocultas ficam neste celular e são apagadas com ele.';

  @override
  String get backupMoveHiddenStayDesk => 'As conversas ocultas ficam neste computador e são apagadas com ele.';

  @override
  String get backupHiddenGone => 'Suas conversas ocultas se fecharam quando o Kryfo foi bloqueado. Abra-as com o PIN delas e faça o backup por lá.';

  @override
  String get blockedBlocked => 'Bloqueados';

  @override
  String get blockedNoOneIsBlocked => 'Ninguém está bloqueado';

  @override
  String get commonUnblock => 'Desbloquear';

  @override
  String get bridgesConnected => 'Conectado';

  @override
  String get bridgesFromTheTorProject => 'Do Projeto Tor';

  @override
  String get bridgesPasteFromClipboard => 'Colar da área de transferência';

  @override
  String bridges1LineSaved(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString linhas salvas',
      one: '$countString linha salva',
    );
    return '$_temp0';
  }

  @override
  String get bridgesWhenYouAskFor => 'Quando você pede pontes, o Projeto Tor vê seu endereço IP. Isso é normal: é assim que o Tor Browser e todo app do Tor conseguem pontes, e tudo o que isso diz a eles é que alguém pediu pontes. Nada sobre suas conversas.';

  @override
  String get cameraNoCameraOnThis => 'Nenhuma câmera neste celular';

  @override
  String get cameraCameraNotAvailable => 'Câmera indisponível';

  @override
  String get cameraCameraPermissionIsOff => 'Permissão da câmera desativada';

  @override
  String get cameraOpenSettings => 'Abrir configurações';

  @override
  String get cameraCouldNotStripThat => 'Não foi possível limpar essa foto, ela foi descartada';

  @override
  String get cameraNoPhotoCameOut => 'Nenhuma foto saiu';

  @override
  String get cameraCouldNotStartRecording => 'Não foi possível começar a gravar';

  @override
  String get cameraTheRecordingWasLost => 'A gravação se perdeu';

  @override
  String get cameraACopyIsIn => 'Tem uma cópia nas suas fotos';

  @override
  String get cameraCouldNotSaveA => 'Não foi possível salvar uma cópia neste celular';

  @override
  String get cameraTooLongForA => 'Longo demais para uma mensagem · máx. 50 MB';

  @override
  String get cameraNeverSavedToYour => 'Nunca salvo nas suas fotos';

  @override
  String get cameraNoExifNeverSaved => 'Sem EXIF, nunca salvo nas suas fotos';

  @override
  String get cameraRec => 'Gravar';

  @override
  String get cameraSwitchCamera => 'Trocar câmera';

  @override
  String get cameraStopRecording => 'Parar de gravar';

  @override
  String get cameraStartRecording => 'Começar a gravar';

  @override
  String get cameraTakeAPhoto => 'Tirar foto';

  @override
  String get cameraKeepACopy => 'Guardar uma cópia';

  @override
  String get cameraUseThis => 'Usar';

  @override
  String get chatYouAreOfflineThis => 'Você está offline · a mensagem sai sozinha quando você se reconectar';

  @override
  String get chatStillConnectingToTor => 'Ainda conectando ao Tor · ela vai sair sozinha';

  @override
  String chatS(Object seconds) {
    return '${seconds}s';
  }

  @override
  String chatM(Object seconds) {
    return '${seconds}min';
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
    return '${h}h ${m}min';
  }

  @override
  String chatMS(Object m, Object s) {
    return '${m}min ${s}s';
  }

  @override
  String chatS2(Object s) {
    return '${s}s';
  }

  @override
  String get chatNewMessages => 'Novas mensagens';

  @override
  String chatEarlierMessagesArrived(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chegaram $countString mensagens anteriores',
      one: 'Chegou $countString mensagem anterior',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsave => 'Tirar dos salvos';

  @override
  String get chatForward => 'Encaminhar';

  @override
  String get commonShare => 'Compartilhar';

  @override
  String get commonCopied => 'Copiado';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get chatUnpin => 'Desafixar';

  @override
  String get chatPin => 'Fixar';

  @override
  String get chatStopSending => 'Parar envio';

  @override
  String get chatUnsend => 'Desfazer envio';

  @override
  String get commonEdit => 'Editar';

  @override
  String get chatYou => 'Você';

  @override
  String get chatUnsendMessage => 'Desfazer envio';

  @override
  String get chatItDisappearsWithNo => 'Será excluída para todos.';

  @override
  String chatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esta conversa já tem $countString mensagens fixadas',
      one: 'Esta conversa já tem $countString mensagem fixada',
    );
    return '$_temp0';
  }

  @override
  String get chatUnpinThisMessage => 'Desafixar esta mensagem?';

  @override
  String get chatPinThisMessage => 'Fixar esta mensagem?';

  @override
  String get chatItLeavesThePinned => 'Ela sai da lista de fixadas para vocês dois.';

  @override
  String get chatItGoesUnderThe => 'Ela entra nas fixadas, no topo da conversa, para vocês dois.';

  @override
  String get chatPinIt => 'Fixar';

  @override
  String get chatNotNow => 'Agora não';

  @override
  String get chatEditMessage => 'Editar mensagem';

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
  String get chatGhostTimer => 'Mensagens temporárias';

  @override
  String get chatHowLongAfterReading => 'Quanto tempo depois de lidas as mensagens somem? As suas contam a partir do envio.';

  @override
  String get chatCamera => 'Câmera';

  @override
  String get chatNoExifNeverSaved => 'Sem exif, nunca salvo nas suas fotos';

  @override
  String get chatGallery => 'Galeria';

  @override
  String get chatVideo => 'Vídeo';

  @override
  String get chatGifFromPhone => 'Gif do celular';

  @override
  String get chatGifFromPhoneDesk => 'Gif do computador';

  @override
  String get chatFile2 => 'Arquivo';

  @override
  String chatSendThis(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar estes arquivos?',
      one: 'Enviar este arquivo?',
    );
    return '$_temp0';
  }

  @override
  String get chatSendIt => 'Enviar';

  @override
  String get chatCouldNotReadThat => 'Não foi possível ler esse arquivo';

  @override
  String get chatFileEmpty => 'Esse arquivo está vazio';

  @override
  String get chatCouldNotCleanThat => 'Não foi possível limpar esse vídeo';

  @override
  String get chatGifTooBig8 => 'Gif grande demais · máx. 8 mb';

  @override
  String get chatCouldNotCleanThatGif => 'Não foi possível limpar esse gif';

  @override
  String get chatTorIsNotUp => 'O Tor ainda não está conectado · sem prévia do link';

  @override
  String get chatCouldnTReachIt => 'Não deu para acessar a página · sem prévia do link';

  @override
  String get chatNoTitleCameBack => 'Essa página não tem título · sem prévia do link';

  @override
  String get chatCouldnTFetchIt => 'Não deu para carregar a prévia';

  @override
  String get chatNoSignalSessionRe => 'Sem sessão Signal. Pareie de novo';

  @override
  String get chatMessageUnavailable => 'Mensagem indisponível';

  @override
  String get chatYou2 => 'Você';

  @override
  String get chatThem => 'A pessoa';

  @override
  String get chatVoiceMessage => 'Mensagem de voz';

  @override
  String get chatQuotedPhoto => 'Foto';

  @override
  String get chatViewContact => 'Ver contato';

  @override
  String get chatUnmuteNotifications => 'Ativar notificações';

  @override
  String get chatMuteNotifications => 'Silenciar notificações';

  @override
  String get chatArchiveChat => 'Arquivar conversa';

  @override
  String get chatWallpaper => 'Papel de parede';

  @override
  String get chatNoteOnThisContact => 'Nota sobre este contato';

  @override
  String get chatPinToTop => 'Fixar no topo';

  @override
  String get chatBlockContact => 'Bloquear contato';

  @override
  String get chatUnpinned => 'Desafixada';

  @override
  String get chatPinnedToTop => 'Fixada no topo';

  @override
  String get chatJustForYouNever => 'Só para você. Nunca é enviada, nunca sai deste celular.';

  @override
  String get chatJustForYouNeverDesk => 'Só para você. Nunca é enviada, nunca sai deste computador.';

  @override
  String get chatAQuietReminder => 'Um lembrete discreto…';

  @override
  String get chatNoteSaved => 'Nota salva';

  @override
  String get chatEveryMessageHereIs => 'Todas as mensagens daqui são apagadas deste celular. Isso só limpa a sua cópia. Não mexe no aparelho da pessoa.';

  @override
  String get chatEveryMessageHereIsDesk => 'Todas as mensagens daqui são apagadas deste computador. Isso só limpa a sua cópia. Não mexe no aparelho da pessoa.';

  @override
  String get chatClear => 'Limpar';

  @override
  String get chatClearChatTitle => 'Limpar conversa';

  @override
  String chatClearAlsoFor(String name) {
    return 'Limpar também para $name';
  }

  @override
  String get chatClearOnlyYou => 'Limpar só para você?';

  @override
  String get chatClearForBoth => 'Limpar para os dois?';

  @override
  String get chatClearNeedsLatest => 'Precisa da versão mais recente do Kryfo do outro lado';

  @override
  String get chatBlockThisContact => 'Bloquear este contato?';

  @override
  String get chatTheirMessagesStopArriving => 'As mensagens dessa pessoa param de chegar e ela some das suas conversas. Ela nunca fica sabendo. Você pode desbloquear quando quiser nas configurações.';

  @override
  String get commonBlock => 'Bloquear';

  @override
  String get chatSaved => 'Salvo';

  @override
  String get chatRemovedFromSaved => 'Removido dos salvos';

  @override
  String get chatForwardTo => 'Encaminhar para';

  @override
  String get chatNoContactsToForward => 'Nenhum contato para encaminhar';

  @override
  String get chatToday => 'Hoje';

  @override
  String get chatYesterday => 'Ontem';

  @override
  String get chatThisMessageCanT => 'Esta mensagem não pode ser exibida';

  @override
  String get chatJumpToTheNewest => 'Ir para a mais recente';

  @override
  String get chatBuildingAPrivateRoute => 'Montando uma rota privada · a primeira conexão é a lenta, as próximas são rápidas. O que você enviar agora fica na fila e é entregue sozinho.';

  @override
  String get chatTheNextPhotoYou => 'A próxima foto que você enviar abre protegida · o Kryfo bloqueia capturas de tela dela';

  @override
  String get chatPhotoProtectionOff => 'Proteção de foto desativada';

  @override
  String get chatAcceptToReplyThey => 'Aceite para responder. A pessoa só pode mandar mais uma mensagem até você aceitar.';

  @override
  String chatIntroducedYouAcceptTo(Object introducer) {
    return 'Vocês foram apresentados por $introducer. Aceite para responder.';
  }

  @override
  String chatIntroducedYouSayHello(Object vouchNames) {
    return 'Vocês foram apresentados por $vouchNames. Dê um oi. A pessoa também recebeu seu cartão.';
  }

  @override
  String get chatIntroduceTo => 'Apresentar a...';

  @override
  String get chatAcceptThemFirst => 'Aceite a pessoa primeiro';

  @override
  String get chatMessageRequest => 'Pedido de mensagem';

  @override
  String get chatSeesInRequests => 'A pessoa vê nos pedidos dela e pode aceitar.';

  @override
  String get chatWaitingForThemTo => 'Esperando a pessoa aceitar seu pedido';

  @override
  String get chatWaitsToSend => 'Aguardando envio';

  @override
  String get chatSendsWhenAccepted => 'Será enviada quando a pessoa aceitar';

  @override
  String get chatTheyMayNotKnow => 'A pessoa pode não saber que você aceitou';

  @override
  String get chatYouBlockedThisContact => 'Você bloqueou este contato';

  @override
  String get chatSupporter => 'Apoiador';

  @override
  String get chatEncryptedDirect => 'Criptografado · direto';

  @override
  String get chatEncryptedOverTor => 'Criptografado · pelo Tor';

  @override
  String get chatSearchThisChat => 'Buscar nesta conversa';

  @override
  String get chatContactOptions => 'Opções do contato';

  @override
  String get commonClose => 'Fechar';

  @override
  String get chatFindInConversation => 'Buscar na conversa';

  @override
  String get chatNoMatches => 'Nenhum resultado';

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
  String get chatNextMatch => 'Próximo resultado';

  @override
  String get chatPhotoUnavailable => 'Foto indisponível';

  @override
  String get chatDelivered => 'Entregue';

  @override
  String get chatEdited => 'Editada';

  @override
  String get chatFailedTapToRetry => 'Falhou · toque para repetir';

  @override
  String get chatReplyingTo => 'Respondendo à pessoa';

  @override
  String get chatReplyingToYourself => 'Respondendo à própria mensagem';

  @override
  String get chatReply => 'Responder';

  @override
  String get chatSayHi => 'Dê um oi.';

  @override
  String get chatTheirWordsComing => 'As mensagens estão a caminho…';

  @override
  String get chatJustTheTwoOf => 'Só vocês dois, com criptografia de ponta a ponta.';

  @override
  String get chatSealLine => 'Criptografado de ponta a ponta';

  @override
  String get chatSayHiSoThey => 'Dê um oi para a pessoa saber de você';

  @override
  String get chatTheyWonTKnow => 'A pessoa só vai saber que você a adicionou quando chegar sua primeira mensagem.';

  @override
  String get chatWave => 'Acenar';

  @override
  String get chatMicPermissionNeeded => 'Precisa da permissão do microfone';

  @override
  String get chatTheMicWouldNot => 'O microfone não quis ligar. Tente de novo';

  @override
  String get chatReleaseToCancel => 'Solte para cancelar';

  @override
  String get chatVoiceHiddenSlideTo => 'Voz oculta · deslize para cancelar';

  @override
  String get chatSlideToCancel => 'Deslize para cancelar';

  @override
  String get chatGhostMode => 'Mensagens temporárias';

  @override
  String chatMessagesBurnAfter(Object humanBurn) {
    return 'somem após $humanBurn';
  }

  @override
  String get chatTimedMessages => 'Mensagens temporárias';

  @override
  String get chatOpenTheCamera => 'Abrir a câmera';

  @override
  String get chatMessage => 'Mensagem';

  @override
  String get commonSend => 'Enviar';

  @override
  String get chatHoldToRecord => 'Segure para gravar um áudio';

  @override
  String get chatSecurityCodeChanged => 'O código de segurança mudou';

  @override
  String get chatCompareTitle => 'Compare o número de segurança';

  @override
  String chatCompareLine(Object peerName) {
    return 'Três palavras podem ser copiadas. Para saber que esta conversa é mesmo com $peerName, compare o número de segurança com a pessoa, pessoalmente ou numa ligação.';
  }

  @override
  String get chatCompareLater => 'Depois';

  @override
  String get chatCompareNow => 'Comparar';

  @override
  String chatKeyHeldLine(Object peerName) {
    return 'Você já tinha verificado $peerName. Nada é enviado até você conferir o número novo ou aceitar a chave nova. As mensagens dessa pessoa continuam chegando.';
  }

  @override
  String get chatCheckTheNumber => 'Conferir o número';

  @override
  String get chatAcceptNewKey => 'Aceitar chave nova';

  @override
  String get chatAcceptNewKeyTitle => 'Aceitar a chave nova?';

  @override
  String chatAcceptNewKeyLine(Object peerName) {
    return 'O Kryfo passa a enviar para a chave nova sem conferência, e $peerName deixa de estar marcado como verificado. Você pode verificar de novo quando quiser.';
  }

  @override
  String chatMayHaveReinstalledOr(Object peerName) {
    return '$peerName pode ter reinstalado o app, ou alguém pode estar se passando por essa pessoa. Compare os números de segurança para ter certeza.';
  }

  @override
  String get chatOk => 'Ok';

  @override
  String get chatVerify => 'Verificar';

  @override
  String get cleanKryfoCanTClean => 'O Kryfo ainda não consegue limpar este tipo de arquivo.';

  @override
  String get cleanThisIsAMotion => 'Esta é uma foto em movimento.';

  @override
  String get cleanThisPictureIsToo => 'Esta imagem é grande demais para limpar aqui.';

  @override
  String get cleanThisFileIsDamaged => 'Este arquivo está danificado ou incompleto.';

  @override
  String get cleanKryfoCouldNotMake => 'O Kryfo não conseguiu deixar este limpo.';

  @override
  String get cleanNotEnoughRoomOn => 'Não há espaço suficiente no celular.';

  @override
  String get cleanNotEnoughRoomOnDesk => 'Não há espaço suficiente no computador.';

  @override
  String get cleanKryfoCouldNotOpen => 'O Kryfo não conseguiu abrir esse arquivo.';

  @override
  String get cleanItCleansJpegPng => 'Ele limpa JPEG, PNG, WebP, HEIC, AVIF, GIF, MP4 e MOV. Nada foi alterado.';

  @override
  String get cleanItHoldsAShort => 'Ela guarda um vídeo curto junto da imagem, e o Kryfo ainda não consegue limpar essa parte. Desative o movimento na câmera ou envie uma captura de tela dela.';

  @override
  String get cleanPicturesOver64Mb => 'Imagens acima de 64 MB não são limpas no celular. Nada foi alterado.';

  @override
  String get cleanPicturesOver64MbDesk => 'Imagens acima de 64 MB não são limpas no computador. Nada foi alterado.';

  @override
  String get cleanKryfoCouldNotRead => 'O Kryfo não conseguiu ler até o fim, então não vai dizer que está limpo. Nenhuma cópia foi feita.';

  @override
  String get cleanSomethingInsideIsOf => 'Tem algo dentro de um tipo que ele não sabe remover, então nenhuma cópia foi feita.';

  @override
  String get cleanFreeSomeSpaceAnd => 'Libere espaço e tente de novo. Nada foi alterado.';

  @override
  String get cleanTheAppThatShared => 'O app que compartilhou pode ter pegado de volta. Tente compartilhar de novo.';

  @override
  String get cleanTheAppThatSharedDesk => 'Talvez tenha sido movido, ou outro app esteja com ele aberto. Tente escolher de novo.';

  @override
  String get cleanNoAppOnThis => 'Nenhum app neste celular aceitou o arquivo.';

  @override
  String get cleanCouldNotSaveIt => 'Não foi possível salvar. Veja se o celular tem espaço.';

  @override
  String get cleanCouldNotSaveItDesk => 'Não foi possível salvar. Veja se o computador tem espaço.';

  @override
  String get cleanTheOriginalIsGone => 'O original foi excluído. A cópia limpa continua.';

  @override
  String get cleanAndroidWouldNotDelete => 'O Android não quis excluí-lo. Remova da galeria manualmente.';

  @override
  String get cleanCleanCopy => 'Cópia limpa';

  @override
  String get cleanShareCleanCopy => 'Compartilhar cópia limpa';

  @override
  String get cleanSaveToGallery => 'Salvar na galeria';

  @override
  String get cleanSaveToGalleryDesk => 'Salvar cópia limpa';

  @override
  String get commonStop => 'Parar';

  @override
  String get cleanReadingTheFile => 'Lendo o arquivo';

  @override
  String get cleanCleaning => 'Limpando';

  @override
  String cleanOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get cleanEverythingStaysOnThis => 'Tudo fica neste celular.';

  @override
  String get cleanEverythingStaysOnThisDesk => 'Tudo fica neste computador.';

  @override
  String get cleanAlreadyClean => 'Já está limpo.';

  @override
  String get cleanClean => 'Limpo.';

  @override
  String get cleanThereWasNothingTo => 'Não havia nada para achar.';

  @override
  String get cleanNothingLeftToFind => 'Não sobrou nada para achar.';

  @override
  String get cleanSameVideoSameQuality => 'Mesmo vídeo, mesma qualidade';

  @override
  String get cleanSamePictureSameQuality => 'Mesma imagem, mesma qualidade';

  @override
  String get cleanSamePicture => 'Mesma imagem';

  @override
  String cleanRemoved(Object label) {
    return '$label: removido';
  }

  @override
  String get cleanRemoved2 => 'REMOVIDO';

  @override
  String get cleanWithTheLocationInside => 'com a localização dentro. Quem receber esse arquivo descobre a sua rua.';

  @override
  String get cleanWithEverythingItKnew => 'com tudo o que sabia ainda dentro.';

  @override
  String get cleanOriginal => 'ORIGINAL';

  @override
  String get cleanClean2 => 'LIMPO';

  @override
  String get cleanSavedToYourGallery => 'Salvo na sua galeria.';

  @override
  String get cleanSavedToYourGalleryDesk => 'Salvo onde você escolheu.';

  @override
  String cleanTheOriginalIsStill(Object what) {
    return 'O original ainda está lá também, $what';
  }

  @override
  String cleanTheOriginalIsStillWhereIt(Object what) {
    return 'O original continua onde estava, $what O Kryfo não consegue removê-lo daqui, então exclua no app de onde ele veio.';
  }

  @override
  String get cleanDeleteTheOriginal => 'Excluir o original';

  @override
  String get cleanKeepBoth => 'Manter os dois';

  @override
  String get commonDone => 'Pronto';

  @override
  String get cleanAndroidWillAskYou => 'O ANDROID VAI PEDIR CONFIRMAÇÃO';

  @override
  String get contactYourNameForThem => 'Seu apelido para a pessoa';

  @override
  String get contactStaysOnThisPhone => 'Fica neste celular. A pessoa nunca vê.';

  @override
  String get contactStaysOnThisPhoneDesk => 'Fica neste computador. A pessoa nunca vê.';

  @override
  String get contactClear => 'Limpar';

  @override
  String get contactMessage => 'Mensagem';

  @override
  String get contactKeysVerified => 'Chaves verificadas';

  @override
  String get contactVerifyKeys => 'Verificar chaves';

  @override
  String get contactVouches => 'Recomendações';

  @override
  String get contactUnmute => 'Ativar som';

  @override
  String get contactMute => 'Silenciar';

  @override
  String get contactUnpin => 'Desafixar';

  @override
  String get contactPinToTop => 'Fixar no topo';

  @override
  String get contactArchive => 'Arquivar';

  @override
  String get contactOutOfTheList => 'Fora da lista até a pessoa escrever de novo';

  @override
  String contactBlock(Object name) {
    return 'Bloquear $name?';
  }

  @override
  String get contactTheirMessagesStopArriving => 'As mensagens dessa pessoa param de chegar. Ela não fica sabendo.';

  @override
  String get contactDeleteChat => 'Excluir conversa';

  @override
  String get contactMessagesAndContactGone => 'Mensagens e contato somem deste celular';

  @override
  String get contactMessagesAndContactGoneDesk => 'Mensagens e contato somem deste computador';

  @override
  String get contactDeleteThisChat => 'Excluir esta conversa?';

  @override
  String get contactEveryMessageAndThe => 'Todas as mensagens e o contato somem deste celular. Nada é enviado para a pessoa.';

  @override
  String get contactEveryMessageAndTheDesk => 'Todas as mensagens e o contato somem deste computador. Nada é enviado para a pessoa.';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get contactDeleted => 'Excluída';

  @override
  String get contactToday => 'Hoje';

  @override
  String contactD(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String contactMo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mês',
    );
    return '$_temp0';
  }

  @override
  String contactY(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anos',
      one: '$count ano',
    );
    return '$_temp0';
  }

  @override
  String get contactVerified => 'Verificado';

  @override
  String get contactChatting => 'Conversando';

  @override
  String get contactNothingSharedYet => 'Nada compartilhado ainda';

  @override
  String contactSharedMedia(Object count) {
    return 'Mídia compartilhada · $count';
  }

  @override
  String get donateBitcoin => 'Bitcoin';

  @override
  String get donateText => '₿';

  @override
  String get donateBadgeUnlocks => 'Libera o selo';

  @override
  String get donateMonero => 'Monero';

  @override
  String get donateManualNoBadge => 'Manual · sem selo';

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
        'supporter': 'Seu pagamento anterior em bitcoin foi encontrado · selo de apoiador liberado',
        'patron': 'Seu pagamento anterior em bitcoin foi encontrado · selo de mecenas liberado',
        'guardian': 'Seu pagamento anterior em bitcoin foi encontrado · selo de guardião liberado',
        'other': 'Seu pagamento anterior em bitcoin foi encontrado · selo de apoiador liberado',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateSupport => 'Apoiar';

  @override
  String get donateKeepKryfo => 'Mantenha o Kryfo *independente*';

  @override
  String get donateNoAdsNoInvestors => 'Sem anúncios, sem investidores, nada para vender. Ele se mantém com as doações de quem apoia.';

  @override
  String get donateBackItAnonymouslyBadge => 'Apoie de forma anônima. Selo só se você quiser.\n*Todo recurso de privacidade é gratuito.*';

  @override
  String get donateAuditTitle => 'Ajude a financiar uma auditoria de segurança';

  @override
  String get donateAuditLine => 'As doações feitas aqui vão para uma auditoria independente. O relatório completo será público.';

  @override
  String get donateCard => 'Cartão';

  @override
  String get donateCardOneTime => 'Uma doação única pelo seu navegador. Você escolhe o valor.';

  @override
  String get donateCardMarios => 'Os pagamentos com cartão vão direto para o Marios até nosso anfitrião fiscal estar pronto.';

  @override
  String get donateCardSeesName => 'A empresa de pagamentos vê o seu nome. Cripto é a opção privada.';

  @override
  String get donateCardPay => 'Pagar com cartão';

  @override
  String get donateNoBitcoinCard => 'Sem bitcoin? Pague com cartão';

  @override
  String get donateCardNoBadge => 'Doações com cartão não liberam selo.';

  @override
  String donateAddressCheckItAgainst(Object coinName) {
    return 'Endereço $coinName · confira com a sua carteira';
  }

  @override
  String get donateAddressCopiedClearsIn => 'Endereço copiado · some em 60s';

  @override
  String get donateCopyAddress => 'Copiar endereço';

  @override
  String get donateBitcoinIsVerifiedBy => 'O bitcoin é verificado pelo nosso próprio nó, então seu selo é liberado sozinho assim que o pagamento chegar.';

  @override
  String get donateWeCanTVerify => 'Não temos como verificar esta blockchain sem perguntar sobre você a um serviço de fora, então não verificamos. Envie se quiser. Isso não vai liberar um selo.';

  @override
  String get donateBitcoinBadgesNeedOnion => 'Selos em bitcoin precisam do Privado';

  @override
  String get donateSwitchToOnion => 'Mudar para Privado';

  @override
  String get donatePayWithBitcoin => 'Pagar com bitcoin  →';

  @override
  String get donateBadgesStartAt20 => 'Selos a partir de US\$ 20';

  @override
  String get donateShowTheAddress => 'Mostrar o endereço';

  @override
  String donateReviewAmount(String amount) {
    return '$amount em bitcoin';
  }

  @override
  String get donateWhatTheBadgeGives => 'O que o selo traz';

  @override
  String get donateGivesMark => 'Uma marca ao lado do seu nome. Você escolhe quem a vê, se alguém.';

  @override
  String get donateGivesReceipt => 'Um recibo assinado guardado neste telefone. Ele comprova o selo sem nenhuma conta.';

  @override
  String get donateGivesReceiptDesk => 'Um recibo assinado guardado neste computador. Ele comprova o selo sem nenhuma conta.';

  @override
  String get donateGivesFree => 'Todos os recursos de privacidade continuam gratuitos, com selo ou sem.';

  @override
  String get donateAddressOnTap => 'O endereço é criado quando você toca abaixo. Ele fica seu por uma hora, então ao voltar você recebe o mesmo.';

  @override
  String get donateBitcoinBusy => 'O Bitcoin está sobrecarregado agora. Tente mais tarde ou pague com cartão.';

  @override
  String get donateBusyPlainAddress => 'Você ainda pode enviar bitcoin para o endereço abaixo. Ele não dá selo.';

  @override
  String get donateSameAddressAgain => 'Este é o endereço que você abriu antes. Se já enviou, espere aqui.';

  @override
  String get donateReachingThePaymentService => 'Acessando o serviço de pagamento pelo Tor…';

  @override
  String get donateThisCanTakeUp => 'Isso pode levar um ou dois minutos';

  @override
  String donateSThisCanTake(Object waited) {
    return '${waited}s · isso pode levar um ou dois minutos';
  }

  @override
  String get donateUseTheAddressInstead => 'Usar o endereço no lugar';

  @override
  String get donateThePaymentServiceIs => 'O serviço de pagamento é um onion, e só o Privado consegue acessá-lo. Nada foi enviado.';

  @override
  String get donateTorWasSlowTo => 'O Tor demorou para acessar o serviço de pagamento. Você pode doar para o endereço abaixo, só que seu selo não vai ser liberado automaticamente. Tente de novo mais tarde para ganhar o selo.';

  @override
  String get donateThePaymentServiceIsHavingTrouble => 'O serviço de pagamento está com problemas agora. Você ainda pode doar para o endereço abaixo, só que seu selo não vai ser liberado automaticamente. Tente de novo mais tarde para ganhar o selo.';

  @override
  String get commonTryAgain => 'Tentar de novo';

  @override
  String donateBtc(Object btc) {
    return '$btc BTC';
  }

  @override
  String donateSendExactlyThisAmount(Object fmtLeft) {
    return 'Envie exatamente este valor · expira em $fmtLeft';
  }

  @override
  String get donateOpenWallet => 'Abrir carteira';

  @override
  String get donateThisScreenUpdatesItself => 'Esta tela se atualiza sozinha assim que seu pagamento for visto.\nDeixe aberta. Nada é guardado, nada identifica você.';

  @override
  String get donateWatchingTheChainFor => 'Aguardando seu pagamento na blockchain';

  @override
  String get donateThisInvoiceExpired => 'Esta fatura expirou';

  @override
  String get donateInvoicesTimeOutIf => 'Faturas expiram. Se você já enviou o pagamento, deixe isto aberto: perguntamos de novo ao serviço a cada minuto por um tempo, e da próxima vez que você abrir Apoiar. Comece uma nova quando quiser.';

  @override
  String get donateNewInvoice => 'Nova fatura';

  @override
  String get donateIPaidCheckAgain => 'Já paguei, verificar de novo';

  @override
  String get donateNoWallet => 'Nenhum app deste celular abre links de bitcoin. Copie o endereço.';

  @override
  String get donateChecking => 'Verificando…';

  @override
  String get donateNotSeenYet => 'Ainda não apareceu. Um pagamento pode levar alguns minutos para aparecer.';

  @override
  String get donatePaymentConfirmed => 'Pagamento confirmado';

  @override
  String get donateThankYouForKeeping => 'Obrigado por manter o Kryfo independente.';

  @override
  String donateVerifiedOnChainYou(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificado na blockchain. Agora você é apoiador. Ninguém pode tirar isso de você.',
        'patron': 'Verificado na blockchain. Agora você é mecenas. Ninguém pode tirar isso de você.',
        'guardian': 'Verificado na blockchain. Agora você é guardião. Ninguém pode tirar isso de você.',
        'other': 'Verificado na blockchain. Agora você é apoiador. Ninguém pode tirar isso de você.',
      },
    );
    return '$_temp0';
  }

  @override
  String donateVerifiedBadgeStays(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Verificado na blockchain. Obrigado por contribuir de novo. Você continua com seu selo de apoiador.',
        'patron': 'Verificado na blockchain. Obrigado por contribuir de novo. Você continua com seu selo de mecenas.',
        'guardian': 'Verificado na blockchain. Obrigado por contribuir de novo. Você continua com seu selo de guardião.',
        'other': 'Verificado na blockchain. Obrigado por contribuir de novo. Você continua com seu selo de apoiador.',
      },
    );
    return '$_temp0';
  }

  @override
  String get donateWearMyBadge => 'Usar meu selo';

  @override
  String get donateJustGladToHelp => 'Fico feliz só de ajudar';

  @override
  String get gettingMessagesAlwaysOn => 'Sempre ativo';

  @override
  String get gettingMessagesMostPrivate => 'Mais privado';

  @override
  String get gettingMessagesMessagesArriveInstantlyNothing => 'Gasta mais bateria.\nNa hora, e nada sai do Tor.';

  @override
  String get gettingMessagesArriveInstantlyFast => 'Gasta mais bateria.\nNa hora no Rápido.';

  @override
  String get gettingMessagesCheckIns => 'Consultas';

  @override
  String get gettingMessagesLightest => 'Mais leve';

  @override
  String get gettingMessagesKryfoLooksForMessages => 'O Kryfo confere a cada 15 minutos, então as mensagens podem atrasar.\nEconomiza bateria.';

  @override
  String get gettingMessagesAGenericAlertWith => 'Um alerta genérico, sem remetente e sem texto da mensagem';

  @override
  String get gettingMessagesShowsMessageTextIn => 'Mostra o texto das mensagens nas notificações, mesmo com o Kryfo bloqueado.';

  @override
  String get gettingMessagesWhenThePhoneSits => 'Quando o celular fica parado, o Android espaça mais as consultas. A linha acima mostra a última de verdade. Enquanto o Kryfo está aberto, ele fica conectado.';

  @override
  String get groupChatJumpToTheNewest => 'Ir para a mais recente';

  @override
  String get groupChatYou => 'Você';

  @override
  String get groupChatVoiceMessage => 'Mensagem de voz';

  @override
  String get groupChatQuotedPhoto => 'Foto';

  @override
  String get groupChatMessageUnavailable => 'Mensagem indisponível';

  @override
  String get groupChatTorIsNotUp => 'O Tor ainda não está conectado · sem prévia do link';

  @override
  String get groupChatCouldnTReachIt => 'Não deu para acessar a página · sem prévia do link';

  @override
  String get groupChatNoTitleCameBack => 'Essa página não tem título · sem prévia do link';

  @override
  String get groupChatCouldnTFetchIt => 'Não deu para carregar a prévia';

  @override
  String get groupChatCamera => 'Câmera';

  @override
  String get groupChatGallery => 'Galeria';

  @override
  String get groupChatVideo => 'Vídeo';

  @override
  String get groupChatGifFromPhone => 'Gif do celular';

  @override
  String get groupChatGifFromPhoneDesk => 'Gif do computador';

  @override
  String get groupChatCouldNotReadThat => 'Não foi possível ler esse arquivo';

  @override
  String get groupChatGifTooBig8 => 'Gif grande demais · máx. 8 mb';

  @override
  String get groupChatCouldNotCleanThat => 'Não foi possível limpar esse gif';

  @override
  String get groupChatCouldNotCleanThatVideo => 'Não foi possível limpar esse vídeo';

  @override
  String get groupChatToday => 'Hoje';

  @override
  String get groupChatYesterday => 'Ontem';

  @override
  String get groupChatYou2 => 'Você';

  @override
  String groupChatThisChatHasPins(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esta conversa já tem $countString mensagens fixadas',
      one: 'Esta conversa já tem $countString mensagem fixada',
    );
    return '$_temp0';
  }

  @override
  String get groupChatUnpinThisMessage => 'Desafixar esta mensagem?';

  @override
  String get groupChatPinThisMessage => 'Fixar esta mensagem?';

  @override
  String get groupChatItLeavesThePinned => 'Ela sai da lista de fixadas para todos aqui.';

  @override
  String get groupChatItGoesUnderThe => 'Ela entra nas fixadas, no topo da conversa, para todos aqui.';

  @override
  String get groupChatUnpin => 'Desafixar';

  @override
  String get groupChatPinIt => 'Fixar';

  @override
  String get groupChatNotNow => 'Agora não';

  @override
  String get groupChatSaved => 'Salvo';

  @override
  String get groupChatRemovedFromSaved => 'Removido dos salvos';

  @override
  String get groupChatForwardTo => 'Encaminhar para';

  @override
  String get groupChatNoContactsToForward => 'Nenhum contato para encaminhar';

  @override
  String get groupChatEditMessage => 'Editar mensagem';

  @override
  String get groupChatUnsendMessage => 'Desfazer envio';

  @override
  String get groupChatItDisappearsWithNo => 'Será excluída para todos.';

  @override
  String get groupChatUnsend => 'Desfazer envio';

  @override
  String groupChatThisRoomAndEverything(Object expiryWords) {
    return 'Esta sala e tudo o que há nela somem em $expiryWords';
  }

  @override
  String groupChatGhostModeOnBurns(Object fmtBurn) {
    return 'Mensagens temporárias · somem após $fmtBurn';
  }

  @override
  String get groupChatGroupCreatedSayHi => 'Grupo criado. Dê um oi.';

  @override
  String get groupChatNoMessagesYet => 'Nenhuma mensagem ainda.';

  @override
  String get groupChatEveryoneHereReads => 'Todos aqui leem o que você escreve.';

  @override
  String get groupChatNobodyHereYet => 'Ainda não há ninguém aqui.';

  @override
  String get groupChatShareTheRoomLink => 'Compartilhe o link da sala. Quem entrar lê o que for escrito a partir daí.';

  @override
  String get groupChatNobodyToReadIt => 'Não há mais ninguém aqui para ler.';

  @override
  String get groupChatThisMessageCanT => 'Esta mensagem não pode ser exibida';

  @override
  String groupChatS(Object s) {
    return '${s}s';
  }

  @override
  String groupChatM(Object s) {
    return '${s}min';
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
      other: '$time · $countString aqui',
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
      other: '$countString membros',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get groupChatSearchThisChat => 'Buscar nesta conversa';

  @override
  String groupChatReplyingTo(Object name) {
    return 'Respondendo a $name';
  }

  @override
  String get groupChatReplyingToYou => 'Respondendo a você';

  @override
  String get groupChatOpenTheCamera => 'Abrir a câmera';

  @override
  String get groupChatMessage => 'Mensagem';

  @override
  String get groupChatSupporter => 'Apoiador';

  @override
  String get groupChatEdited => 'Editada';

  @override
  String get groupChatTapToRetry => '! Toque para repetir';

  @override
  String groupChatFileReach(int have, int count) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      have,
      locale: localeName,
      other: 'Enviado · $haveString de $countString já receberam',
      one: 'Enviado · $haveString de $countString já recebeu',
      zero: 'Enviado · a caminho',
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
      other: 'Enviado · $countString não receberam',
      one: 'Enviado · $countString não recebeu',
    );
    return '$_temp0';
  }

  @override
  String get groupChatReply => 'Responder';

  @override
  String get groupChatPin => 'Fixar';

  @override
  String get groupChatUnsave => 'Tirar dos salvos';

  @override
  String get groupChatForward => 'Encaminhar';

  @override
  String get groupInfoGroup => 'Grupo';

  @override
  String get groupInfoRenameGroup => 'Renomear grupo';

  @override
  String get groupInfoRename => 'Renomear';

  @override
  String get groupInfoNoContactsToAdd => 'Ninguém para adicionar';

  @override
  String get groupInfoCouldNotAdd => 'Falha ao adicionar';

  @override
  String groupInfoRemove(Object haloId) {
    return 'Remover $haloId?';
  }

  @override
  String get groupInfoTheyWillStopReceiving => 'A pessoa vai parar de receber mensagens deste grupo.';

  @override
  String get groupInfoResetLink => 'Redefinir link';

  @override
  String get groupInfoResetTheRoomLink => 'Redefinir o link da sala?';

  @override
  String get groupInfoResetLinkLine => 'O link antigo para de funcionar. Quem está na sala continua e recebe o novo link.';

  @override
  String get groupInfoRemoveRoomLine => 'A pessoa pode entrar de novo com o link da sala. Redefina o link para deixá-la de fora. Quem continua na sala recebe o novo.';

  @override
  String get groupInfoRemoveAndResetLink => 'Remover e redefinir link';

  @override
  String get groupInfoCouldNotResetLink => 'Não foi possível redefinir o link';

  @override
  String get roomLinkNewLinkTheOld => 'Link novo. O antigo não funciona mais.';

  @override
  String appGroupHoldsUpTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Um grupo comporta até $countString pessoas',
      one: 'Um grupo comporta até $countString pessoa',
    );
    return '$_temp0';
  }

  @override
  String get commonRemove => 'Remover';

  @override
  String get groupInfoClearChat => 'Limpar conversa?';

  @override
  String get groupInfoEveryMessageHereIs => 'Todas as mensagens daqui são apagadas deste celular. Isso só limpa a sua cópia, os outros membros ficam com as deles.';

  @override
  String get groupInfoEveryMessageHereIsDesk => 'Todas as mensagens daqui são apagadas deste computador. Isso só limpa a sua cópia, os outros membros ficam com as deles.';

  @override
  String get groupInfoClear => 'Limpar';

  @override
  String get groupInfoChatCleared => 'Conversa limpa';

  @override
  String get groupInfoLeaveRoom => 'Sair da sala?';

  @override
  String get groupInfoLeaveGroup => 'Sair do grupo?';

  @override
  String get groupInfoEverythingInItIs => 'Tudo o que está aqui é apagado deste celular agora, e a chave que você usou aqui some para sempre.';

  @override
  String get groupInfoEverythingInItIsDesk => 'Tudo o que está aqui é apagado deste computador agora, e a chave que você usou aqui some para sempre.';

  @override
  String groupChatYouWereRemovedFrom(Object name) {
    return 'Você não faz mais parte de $name';
  }

  @override
  String get groupInfoLeaveGroupLine => 'Você vai parar de receber mensagens deste grupo, e tudo o que está nele é apagado deste celular.';

  @override
  String get groupInfoLeaveGroupLineDesk => 'Você vai parar de receber mensagens deste grupo, e tudo o que está nele é apagado deste computador.';

  @override
  String get groupInfoLeaveGroupAdmin => 'Você vai parar de receber mensagens deste grupo, e tudo o que está nele é apagado deste celular. Você é o admin, então depois que sair ninguém poderá mudar quem está nele nem renomeá-lo.';

  @override
  String get groupInfoLeaveGroupAdminDesk => 'Você vai parar de receber mensagens deste grupo, e tudo o que está nele é apagado deste computador. Você é o admin, então depois que sair ninguém poderá mudar quem está nele nem renomeá-lo.';

  @override
  String get groupInfoLeaveRoomMaker => 'Tudo o que está aqui é apagado deste celular agora, e a chave que você usou aqui some para sempre. Você criou esta sala, então o link dela não vai deixar mais ninguém entrar.';

  @override
  String get groupInfoLeaveRoomMakerDesk => 'Tudo o que está aqui é apagado deste computador agora, e a chave que você usou aqui some para sempre. Você criou esta sala, então o link dela não vai deixar mais ninguém entrar.';

  @override
  String get groupInfoLeave => 'Sair';

  @override
  String get groupInfoGroupInfo => 'Sobre o grupo';

  @override
  String groupInfo1Member(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membros',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAdmin => 'Admin';

  @override
  String get groupInfoMembers2 => 'Membros';

  @override
  String get groupInfoInvite => 'Convidar';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get groupInfoYou => 'Você';

  @override
  String get groupInfoRemoveFromGroup => 'Remover do grupo';

  @override
  String get groupInfoWallpaper => 'Papel de parede';

  @override
  String get groupInfoSharedMedia => 'Mídia compartilhada';

  @override
  String get groupInfoLeaveRoom2 => 'Sair da sala';

  @override
  String get groupInfoLeaveGroup2 => 'Sair do grupo';

  @override
  String get groupInfoAddMembers => 'Adicionar membros';

  @override
  String groupInfoAdd(Object pickedLength) {
    return 'Adicionar $pickedLength';
  }

  @override
  String handleYouAre(Object h) {
    return 'Você é @$h';
  }

  @override
  String get handlePublicHandle => 'Nome de usuário público';

  @override
  String get handleOptionalYourThreeWords => 'Opcional. Suas três palavras continuam funcionando de qualquer jeito.';

  @override
  String get handleHintName => 'name';

  @override
  String get handleALineAboutYou => 'Uma linha sobre você · opcional';

  @override
  String get handleClaiming => 'Reservando…';

  @override
  String get handleClaimThisHandle => 'Reservar nome de usuário';

  @override
  String get handleAnyoneWithThisLink => 'Qualquer pessoa com este link pode começar uma conversa privada com você. Ele leva o seu convite e mais nada.';

  @override
  String get handleLinkCopied => 'Link copiado';

  @override
  String get handleDeleteThisHandle => 'Remover meu @name';

  @override
  String handleDeleteTitle(Object handle) {
    return 'Remover @$handle?';
  }

  @override
  String get handleDeleteLine => 'O Kryfo para de enviá-lo. Seus contatos veem o nome que deram a você, ou suas três palavras, quando o celular deles verificar.';

  @override
  String get handleDeleteYes => 'Remover meu @name';

  @override
  String get handleDeleting => 'Removendo…';

  @override
  String get handleChecking => 'Verificando…';

  @override
  String get handleAvailable => 'Disponível';

  @override
  String get handleAlreadyTaken => 'Já está em uso';

  @override
  String get handleNameRule => 'De 5 a 20 caracteres: a-z, 0-9 ou _';

  @override
  String get handleWhatAHandleDoes => 'O que é um nome de usuário';

  @override
  String get handleAnyoneWhoKnowsIt => 'Qualquer pessoa que souber o nome pode pedir para falar com você. A página guarda o seu convite e a linha que você escreveu, mais nada, e não registra quem a lê. Você pode excluí-lo quando quiser.';

  @override
  String handleIsNotYoursOn(Object handle) {
    return '@$handle não é seu neste celular';
  }

  @override
  String handleIsNotYoursOnDesk(Object handle) {
    return '@$handle não é seu neste computador';
  }

  @override
  String handleTheRegistryHoldsIt(Object handle) {
    return 'O registro guarda esse nome com outra chave, provavelmente uma identidade que este celular tinha antes de uma restauração. Quem adiciona @$handle não está falando com você. Ele não pode ser liberado nem atualizado daqui. Escolha outro nome.';
  }

  @override
  String handleTheRegistryHoldsItDesk(Object handle) {
    return 'O registro guarda esse nome com outra chave, provavelmente uma identidade que este computador tinha antes de uma restauração. Quem adiciona @$handle não está falando com você. Ele não pode ser liberado nem atualizado daqui. Escolha outro nome.';
  }

  @override
  String get handleForgetItOnThis => 'Esquecer neste celular';

  @override
  String get handleForgetItOnThisDesk => 'Esquecer neste computador';

  @override
  String get homeAddAContact => 'Adicionar contato';

  @override
  String get commonSettings => 'Configurações';

  @override
  String get homeYourKryfo => 'Seu Kryfo';

  @override
  String homeDateWeekday(Object weekday) {
    return '$weekday,';
  }

  @override
  String get homeAnHour => 'uma hora';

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
  String get homeKryfoIsOffline => 'O Kryfo está offline';

  @override
  String homeTorHasNotBeen(Object howLong) {
    return 'O Tor não consegue se conectar há $howLong. Nada pode chegar nem sair até ele conseguir.';
  }

  @override
  String get homeReconnecting => 'Reconectando';

  @override
  String get homeReconnect => 'Reconectar';

  @override
  String get homeWhatIsWrong => 'Qual é o problema';

  @override
  String get homeKryfoWillCheckIn => 'O Kryfo vai fazer uma consulta a cada 15 minutos';

  @override
  String get homeYourPhoneKeepsStopping => 'Seu celular fica parando o Kryfo';

  @override
  String get homeItHasClosedKryfo => 'Ele fechou o Kryfo três vezes hoje, então as mensagens atrasaram ou ficaram esperando. As consultas resistem a isso: o Kryfo acorda a cada 15 minutos em vez de ficar conectado.';

  @override
  String get homeSwitchToCheckIns => 'Mudar para consultas';

  @override
  String get homeNotNow => 'Agora não';

  @override
  String get homeNotificationsAreOff => 'As notificações estão desativadas';

  @override
  String get homeAndroidIsBlockingThem => 'O Android está bloqueando as notificações, então nada chega até você enquanto o Kryfo está fechado. As mensagens ainda chegam quando você abre o app.';

  @override
  String get homeCouldnTOpenIt => 'Não deu para abrir. Procure o Kryfo nas configurações do celular';

  @override
  String get homeTurnThemOn => 'Ativar';

  @override
  String get homeLeaveThemOff => 'Deixar desativadas';

  @override
  String get homeKeepWaiting => 'Esperar';

  @override
  String get homeFirstRunBridgeHint => 'Ainda conectando? Conecte uma vez por uma VPN ou cole pontes.';

  @override
  String get homeOffline => 'Offline';

  @override
  String get homeWaiting => 'Esperando';

  @override
  String get homeNothingWaitingToSend => 'Nada esperando para enviar';

  @override
  String homeWaitingSendsWhenYou(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString esperando · sai quando você voltar',
    );
    return '$_temp0';
  }

  @override
  String get homeNoKryfosYet => 'Suas conversas vão aparecer aqui';

  @override
  String get homeScanTheirCodeSend => 'Escaneie o código da pessoa, envie um link ou digite o @nome de usuário que ela passou.';

  @override
  String get homeScanTheirCodeSendDesk => 'Envie um link para a pessoa ou digite o @nome de usuário que ela passou.';

  @override
  String get homeAddSomeone => 'Adicionar alguém';

  @override
  String get homeArchived => 'Arquivadas';

  @override
  String home1Chat(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString conversas',
      one: '$countString conversa',
    );
    return '$_temp0';
  }

  @override
  String get homeGroups => 'Grupos';

  @override
  String get homeRoom => 'Sala';

  @override
  String get homeNew => 'Novo';

  @override
  String homeRoomExpired(Object expiredRoomName) {
    return '$expiredRoomName · sala expirada';
  }

  @override
  String get homeMentionedYou => 'Mencionou você';

  @override
  String homeMembers(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membros',
      one: '$countString membro',
    );
    return '$_temp0';
  }

  @override
  String get homeSupporter => 'Apoiador';

  @override
  String get homeUnmute => 'Ativar som';

  @override
  String get homeMute => 'Silenciar';

  @override
  String get homeArchive => 'Arquivar';

  @override
  String get homeDeleteChat => 'Excluir conversa';

  @override
  String get homeMessagesAndContactGone => 'Mensagens e contato somem deste celular';

  @override
  String get homeMessagesAndContactGoneDesk => 'Mensagens e contato somem deste computador';

  @override
  String get homeDeleteThisChat => 'Excluir esta conversa?';

  @override
  String homeEveryMessageWithGoes(Object c) {
    return 'Todas as mensagens com $c somem, e a pessoa deixa de ser um contato. Isso só limpa este celular. A cópia dela continua com ela. Se ela mandar mensagem de novo, vai cair nos pedidos.';
  }

  @override
  String homeEveryMessageWithGoesDesk(Object c) {
    return 'Todas as mensagens com $c somem, e a pessoa deixa de ser um contato. Isso só limpa este computador. A cópia dela continua com ela. Se ela mandar mensagem de novo, vai cair nos pedidos.';
  }

  @override
  String get homeQueued => 'Na fila';

  @override
  String get homeBlocked => 'Bloqueado';

  @override
  String get homeRoomInvite => 'Convite para sala';

  @override
  String get homeNow => 'Agora';

  @override
  String homeM(Object inMinutes) {
    return '${inMinutes}min';
  }

  @override
  String homeH(Object inHours) {
    return '${inHours}h';
  }

  @override
  String get homeYesterday => 'Ontem';

  @override
  String homeD(Object inDays) {
    return '${inDays}d';
  }

  @override
  String get homeNoteToSelf => 'Notas';

  @override
  String get homeOnlyOnThisPhone => 'Só neste celular';

  @override
  String get homeOnlyOnThisPhoneDesk => 'Só neste computador';

  @override
  String get homeSaved => 'Salvos';

  @override
  String get homeKeptFromEveryChat => 'Guardadas de todas as conversas';

  @override
  String get homeRequests => 'Pedidos';

  @override
  String home1PersonWantsTo(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pessoas querem falar com você',
      one: '$countString pessoa quer falar com você',
    );
    return '$_temp0';
  }

  @override
  String introduceGotItButCould(Object b, Object c) {
    return '$b recebeu, mas não deu para falar com $c';
  }

  @override
  String introduceGotItButCouldNotBe(Object c, Object b) {
    return '$c recebeu, mas não deu para falar com $b';
  }

  @override
  String introduceIntroduced(Object b, Object c) {
    return '$b e $c agora têm o cartão um do outro';
  }

  @override
  String get introduceCouldNotReachEither => 'Não deu para falar com nenhum dos dois. Tente de novo mais tarde';

  @override
  String introduceIntroduceTo(Object peerName) {
    return 'Apresentar $peerName a...';
  }

  @override
  String get introduceBothOfThemGet => 'Os dois recebem o cartão um do outro. Nenhum dos dois vê o nome que você dá ao outro.';

  @override
  String get introduceNoOneElseTo => 'Ainda não tem mais ninguém para apresentar. Adicione outro contato primeiro.';

  @override
  String get introduceANoteLikeMy => 'Uma nota, como “meu primo” (opcional)';

  @override
  String introduceOfIntroductionsLeftThis(int max, int left) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String leftString = leftNumberFormat.format(left);

    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: '$leftString de $maxString apresentações disponíveis esta semana',
      one: '$leftString de $maxString apresentação disponível esta semana',
    );
    return '$_temp0';
  }

  @override
  String introduceNoIntroductionsLeftNext(Object refillPhrase) {
    return 'Nenhuma apresentação disponível. A próxima fica livre $refillPhrase';
  }

  @override
  String get introduceIntroduce => 'Apresentar';

  @override
  String get keyVerificationSafetyNumber => 'Número de segurança';

  @override
  String get keyVerificationNewNumber => 'O código de segurança mudou enquanto esta tela estava aberta. Este é o número novo: compare de novo.';

  @override
  String get keyVerificationKeyMoved => 'O código de segurança acabou de mudar. Compare o número novo.';

  @override
  String keyVerificationNoKeyYet(Object peerName) {
    return 'Ainda não há chave de $peerName. O número aparece aqui assim que essa pessoa escrever para você.';
  }

  @override
  String keyVerificationWith(Object peerName) {
    return 'Com $peerName';
  }

  @override
  String keyVerificationCompareAll(Object peerName) {
    return 'Compare os 12 grupos com $peerName, pessoalmente ou numa ligação de confiança. Se todos os grupos baterem, não há ninguém no meio e suas mensagens são só de vocês dois.';
  }

  @override
  String get keyVerificationOtherChannel => 'Também dá para comparar por escrito: envie por um canal diferente do Kryfo, como e-mail ou outro mensageiro.';

  @override
  String get keyVerificationVerified => 'Verificado';

  @override
  String get keyVerificationMarkAsVerified => 'Marcar como verificado';

  @override
  String get lockFileThatPasswordDoesNot => 'Essa senha não abre o arquivo.';

  @override
  String get lockFileThisFileIsDamaged => 'Este arquivo está danificado.';

  @override
  String get lockFileThisFileWasLocked => 'Este arquivo foi trancado com uma chave, não com uma senha.';

  @override
  String get lockFileThisIsNotA => 'Este não é um arquivo trancado.';

  @override
  String get lockFileNotEnoughFreeMemory => 'Não há memória livre suficiente agora.';

  @override
  String get lockFileStopped => 'Parado.';

  @override
  String get lockFileItNeedsAPassword => 'Ele precisa de uma senha.';

  @override
  String get lockFileKryfoCouldNotRead => 'O Kryfo não conseguiu ler ou gravar o arquivo.';

  @override
  String get lockFileCheckCapitalsAndSpaces => 'Confira maiúsculas e espaços. Ninguém pode redefinir a senha.';

  @override
  String get lockFileItMayHaveBeen => 'Ele pode ter sido cortado no caminho. Peça para enviarem de novo. Nada foi salvo.';

  @override
  String get lockFileItOpensWithThe => 'Ele abre com o arquivo de chave da pessoa para quem foi feito, na ferramenta age num computador. O Kryfo abre o tipo com senha.';

  @override
  String get lockFileKryfoOpensFilesLocked => 'O Kryfo abre arquivos trancados com age. Eles geralmente terminam em .age.';

  @override
  String get lockFileCloseAFewApps => 'Feche alguns apps e tente de novo. A verificação da senha precisa de algumas centenas de megabytes por um momento.';

  @override
  String get lockFileNothingWasSaved => 'Nada foi salvo.';

  @override
  String get lockFileTypeOneOrLet => 'Digite uma, ou deixe o Kryfo sugerir quatro palavras.';

  @override
  String get lockFileTheAppThatHolds => 'O app que guarda o arquivo pode ter pegado de volta. Escolha de novo.';

  @override
  String get lockFileHidePassword => 'Ocultar senha';

  @override
  String get lockFileShowPassword => 'Mostrar senha';

  @override
  String get lockFileChangeFile => 'Trocar arquivo';

  @override
  String get lockFileChange => 'Trocar';

  @override
  String lockFileOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get lockFileEverythingStaysOnThis => 'Tudo fica neste celular.';

  @override
  String get lockFileEverythingStaysOnThisDesk => 'Tudo fica neste computador.';

  @override
  String get lockFileCouldNotMakeOne => 'Não deu para criar uma. Digite a sua.';

  @override
  String get lockFileWriteItDownBefore => 'Anote antes de trancar o arquivo';

  @override
  String get lockFileNoAppOnThis => 'Nenhum app neste celular aceitou o arquivo.';

  @override
  String get linkNoAppOpens => 'Nenhum app neste celular abre este link.';

  @override
  String get linkNoAppOpensDesk => 'Nenhum app neste computador abre este link.';

  @override
  String get placeStubLocation => 'Localização';

  @override
  String get lockFileSaved => 'Salvo';

  @override
  String get lockFileCouldNotSaveIt => 'Não deu para salvar aí. Tente outra pasta.';

  @override
  String get lockFileLocked => 'Trancado';

  @override
  String get lockFileLockAFile => 'Trancar um arquivo';

  @override
  String get lockFileMixingThePassword => 'Misturando a senha';

  @override
  String get lockFileLocking => 'Trancando';

  @override
  String get lockFileSaveToFiles => 'Salvar em Arquivos';

  @override
  String get lockFileSaveToFilesDesk => 'Salvar arquivo';

  @override
  String get lockFileLockFile => 'Trancar arquivo';

  @override
  String get lockFileOnePassword => 'Uma senha.';

  @override
  String get lockFileNothingElseOpensIt => 'Nada mais abre o arquivo.';

  @override
  String get lockFileFile => 'Arquivo';

  @override
  String lockFileFromFiles(Object prettySize) {
    return '$prettySize · de Arquivos';
  }

  @override
  String get lockFileFromFiles2 => 'De Arquivos';

  @override
  String get lockFilePassword => 'Senha';

  @override
  String get lockFileSuggestFourWords => 'Sugerir quatro palavras';

  @override
  String get lockFileTypeItAgain => 'Digite de novo';

  @override
  String get lockFileTheTwoDoNot => 'As duas ainda não são iguais.';

  @override
  String get lockFileHideTheFileName => 'Ocultar o nome do arquivo';

  @override
  String lockFileItWillBeCalled(Object name) {
    return 'Ele vai se chamar “$name”. Diga à pessoa que tipo de arquivo é.';
  }

  @override
  String get lockFileTheNameAloneCan => 'Só o nome já pode dizer o que tem dentro.';

  @override
  String get lockFileAnyoneWithThePassword => 'Qualquer pessoa com a senha pode abrir o arquivo, no Kryfo ou em qualquer computador com a ferramenta gratuita age. Se você esquecer a senha, o arquivo se perde para sempre. Ninguém pode redefini-la.';

  @override
  String get lockFileLocked2 => 'Trancado.';

  @override
  String get lockFileOnlyThePasswordOpens => 'Só a senha abre o arquivo.';

  @override
  String lockFileSafeToEmailOr(Object prettySize) {
    return '$prettySize · seguro para mandar por e-mail ou pôr num pendrive';
  }

  @override
  String get lockFileNoKryfoOnThe => 'A outra pessoa não tem Kryfo? Num computador:';

  @override
  String get lockFileItAsksForThe => 'Ele pede a senha. O age é gratuito em age-encryption.org';

  @override
  String lockTooManyTriesS(Object lockState) {
    return 'Tentativas demais · ${lockState}s';
  }

  @override
  String get lockNotIt => 'Não é esse';

  @override
  String get lockYourPin => 'Seu PIN';

  @override
  String get lockUseFingerprint => 'Usar digital';

  @override
  String get lockSetupUnlockWithFingerprint => 'Desbloquear com a digital?';

  @override
  String get lockSetupThePinStillWorks => 'O PIN continua funcionando sempre que você quiser. Isso só é mais rápido.';

  @override
  String get lockSetupUseFingerprint => 'Usar digital';

  @override
  String get lockSetupTurningOn => 'Ativando…';

  @override
  String get lockSetupPinOnly => 'Só o PIN';

  @override
  String get lockSetupOnceMore => 'Mais uma vez';

  @override
  String get lockSetupSetAPin => 'Novo PIN';

  @override
  String get lockSetupThoseWereDifferentFrom => 'Eram diferentes. Do começo.';

  @override
  String get lockSetupTheSameFourDigits => 'Os mesmos dígitos de novo';

  @override
  String get lockSetupFourDigitsAnythingYou => 'Quatro dígitos ou mais, qualquer coisa que você vá lembrar';

  @override
  String get modesFast => 'Rápido';

  @override
  String get modesNotChanged => 'O modo não mudou. Tente de novo.';

  @override
  String get modesSwitching => 'Mudando…';

  @override
  String get modesSpeed => 'Velocidade';

  @override
  String get modesPrivacy => 'e privacidade';

  @override
  String get movedWipeThisPhone => 'Apagar o Kryfo deste celular?';

  @override
  String get movedWipeThisPhoneDesk => 'Apagar o Kryfo deste computador?';

  @override
  String get movedEverythingKryfoHoldsHere => 'Tudo o que o Kryfo guarda aqui vai embora: as mensagens, os contatos, as chaves. O outro aparelho fica com tudo isso. Isso não pode ser desfeito.';

  @override
  String get movedWipeIt => 'Apagar';

  @override
  String get movedNotMovingAfterAll => 'Afinal, não vai mudar?';

  @override
  String get movedOnlyDoThisIf => 'Só faça isso se o backup nunca tiver sido importado em lugar nenhum. Se foi, agora dois aparelhos têm a mesma identidade, e as mensagens vão começar a se perder nos dois.';

  @override
  String get movedIMStayingHere => 'Vou ficar aqui';

  @override
  String get movedStayingHere => 'Ficando aqui';

  @override
  String movedKryfoWillCloseNow(Object myId) {
    return 'O Kryfo vai fechar agora. Toque no ícone para abrir de novo como $myId.';
  }

  @override
  String movedKryfoWillCloseNowDesk(Object myId) {
    return 'O Kryfo vai fechar agora. Inicie-o de novo para abrir como $myId.';
  }

  @override
  String get movedReopenKryfo => 'Reabrir o Kryfo';

  @override
  String get movedThisKryfoHasMoved => 'Este Kryfo se mudou';

  @override
  String movedIsNowOnAnother(Object myId) {
    return '$myId agora está em outro aparelho. Este celular ainda pode mostrar o que havia aqui, mas nada novo vai chegar nele, e nada que você enviar daqui vai chegar a ninguém.';
  }

  @override
  String movedIsNowOnAnotherDesk(Object myId) {
    return '$myId agora está em outro aparelho. Este computador ainda pode mostrar o que havia aqui, mas nada novo vai chegar nele, e nada que você enviar daqui vai chegar a ninguém.';
  }

  @override
  String get movedKeepItToRead => 'Manter para leitura';

  @override
  String get movedWipeThisPhone2 => 'Apagar o Kryfo deste celular';

  @override
  String get movedWipeThisPhone2Desk => 'Apagar o Kryfo deste computador';

  @override
  String get movedIMNotMoving => 'Afinal, não vou mudar';

  @override
  String get myKryfoAHandleIs3 => 'Um nome de usuário tem de 3 a 20 letras, números ou _';

  @override
  String get myKryfoInviteCopiedClearsIn => 'Convite copiado · some em 60s';

  @override
  String get myKryfoAddMeOnKryfo2 => 'Me adicione no Kryfo';

  @override
  String get myKryfoAddSomeone => 'Adicionar alguém';

  @override
  String get myKryfoKryfoDoesnTScan => 'O Kryfo não lê seus contatos, e é essa a ideia.';

  @override
  String get myKryfoIfThisLinkEnds => 'Se este link for parar onde você não queria, redefina nas configurações. Aí todo mundo que tem o link vai precisar de um novo.';

  @override
  String get myKryfoWayQr => 'Mostrar um código QR';

  @override
  String get myKryfoWayQrLine => 'Ideal quando vocês estão juntos';

  @override
  String get myKryfoWayCode => 'Ditar um código';

  @override
  String get myKryfoWayCodeLine => 'Oito dígitos, dez minutos';

  @override
  String get myKryfoWayLink => 'Enviar um link';

  @override
  String get myKryfoWayLinkLine => 'Em qualquer mensageiro';

  @override
  String get myKryfoWayIntro => 'Peça uma apresentação';

  @override
  String get myKryfoWayIntroLine => 'Alguém que vocês dois conhecem';

  @override
  String get myKryfoWayName => 'Digitar o @nome da pessoa';

  @override
  String get myKryfoWayNameLine => 'Funciona se a pessoa tiver reservado um';

  @override
  String get myKryfoMakeACode => 'Criar um código';

  @override
  String get myKryfoAlreadyShareAFriend => 'Já têm alguém em comum no Kryfo? Essa pessoa pode apresentar vocês pela conversa dela, e vocês pulam o pedido.';

  @override
  String get myKryfoHandleCopied => 'Nome de usuário copiado';

  @override
  String get myKryfoPointYourPhonesAt => 'Apontem os celulares um para o outro. Nada passa por um servidor.';

  @override
  String get myKryfoPointYourPhonesAtDesk => 'A outra pessoa escaneia este código com o celular. Nada passa por um servidor.';

  @override
  String get myKryfoScanTheirsInstead => 'Escanear o da pessoa';

  @override
  String get myKryfoTheyReadYouA => 'A pessoa lê um código para você';

  @override
  String get myKryfoYourLinkAppearsOnce => 'Seu link aparece depois que você se conectar';

  @override
  String get myKryfoTheLinkCarriesYour => 'O link leva suas três palavras, seu endereço e as chaves para começar uma conversa. Ele funciona até você redefini-lo nas configurações.';

  @override
  String get myKryfoSendTheLink => 'Enviar o link';

  @override
  String get myKryfoAsACard => 'Como cartão';

  @override
  String get myKryfoAnImageWithThe => 'Uma imagem com o QR';

  @override
  String get myKryfoAsAFile => 'Como arquivo';

  @override
  String get myKryfoContactFile => 'Arquivo de contato';

  @override
  String get myKryfoTheLookupAsksFor => 'A busca envia só esse nome e nada sobre você. Sua primeira mensagem ainda chega para a pessoa como pedido.';

  @override
  String get myKryfoLooking => 'Procurando…';

  @override
  String get myKryfoFindThem => 'Encontrar';

  @override
  String get myKryfoYourAddressAppearsOnce => 'Seu endereço aparece depois que você se conectar';

  @override
  String get myKryfoAPublicHandle => 'Nome de usuário público';

  @override
  String get myKryfoPutItInA => 'Coloque numa bio. Qualquer pessoa que souber pode encontrar você.';

  @override
  String get myKryfoANamePeopleCan => 'Um nome pelo qual as pessoas podem encontrar você. Desativado até você reservar um.';

  @override
  String get newGroupCouldNotCreate => 'Não deu para criar';

  @override
  String get newGroupNewGroup => 'Novo grupo';

  @override
  String get newGroupCreating => 'Criando…';

  @override
  String get newGroupCreate => 'Criar';

  @override
  String get newGroupGroupName => 'Nome do grupo';

  @override
  String get newGroupMembers => 'Membros';

  @override
  String get newGroupPickAtLeastOne => 'Escolha pelo menos um';

  @override
  String newGroupSelected(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selecionados',
      one: '$countString selecionado',
    );
    return '$_temp0';
  }

  @override
  String get newGroupAddAtLeastOne => 'Adicione pelo menos um contato antes de criar um grupo.';

  @override
  String get newGroupNeedsContacts => 'Grupos são feitos com seus contatos';

  @override
  String get newGroupAddSomeoneFirst => 'Adicione alguém primeiro. Uma sala não precisa de contatos: quem tiver o link pode entrar.';

  @override
  String get notesDeleteThisNote => 'Excluir esta nota?';

  @override
  String get notesHoldHint => 'Toque e segure uma nota para copiar ou apagar.';

  @override
  String get notesMenu => 'Menu das notas';

  @override
  String get notesDeleteAll => 'Apagar todas as notas';

  @override
  String get notesDeleteAllTitle => 'Apagar todas as notas?';

  @override
  String get notesDeleteAllLine => 'Todas as notas deste celular somem para sempre.';

  @override
  String get notesDeleteAllLineDesk => 'Todas as notas deste computador somem para sempre.';

  @override
  String get notesDeleteAllYes => 'Apagar tudo';

  @override
  String get notesThisWeek => 'Esta semana';

  @override
  String get notesShowMore => 'Mostrar mais';

  @override
  String get notesShowLess => 'Mostrar menos';

  @override
  String get notesGoneFromThisPhone => 'Ela é apagada deste celular para sempre.';

  @override
  String get notesGoneFromThisPhoneDesk => 'Ela é apagada deste computador para sempre.';

  @override
  String get notesNoteToSelf => 'Notas';

  @override
  String get notesOnlyOnThisPhone => 'Só neste celular';

  @override
  String get notesOnlyOnThisPhoneDesk => 'Só neste computador';

  @override
  String get notesAQuietPlace => 'Um lugar tranquilo';

  @override
  String get notesJotAnythingDownIt => 'Anote o que quiser. Fica neste celular e nunca sai dele.';

  @override
  String get notesJotAnythingDownItDesk => 'Anote o que quiser. Fica neste computador e nunca sai dele.';

  @override
  String get notesJotSomethingDown => 'Anote alguma coisa…';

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
      other: '$countString notas, da mais antiga para a mais nova.',
      one: 'Uma nota, da mais antiga para a mais nova.',
    );
    return '$_temp0';
  }

  @override
  String get notesExportZip => 'As fotos e os áudios vão junto num zip.';

  @override
  String get notesExportText => 'Texto simples';

  @override
  String get notesExportTextLine => 'Um arquivo .txt que abre em qualquer lugar';

  @override
  String get notesExportMarkdown => 'Markdown';

  @override
  String get notesExportMarkdownLine => 'Um arquivo .md com títulos, para apps de notas';

  @override
  String get notesExportLock => 'Trancar com uma frase-senha';

  @override
  String get notesExportLockLine => 'Abra em Ferramentas com “Abrir um arquivo trancado”, ou com o age num computador';

  @override
  String get notesExportPlainTitle => 'Exportar sem frase-senha?';

  @override
  String get notesExportPlainLine => 'Qualquer pessoa que pegar este arquivo pode lê-lo.';

  @override
  String get notesExportPlainYes => 'Exportar sem';

  @override
  String get notesExportKeepLock => 'Manter a frase-senha';

  @override
  String get notesExportNotSaved => 'As notas não foram salvas. O arquivo continua aqui.';

  @override
  String get notesExportGone => 'O arquivo foi apagado quando o Kryfo foi bloqueado. Exporte de novo para criar um novo.';

  @override
  String get notesExportHoldsInstaller => 'Esta exportação contém o instalador de um app, então não pode ser compartilhada. Salve no seu celular em vez disso.';

  @override
  String get notesExportHoldsInstallerDesk => 'Esta exportação contém o instalador de um app, então não pode ser compartilhada. Salve neste computador em vez disso.';

  @override
  String get notesExportSaved => 'Notas salvas';

  @override
  String notesExportSavedIn(String place) {
    return 'Notas salvas em $place';
  }

  @override
  String get notesExportSavedUnchecked => 'Notas salvas, mas o Kryfo não conseguiu conferir a cópia';

  @override
  String get notesExportFailed => 'Não foi possível exportar as notas. Nada foi salvo.';

  @override
  String get notesExportTooLarge => 'Grande demais para exportar. As fotos e os áudios somam 4 GB ou mais.';

  @override
  String get notesExportSubject => 'Notas do Kryfo';

  @override
  String get onboardingPrivateByDefault => 'Privado por padrão';

  @override
  String get onboardingPrivateMessaging => 'Mensagens privadas,\n*sem pegadinha*.';

  @override
  String get onboardingYourNameIsThree => '*Seu nome são três palavras.*\nSem telefone, sem e-mail, sem agenda de contatos.';

  @override
  String get onboardingNobodyGetsInUnless => '*Ninguém entra se você não deixar.*\nSem um @nome público, ninguém consegue buscar você.\nDesconhecidos só podem bater na porta.';

  @override
  String get onboardingTheFirstConnectionTakes => '*A primeira conexão leva um minuto.*\nO Kryfo monta primeiro uma rota privada. Depois fica rápido.';

  @override
  String get onboardingBegin => 'Começar';

  @override
  String get onboardingHaveABackupRestore => 'Tem um backup? Restaurar →';

  @override
  String get onboardingKryfoIsOpenSource => 'O Kryfo tem código aberto';

  @override
  String get onboardingYourKryfoId => 'Seu nome';

  @override
  String get onboardingGeneratedFromAKey => 'Gerado a partir de uma chave que só este celular tem.\n*Ninguém mais tem estas palavras.*';

  @override
  String get onboardingGeneratedFromAKeyDesk => 'Gerado a partir de uma chave que só este computador tem.\n*Ninguém mais tem estas palavras.*';

  @override
  String get onboardingTryAnother => 'Tentar outro';

  @override
  String get onboardingUseThisName => 'Usar este nome →';

  @override
  String get onboardingThreeWords => 'Três palavras. *Só suas.*';

  @override
  String get onboardingContinue => 'Continuar →';

  @override
  String get onboardingKryfoBuildsAPrivateRouteBefore => 'O Kryfo monta uma rota privada antes de enviar qualquer coisa. Enquanto você estiver offline, as mensagens esperam e chegam quando você voltar.';

  @override
  String get onboardingYourIdentityLivesOn => 'Sua identidade mora neste celular.\nFaça um backup em Configurações quando quiser.';

  @override
  String get onboardingYourIdentityLivesOnDesk => 'Sua identidade mora neste computador.\nFaça um backup em Configurações quando quiser.';

  @override
  String get onboardingSilentAndAtThe => 'Silenciosa, lá embaixo nas notificações';

  @override
  String get onboardingItNeverBuzzesTurn => 'Ela nunca vibra.\nSe você desativar, as mensagens esperam até você abrir o Kryfo.';

  @override
  String get onboardingGotIt => 'Entendi →';

  @override
  String get onboardingEveryWayToAdd => 'Todas as formas de adicionar';

  @override
  String get onboardingShowYourCodeSend => 'Mostre seu código, compartilhe um link ou digite o @nome da pessoa.';

  @override
  String get onboardingScanTheirs => 'Escanear código';

  @override
  String get onboardingPointTheCameraAt => 'Aponte a câmera para o código da pessoa';

  @override
  String get onboardingNotNowAddPeople => 'Agora não · adicionar pessoas depois';

  @override
  String get openLockedOpened => 'Aberto';

  @override
  String get openLockedOpenALockedFile => 'Abrir um arquivo trancado';

  @override
  String get openLockedCheckingThePassword => 'Verificando a senha';

  @override
  String get openLockedOpening => 'Abrindo';

  @override
  String get openLockedFile => 'Arquivo';

  @override
  String get openLockedOpenFile => 'Abrir arquivo';

  @override
  String get openLockedTypeThePassword => 'Digite a senha.';

  @override
  String get openLockedItOpensOnThis => 'Ele abre neste celular.';

  @override
  String get openLockedItOpensOnThisDesk => 'Ele abre neste computador.';

  @override
  String get openLockedLockedFile => 'Arquivo trancado';

  @override
  String openLockedFromFiles(Object prettySize) {
    return '$prettySize · de Arquivos';
  }

  @override
  String get openLockedFromFiles2 => 'De Arquivos';

  @override
  String get openLockedPassword => 'Senha';

  @override
  String get openLockedThePasswordIsChecked => 'A senha é verificada primeiro. Só depois o Kryfo pergunta onde colocar o arquivo aberto, e ele vai direto para lá.';

  @override
  String get openLockedOpened2 => 'Aberto.';

  @override
  String get openLockedSavedWhereYouChose => 'Salvo onde você escolheu.';

  @override
  String get pairCodePairingCode => 'Código de pareamento';

  @override
  String get pairCodeShowACode => 'Mostrar um código';

  @override
  String get pairCodeEnterOne => 'Digitar um';

  @override
  String get pairCodeLooking => 'Procurando…';

  @override
  String get pairCodeNothingThereYetTrying => 'Nada ainda · tentando de novo';

  @override
  String get pairCodeNothingAtThatCode => 'Nada nesse código. Ele pode ter sumido, ou a pessoa ainda não compartilhou.';

  @override
  String get pairCodeUnreached => 'Não foi possível falar com os retransmissores. Tente de novo em instantes.';

  @override
  String get pairCodeFailed => 'Não deu certo. Tente de novo.';

  @override
  String get pairCodeAddThem => 'Adicionar';

  @override
  String get pairCodeKeyNumber => 'Número da chave';

  @override
  String get pairCodeNotAdded => 'Nada foi adicionado. Peça um código novo.';

  @override
  String get pairCodeEightDigits => 'Oito dígitos';

  @override
  String get pairCodeTypeTheEightDigits => 'Digite os oito dígitos que a pessoa leu.';

  @override
  String get pairCodeOldCode => 'Esse código é de um Kryfo mais antigo. Os dois celulares precisam do Kryfo 0.6 ou mais recente.';

  @override
  String get pairCodeOldCodeDesk => 'Esse código é de um Kryfo mais antigo. Os dois aparelhos precisam do Kryfo 0.6 ou mais recente.';

  @override
  String get pairCodeBothNeed06 => 'Os dois celulares precisam do Kryfo 0.6 ou mais recente.';

  @override
  String get pairCodeBothNeed06Desk => 'Os dois aparelhos precisam do Kryfo 0.6 ou mais recente.';

  @override
  String get pairCodeWaitingForThem => 'Esperando a outra pessoa…';

  @override
  String get pairCodeStillWaiting => 'Ainda esperando. Se a tela da pessoa disser que um código errado foi digitado, confiram os dígitos juntos.';

  @override
  String get pairCodeUnanswered => 'Nenhuma resposta chegou. Confira o código com a pessoa e digite de novo.';

  @override
  String get pairCodeTooManyTries => 'Esse código foi tentado três vezes. Peça um novo.';

  @override
  String get pairCodeRanOut => 'O tempo desse código acabou. Peça um novo.';

  @override
  String get pairCodeMatched => 'O código confere. Adicionar um ao outro?';

  @override
  String get pairCodeNotThem => 'Não é essa pessoa';

  @override
  String get pairCodePanelReadEightDigitsOut => 'Leia oito dígitos em voz alta e vocês se adicionam. Nada mais precisa trocar de mãos.';

  @override
  String get pairCodePanelOrMakeACode => 'Ou crie um código para ler em voz alta';

  @override
  String get pairCodePanelTheyOpenKryfoEight => 'A pessoa abre o Kryfo, toca em adicionar, escolhe código de pareamento e digita estes oito dígitos. Crie um novo para a próxima pessoa.';

  @override
  String get pairCodePanelWrongTyped => 'Um código errado foi digitado. Leia de novo, devagar.';

  @override
  String get pairCodePanelThreeWrong => 'Um código errado foi digitado três vezes, então este parou. Crie um novo.';

  @override
  String get pairCodePanelNotAdded => 'Nada foi adicionado. Crie um código novo quando a pessoa estiver pronta.';

  @override
  String get panicSetupThoseWereDifferentFrom => 'Eram diferentes. Do começo.';

  @override
  String get panicSetupOnceMore => 'Mais uma vez';

  @override
  String get panicSetupTheSameFourDigits => 'Os mesmos dígitos de novo';

  @override
  String get photoKnowsEverythingInside => 'Tudo o que tem dentro';

  @override
  String get photoKnowsVideo => 'Vídeo';

  @override
  String get photoKnowsPhoto => 'Foto';

  @override
  String get photoKnowsVideoCleaner => 'Limpador de vídeos';

  @override
  String get photoKnowsPhotoCleaner => 'Limpador de fotos';

  @override
  String get photoKnowsRemoveAllOfIt => 'Remover tudo';

  @override
  String get photoKnowsKeepItAsIt => 'Deixar como está';

  @override
  String get photoKnowsReadingTheFile => 'Lendo o arquivo';

  @override
  String photoKnowsOf(Object prettySize, Object prettySize2) {
    return '$prettySize de $prettySize2';
  }

  @override
  String get photoKnowsEverythingStaysOnThis => 'Tudo fica neste celular.';

  @override
  String get photoKnowsEverythingStaysOnThisDesk => 'Tudo fica neste computador.';

  @override
  String photoKnowsMapWithAPin(Object place) {
    return 'Mapa com um marcador. $place';
  }

  @override
  String get photoKnowsDrawnOffline => 'DESENHADO OFFLINE';

  @override
  String photoKnowsShowEverything(Object title) {
    return '$title. Mostrar tudo';
  }

  @override
  String get pinsAppLock => 'Bloqueio do app';

  @override
  String get pinsYourPin => 'Seu PIN';

  @override
  String get commonOn => 'Ativado';

  @override
  String get commonOff => 'Desativado';

  @override
  String get pinsOpensKryfoFourDigits => 'Abre o Kryfo. Pedido quando o app volta para a tela.';

  @override
  String get pinsChangePin => 'Mudar PIN';

  @override
  String get pinsSetAPin => 'Novo PIN';

  @override
  String get pinsTurnOff => 'Desativar';

  @override
  String get pinsTurnOffTheApp => 'Desativar o bloqueio do app?';

  @override
  String get pinsThePinGoesAnd => 'O PIN sai, e junto com ele o PIN de apagamento e qualquer conversa oculta. Qualquer pessoa com seu celular abre o Kryfo como se fosse você.';

  @override
  String get pinsThePinGoesAndDesk => 'O PIN sai, e junto com ele o PIN de apagamento e qualquer conversa oculta. Qualquer pessoa no seu computador abre o Kryfo como se fosse você.';

  @override
  String get pinsUnlockWithFingerprint => 'Desbloquear com a digital';

  @override
  String get pinsFingerOpensDecoy => 'Desligado enquanto houver um PIN de disfarce: um dedo só abre o disfarce.';

  @override
  String get pinsWipePin => 'PIN de apagamento';

  @override
  String get pinsNeedsAPinFirst => 'Precisa de um PIN';

  @override
  String get pinsSet => 'Definido';

  @override
  String get pinsChangeWipePin => 'Mudar PIN de apagamento';

  @override
  String get pinsRemove => 'Remover';

  @override
  String get pinsRemoveTheWipePin => 'Remover o PIN de apagamento?';

  @override
  String get pinsTheLockScreenKeeps => 'A tela de bloqueio mantém seu PIN. O PIN de apagamento deixa de funcionar.';

  @override
  String profileCopied(Object what) {
    return '$what copiado';
  }

  @override
  String get profileProfile => 'Perfil';

  @override
  String get profileKryfoId => 'Seu nome';

  @override
  String get profileOnionAddress => 'Endereço onion';

  @override
  String get profileSupporterBadge => 'Selo de apoiador';

  @override
  String profileYouAreAThank(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Você é apoiador. Obrigado.',
        'patron': 'Você é mecenas. Obrigado.',
        'guardian': 'Você é guardião. Obrigado.',
        'other': 'Você é apoiador. Obrigado.',
      },
    );
    return '$_temp0';
  }

  @override
  String get profileShowMyBadge => 'Mostrar meu selo';

  @override
  String get profileOnMyOwnScreens => 'Nas minhas próprias telas';

  @override
  String get profileLetContactsSeeIt => 'Deixar os contatos verem';

  @override
  String get profileOffByDefault => 'Desativado por padrão';

  @override
  String get profileShareConnect => 'Compartilhar e conectar';

  @override
  String get profileMyKryfoCode => 'Meu código do Kryfo';

  @override
  String get profileAddContact => 'Adicionar contato';

  @override
  String get profileGiveAgain => 'Doar de novo';

  @override
  String get profileSupportKryfo => 'Apoiar o Kryfo';

  @override
  String get profileKryfoRunsOnWhat => 'O Kryfo vive do que as pessoas doam';

  @override
  String get profileKeepKryfoIndependent => 'Mantenha o Kryfo independente';

  @override
  String get qrLink => 'Link';

  @override
  String get qrYourLinkAsTyped => 'Seu link como foi digitado · sem redirecionamento de rastreio';

  @override
  String get qrText => 'Texto';

  @override
  String get qrStaysInTheCode => 'Fica no código · nenhum servidor guarda';

  @override
  String get qrWiFi => 'Wi-Fi';

  @override
  String get qrMadeOnThisPhone => 'Feito neste celular · nenhum site viu a senha';

  @override
  String get qrMadeOnThisPhoneDesk => 'Feito neste computador · nenhum site viu a senha';

  @override
  String get qrNetworkName => 'Nome da rede';

  @override
  String get qrPassword => 'Senha';

  @override
  String get qrContact => 'Contato';

  @override
  String get qrOnlyWhatYouType => 'Só o que você digitar · nada dos seus contatos';

  @override
  String get qrName => 'Nome';

  @override
  String get qrPhone => 'Telefone';

  @override
  String get qrEmail => 'E-mail';

  @override
  String get qrOpensTheirMailApp => 'Abre o app de e-mail da pessoa · nada é enviado daqui';

  @override
  String get qrTo => 'Para';

  @override
  String get qrSubject => 'Assunto';

  @override
  String get qrANumberNothingElse => 'Um número · mais nada';

  @override
  String get qrNumber => 'Número';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrOpensTheirMessagesApp => 'Abre o app de mensagens da pessoa · nada é enviado daqui';

  @override
  String get qrMessage => 'Mensagem';

  @override
  String get qrLocation => 'Localização';

  @override
  String get qrCoordinatesOnlyNoMap => 'Só coordenadas · nenhum serviço de mapa consultado';

  @override
  String get qrLatitude => 'Latitude';

  @override
  String get qrLongitude => 'Longitude';

  @override
  String get qrBitcoin => 'Bitcoin';

  @override
  String get qrAddressAndAmountNo => 'Endereço e valor · nenhum site de pagamento no meio';

  @override
  String get qrAddress => 'Endereço';

  @override
  String get qrAmountInBtc => 'Valor em BTC';

  @override
  String get qrInk => 'Tinta';

  @override
  String get qrAmber => 'Âmbar';

  @override
  String get qrViolet => 'Violeta';

  @override
  String get qrCouldNotDrawThe => 'Não foi possível desenhar a imagem.';

  @override
  String get qrSavedToYourGallery => 'Salvo na sua galeria';

  @override
  String get qrCouldNotSaveIt => 'Não foi possível salvar. Veja se o celular tem espaço.';

  @override
  String get qrCouldNotSaveItDesk => 'Não foi possível salvar. Veja se o computador tem espaço.';

  @override
  String get qrNoAppOnThis => 'Nenhum app neste celular aceitou a imagem.';

  @override
  String get qrTooMuchForOne => 'Demais para um código só. Encurte.';

  @override
  String get qrThisIsALot => 'Isso é muito para um código só. Câmeras mais antigas podem não ler.';

  @override
  String get qrPrivateQrCode => 'Código QR privado';

  @override
  String get qrColour => 'Cor';

  @override
  String get qrCopiedItLeavesThe => 'Copiado. Sai da área de transferência em um minuto';

  @override
  String get qrSecurity => 'Segurança';

  @override
  String get qrNone => 'Nenhuma';

  @override
  String get qrSaveImage => 'Salvar imagem';

  @override
  String qrColour2(Object name) {
    return 'Cor $name';
  }

  @override
  String get qrTypeBelowAndThe => 'Digite abaixo e o\ncódigo se desenha sozinho';

  @override
  String get qrQrCode => 'Código QR';

  @override
  String get qrHidePassword => 'Ocultar senha';

  @override
  String get qrShowPassword => 'Mostrar senha';

  @override
  String get qrCopyPassword => 'Copiar senha';

  @override
  String get requestsSentAnAttachment => 'Enviou um anexo';

  @override
  String get requestsWantsToConnect => 'Quer se conectar';

  @override
  String get requestsAccepted => 'Aceito';

  @override
  String get requestsDeclinedNotKept => 'Recusado. As novas mensagens dessa pessoa não serão guardadas.';

  @override
  String requestsBlock(Object id) {
    return 'Bloquear $id?';
  }

  @override
  String get requestsNothingMoreFromThem => 'Nada mais dessa pessoa chega até você. O pedido e as mensagens dela são excluídos.';

  @override
  String get requestsRequests => 'Pedidos';

  @override
  String get requestsNoRequests => 'Nenhum pedido';

  @override
  String get requestsMessagesFromPeopleYou => 'Mensagens de pessoas que você não adicionou aparecem aqui primeiro.';

  @override
  String get commonAccept => 'Aceitar';

  @override
  String get requestsDecline => 'Recusar';

  @override
  String get restoreThatFileIsNot => 'Esse arquivo não é um backup do Kryfo';

  @override
  String get restoreThisFileIsDamaged => 'Este arquivo está danificado e não pode ser lido';

  @override
  String get restoreTypeThePassphraseThe => 'Digite a frase-senha usada para criar o arquivo';

  @override
  String get restoreReplaceTheAccountOn => 'Substituir a conta deste celular?';

  @override
  String get restoreReplaceTheAccountOnDesk => 'Substituir a conta deste computador?';

  @override
  String get restoreWhatIsHereNow => 'O que está aqui agora, com a identidade, os contatos e as mensagens, vai embora. O arquivo toma o lugar. Isso não pode ser desfeito.';

  @override
  String get restoreReplaceIt => 'Substituir';

  @override
  String restoreCouldNotBeReleased(Object mine) {
    return 'Não foi possível liberar @$mine';
  }

  @override
  String restoreTheRegistryDidNot(Object mine) {
    return 'O registro não respondeu. Se você continuar, @$mine vai continuar apontando para a identidade que este celular está prestes a perder. Quem adicionar esse nome vai escrever para ninguém, e o nome não pode ser reservado de novo. Melhor ficar online e tentar mais uma vez.';
  }

  @override
  String restoreTheRegistryDidNotDesk(Object mine) {
    return 'O registro não respondeu. Se você continuar, @$mine vai continuar apontando para a identidade que este computador está prestes a perder. Quem adicionar esse nome vai escrever para ninguém, e o nome não pode ser reservado de novo. Melhor ficar online e tentar mais uma vez.';
  }

  @override
  String get restoreRestoreAnyway => 'Restaurar mesmo assim';

  @override
  String get restoreNotYet => 'Ainda não';

  @override
  String get restoreRestored => 'Restaurado';

  @override
  String restoreKryfoWillCloseNow(Object haloId) {
    return 'O Kryfo vai fechar agora. Toque no ícone para abrir de novo como $haloId.';
  }

  @override
  String restoreKryfoWillCloseNowDesk(Object haloId) {
    return 'O Kryfo vai fechar agora. Inicie-o de novo para abrir como $haloId.';
  }

  @override
  String get restorePrivacyKept => 'Suas configurações de privacidade voltam com o backup. Os PINs nunca vão junto: defina-os de novo em Configurações.';

  @override
  String get restoreCheckProtections => 'As configurações não vão no backup. Quando o Kryfo abrir de novo, confira “Suas proteções” em Configurações.';

  @override
  String get restoreReopenKryfo => 'Reabrir o Kryfo';

  @override
  String get restoreTheRestoreDidNot => 'A restauração não terminou. Nada foi alterado';

  @override
  String get restoreKryfoClosesRestoreAgain => 'Parte do que havia aqui já foi substituída. O Kryfo vai fechar agora. Abra de novo e restaure o arquivo mais uma vez.';

  @override
  String get restoreThisIdentity => 'esta identidade';

  @override
  String get restoreMoveYourKryfoHere => 'Traga seu Kryfo para cá';

  @override
  String restoreThisBackupIsRestoring(Object name) {
    return 'Este backup é $name. Restaurar move essa identidade para este aparelho.';
  }

  @override
  String restoreThisBackupMadeOn(Object name, Object date, Object time) {
    return 'Este backup é $name, feito em $date às $time. Restaurar move essa identidade para este aparelho.';
  }

  @override
  String restoreItHoldsOfPhotos(Object mb) {
    return 'Ele tem $mb de fotos, áudios e arquivos. Isso pode levar alguns minutos. Mantenha o app aberto.';
  }

  @override
  String get restoreWhatFollows => 'O que vem junto';

  @override
  String get restoreYourNameYourCode => 'Seu nome, seu código e todos os contatos.';

  @override
  String get restoreEveryConversationBackTo => 'Todas as conversas, desde o começo.';

  @override
  String get restoreYourPhotosVoiceNotes => 'Suas fotos, áudios e arquivos.';

  @override
  String restoreYourPhotosVoiceNotesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suas fotos, áudios e arquivos · $countString.',
    );
    return '$_temp0';
  }

  @override
  String get restoreYourOnionAddressSo => 'Seu endereço onion, para que quem chega até você diretamente continue chegando.';

  @override
  String get restoreAnythingSentToYou => 'Tudo o que foi enviado para você enquanto o celular antigo estava desligado, por até catorze dias depois do envio.';

  @override
  String get restoreAnythingSentToYouDesk => 'Tudo o que foi enviado para você enquanto o aparelho antigo estava desligado, por até catorze dias depois do envio.';

  @override
  String get restoreYourSupporterBadgeIf => 'Seu selo de apoiador, se você tiver um.';

  @override
  String get restoreWhatDoesnT => 'O que não vem';

  @override
  String get restoreTheOldPhoneStops => 'O celular antigo para de receber no momento em que você envia qualquer coisa daqui. A primeira mensagem que você enviar deste aparelho é a última que o celular antigo consegue acompanhar, e o que chegar nele depois disso fica ilegível lá e também não fica esperando por você aqui.';

  @override
  String get restoreTheOldPhoneStopsDesk => 'O aparelho antigo para de receber no momento em que você envia qualquer coisa daqui. A primeira mensagem que você enviar deste computador é a última que o aparelho antigo consegue acompanhar, e o que chegar nele depois disso fica ilegível lá e também não fica esperando por você aqui.';

  @override
  String get restoreIfThePhoneThis => 'Se o celular de onde veio este arquivo ainda estiver em uso, pare de usar o Kryfo nele antes de continuar. Dois celulares com o mesmo Kryfo perdem mensagens nos dois.';

  @override
  String get restoreIfThePhoneThisDesk => 'Se o aparelho de onde veio este arquivo ainda estiver em uso, pare de usar o Kryfo nele antes de continuar. Dois aparelhos com o mesmo Kryfo perdem mensagens nos dois.';

  @override
  String get restoreNotificationsNeedSettingUp => 'As notificações precisam ser configuradas de novo neste aparelho.';

  @override
  String get restoreDeletedComeBack => 'As conversas que você apagou depois deste backup voltam com ele, e esses contatos podem ver que você configurou o Kryfo de novo.';

  @override
  String get restoreRoomsMayShow => 'Salas temporárias podem mostrar mensagens que foram removidas, por alguns dias.';

  @override
  String get restoreMoveItHere => 'Trazer para cá';

  @override
  String get restoreNotNow => 'Agora não';

  @override
  String get restoreRestore => 'Restaurar';

  @override
  String get restoreFromABackupFile => 'De um arquivo de backup';

  @override
  String get restoreABackupBringsBack => 'Um backup traz de volta sua identidade e seus contatos, e as mensagens que estavam no celular quando o arquivo foi criado. Nada do que foi dito depois está nele.';

  @override
  String get restoreABackupBringsBackDesk => 'Um backup traz de volta sua identidade e seus contatos, e as mensagens que estavam no aparelho quando o arquivo foi criado. Nada do que foi dito depois está nele.';

  @override
  String get restoreTheFile => 'O arquivo';

  @override
  String get restorePickTheBackupFile => 'Escolha o arquivo de backup';

  @override
  String get restoreThePassphrase => 'A frase-senha';

  @override
  String get restoreTheOneTheFile => 'A que foi usada para criar o arquivo';

  @override
  String get restoreWhatComesBack => 'O que volta';

  @override
  String get restoreChecking => 'Verificando…';

  @override
  String get restoreCheckTheFile => 'Verificar o arquivo';

  @override
  String get restoreReleasingYourHandle => 'Liberando seu nome de usuário…';

  @override
  String restoreMoving(Object progress) {
    return 'Mudando… $progress';
  }

  @override
  String get restoreRestoring => 'Restaurando…';

  @override
  String get restoreNotThisOne => 'Não é este';

  @override
  String get restoreStopRestore => 'Parar a restauração';

  @override
  String get restoreDateUnknown => 'Data desconhecida';

  @override
  String get restoreAnIdentity => 'Uma identidade';

  @override
  String get restoreMessagesSentOrReceived => 'Mensagens enviadas ou recebidas depois dessa data não estão neste arquivo.';

  @override
  String restoreGb(Object bytes) {
    return '$bytes GB';
  }

  @override
  String restoreMb(Object bytes) {
    return '$bytes MB';
  }

  @override
  String get roomCreateCouldNotCreateThe => 'Não foi possível criar a sala';

  @override
  String get roomCreateBurnerRoom => 'Sala temporária';

  @override
  String get roomCreateARoomThatEnds => 'Uma sala que acaba. Todo mundo entra com uma chave feita para ela, e quando ela acaba não sobra nada em nenhum celular.';

  @override
  String get roomCreateARoomThatEndsDesk => 'Uma sala que acaba. Todo mundo entra com uma chave feita para ela, e quando ela acaba não sobra nada em nenhum aparelho.';

  @override
  String get roomCreateRoomName => 'Nome da sala';

  @override
  String get roomCreateEndsAfter => 'Acaba depois de';

  @override
  String get roomCreateMemberCap => 'Limite de membros';

  @override
  String roomCreateNoOnePastThe(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ninguém além de $countString pessoas',
      one: 'Ninguém além de $countString pessoa',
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
      other: 'Desligado. Qualquer pessoa com o link, até $countString',
    );
    return '$_temp0';
  }

  @override
  String roomCreateThisRoomAndEverything(Object expiryWords) {
    return 'Esta sala e tudo o que há nela somem em $expiryWords';
  }

  @override
  String get roomCreateCreating => 'Criando...';

  @override
  String get roomCreateCreateRoom => 'Criar sala';

  @override
  String get roomLinkSendTheRoomTo => 'Enviar a sala para';

  @override
  String get roomLinkTheyWillKnowThis => 'A pessoa vai saber que esta sala veio de você. Lá dentro, ela é uma chave como todo mundo.';

  @override
  String get roomLinkNoContactsYet => 'Nenhum contato ainda';

  @override
  String roomLinkEndsIn(Object time) {
    return 'Acaba em $time';
  }

  @override
  String get roomLinkAnyoneWithThisCan => 'Qualquer pessoa com isto pode entrar até a sala acabar. Ela entra com uma chave feita para esta sala e não vê nada do que foi enviado antes de chegar.';

  @override
  String get roomLinkRoomLinkCopied => 'Link da sala copiado';

  @override
  String get roomLinkSendToAContact => 'Enviar para um contato';

  @override
  String get roomLinkCopyRoomLink => 'Copiar link da sala';

  @override
  String get savedVoiceNote => 'Áudio';

  @override
  String get savedPhoto => 'Foto';

  @override
  String get savedSaved => 'Salvos';

  @override
  String get savedNothingSavedYet => 'Nada salvo ainda';

  @override
  String get savedChatGone => 'Essa conversa não está mais neste celular';

  @override
  String get savedChatGoneDesk => 'Essa conversa não está mais neste computador';

  @override
  String get savedLongPressAnyMessage => 'Toque e segure qualquer mensagem e toque em salvar para guardá-la aqui.';

  @override
  String get savedViewInChat => 'Ver na conversa';

  @override
  String get savedPhoto2 => 'Foto';

  @override
  String get scanThatSNotA => 'Isso não é um QR do Kryfo · continue apontando';

  @override
  String get scanScanAKryfoQr => 'Escaneie um QR do Kryfo';

  @override
  String get scanFlash => 'Lanterna';

  @override
  String get scanPointAtAKryfo => 'Aponte para um QR do Kryfo · nada sai do seu celular';

  @override
  String get scanFromGallery => 'Escolher da galeria';

  @override
  String get scanChoosePicture => 'Escolher uma imagem';

  @override
  String get scanQrFound => 'Código QR encontrado';

  @override
  String get scanPictureNoCode => 'Não há código QR nesta imagem. Tente outra';

  @override
  String get scanPictureNotKryfo => 'É um código QR, mas não do Kryfo';

  @override
  String get seenWhatWeCanSee => 'O que conseguimos ver';

  @override
  String get seenEveryMessengerClaimsPrivacy => 'Esta é a lista, por rota, incluindo os pontos fracos. Toque numa linha para ver o porquê.';

  @override
  String get seenHonestAboutTheLast => 'Para as últimas linhas existem o bloqueio do app, o PIN de apagamento e o armazenamento criptografado, e nenhuma ferramenta protege você de alguém segurando seu celular desbloqueado. O modelo de ameaças completo está em THREAT_MODEL.md no repositório, escrito com base no LINDDUN. O código é aberto, então dá para conferir tudo isso.';

  @override
  String get seenHonestAboutTheLastDesk => 'Para as últimas linhas existem o bloqueio do app, o PIN de apagamento e o armazenamento criptografado, e nenhuma ferramenta protege você de alguém sentado diante do seu computador desbloqueado. O modelo de ameaças completo está em THREAT_MODEL.md no repositório, escrito com base no LINDDUN. O código é aberto, então dá para conferir tudo isso.';

  @override
  String get seenHidden => 'Oculto';

  @override
  String get seenNever => 'Nunca';

  @override
  String get seenOnDevice => 'No aparelho';

  @override
  String get seenYours => 'Seu';

  @override
  String get seenUnaudited => 'Sem auditoria';

  @override
  String get seenWhoYouTalkTo => 'Com quem você fala';

  @override
  String get seenEachConversationGetsIts => 'Cada conversa ganha seu próprio endereço, derivado das duas chaves. Um retransmissor vê caixas de depósito sem relação entre si, não um par de pessoas. No Rápido, nossos servidores veem seu endereço IP nas caixas de depósito que você usa e, quando as duas pessoas de uma conversa usam o Rápido, que dois endereços IP compartilham uma caixa.';

  @override
  String get seenWhatYouSay => 'O que você diz';

  @override
  String get seenEndToEndEncrypted => 'Criptografado de ponta a ponta com o double ratchet do Signal, e depois lacrado de novo dentro de um embrulho (gift wrap). Não conseguimos ler.';

  @override
  String get seenYourIpAddress => 'Seu endereço IP';

  @override
  String get seenYourContactGraph => 'Sua rede de contatos';

  @override
  String get seenKryfoDoesNotScan => 'O Kryfo não lê seus contatos. Aqui não existe número de telefone para vazar. No Rápido, nossos servidores poderiam montar parte dela a partir de quais endereços IP compartilham caixas. Eles não guardam registro disso.';

  @override
  String get seenIntroducer => 'Quem apresenta';

  @override
  String get seenWhenAContactIntroduces => 'Quando um contato apresenta você a alguém, esse contato fica sabendo que vocês dois agora estão conectados. Mais ninguém fica. O retransmissor vê texto cifrado, e nenhum servidor jamais vê a rede de contatos.';

  @override
  String get seenTheScamShield => 'O escudo antigolpe';

  @override
  String get seenScamShieldRequestsOnly => 'Roda no seu celular com regras que vêm no app. Sem rede, sem baixar listas. Ele só lê pedidos de mensagem de desconhecidos, nunca o que um contato ou um grupo manda para você.';

  @override
  String get seenScamShieldRequestsOnlyDesk => 'Roda no seu computador com regras que vêm no app. Sem rede, sem baixar listas. Ele só lê pedidos de mensagem de desconhecidos, nunca o que um contato ou um grupo manda para você.';

  @override
  String get seenBurnerRooms => 'Salas temporárias';

  @override
  String get seenRoomKeys => 'Chaves de sala';

  @override
  String get seenYouJoinARoom => 'Você entra numa sala com uma chave feita para ela, então as pessoas lá dentro não ficam sabendo de nada que sirva em outro lugar. Quem entra depois não recebe histórico. Quando a sala expira, as chaves, as mensagens e a mídia são destruídas.';

  @override
  String get seenLinkPreviews => 'Prévias de link';

  @override
  String get seenOverTor => 'Pelo Tor';

  @override
  String get seenAPreviewIsFetched => 'A prévia é buscada por quem envia, pelo Tor, e viaja dentro da mensagem criptografada. O celular que recebe não faz nenhuma solicitação. O site fica sabendo que alguém usando Tor pediu uma página, e mais nada. Nenhuma imagem é carregada, nunca, e o link de um desconhecido continua como texto simples.';

  @override
  String get seenAPreviewIsFetchedDesk => 'A prévia é buscada por quem envia, pelo Tor, e viaja dentro da mensagem criptografada. O aparelho que recebe não faz nenhuma solicitação. O site fica sabendo que alguém usando Tor pediu uma página, e mais nada. Nenhuma imagem é carregada, nunca, e o link de um desconhecido continua como texto simples.';

  @override
  String get seenASeizedUnlockedPhone => 'Um celular desbloqueado apreendido';

  @override
  String get seenASeizedUnlockedPhoneDesk => 'Um computador desbloqueado apreendido';

  @override
  String get seenIfSomeoneHoldsYour => 'Se alguém está com seu celular aberto, essa pessoa lê suas mensagens. O bloqueio do app, o PIN de apagamento e o armazenamento criptografado ajudam antes disso, não depois.';

  @override
  String get seenIfSomeoneHoldsYourDesk => 'Se alguém senta diante do seu computador desbloqueado, essa pessoa lê suas mensagens. O bloqueio do app, o PIN de apagamento e o armazenamento criptografado ajudam antes disso, não depois.';

  @override
  String get seenTheCryptoItself => 'A criptografia em si';

  @override
  String get seenTheRatchetAndStorage => 'As camadas do ratchet e do armazenamento são padrão. A camada que junta as duas é nossa, e ninguém independente a revisou. É um software em alfa.';

  @override
  String get seenFast => 'Rápido';

  @override
  String get settingsWipeKryfo => 'Apagar o Kryfo?';

  @override
  String get settingsIdentityMessagesContactsAnd => 'Identidade, mensagens, contatos e configurações deste celular. Somem para sempre, a não ser que você tenha um backup.';

  @override
  String get settingsIdentityMessagesContactsAndDesk => 'Identidade, mensagens, contatos e configurações deste computador. Somem para sempre, a não ser que você tenha um backup.';

  @override
  String get commonContinue => 'Continuar';

  @override
  String settingsTypeWipeToConfirm(Object word) {
    return 'Digite “$word” para confirmar';
  }

  @override
  String get settingsTheLastStepNothing => 'O último passo. Nada sobrevive a ele.';

  @override
  String get settingsWipeWord => 'apagar';

  @override
  String get settingsWipeKryfo2 => 'Apagar o Kryfo';

  @override
  String get settingsYourProtections => 'Suas proteções';

  @override
  String get settingsTorRouting => 'Roteamento pelo Tor';

  @override
  String get settingsOffFastMode => 'Desligado · modo rápido';

  @override
  String get settingsAppLock => 'Bloqueio do app';

  @override
  String get settingsCoverTraffic => 'Tráfego de cobertura leve';

  @override
  String get settingsCoverTrafficLine => 'Envia pequenas mensagens de preenchimento para a sua própria caixa de entrada enquanto você usa o Kryfo.';

  @override
  String get settingsBlockedByAndroid => 'Bloqueadas pelo Android';

  @override
  String get settingsSpeedPrivacy => 'Velocidade e privacidade';

  @override
  String get settingsFast => 'Rápido';

  @override
  String get settingsOnion3Hops => 'Onion · 3 saltos';

  @override
  String settingsPreviewHidden(Object deliveryModeName) {
    return '$deliveryModeName · prévia oculta';
  }

  @override
  String settingsPreviewShown(Object deliveryModeName) {
    return '$deliveryModeName · prévia visível';
  }

  @override
  String get settingsRunInBackground => 'Rodar em segundo plano';

  @override
  String get settingsSoMessagesArrive => 'Para as mensagens chegarem';

  @override
  String get settingsTransport => 'Transporte';

  @override
  String get settingsWhatTheNetworkIs => 'O que a rede está fazendo';

  @override
  String get settingsBlocked => 'Bloqueados';

  @override
  String get settingsAcceptIntroductions => 'Aceitar apresentações';

  @override
  String get settingsFriendsCanIntroduceYou => 'Amigos podem apresentar você aos amigos deles';

  @override
  String get settingsScamShield => 'Escudo antigolpe';

  @override
  String get settingsScamShieldHint => 'Verificado só no seu celular, nada sai dele';

  @override
  String get settingsScamShieldHintDesk => 'Verificado só no seu computador, nada sai dele';

  @override
  String get typingNow => 'Digitando';

  @override
  String get recordingVoiceNow => 'Gravando mensagem de voz';

  @override
  String get recordingVoiceShort => 'Gravando';

  @override
  String get settingsTypingIndicator => 'Indicador de digitação';

  @override
  String get settingsTypingIndicatorHint => 'Vocês dois veem quando o outro está digitando ou gravando uma mensagem de voz. Vai direto para a pessoa pelo Tor, nunca por um relay.';

  @override
  String get settingsTypingOnionOnly => 'Disponível no Privado';

  @override
  String get settingsTypingBridgesOff => 'Desligado enquanto você usa pontes: quem observa sua conexão poderia cruzar os sinais de digitação. Volta sozinho quando as pontes forem desligadas.';

  @override
  String get contactTypingPhoneOnly => 'A digitação aparece só no seu celular.';

  @override
  String get settingsLightTheme => 'Tema claro';

  @override
  String get settingsSameProtectionBrighter => 'Mesma proteção, mais claro';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsAccentColour => 'Cor de destaque';

  @override
  String get settingsColoursAndWallpaper => 'Cores e papel de parede';

  @override
  String get settingsAppLock2 => 'Bloqueio do app';

  @override
  String get settingsYourPinAndA => 'Seu PIN e proteção avançada';

  @override
  String get settingsPinWipePin => 'PIN · PIN de apagamento';

  @override
  String get settingsBackUpIdentity => 'Backup da identidade';

  @override
  String get settingsEncryptedFile => 'Arquivo criptografado';

  @override
  String get settingsRestoreFromBackup => 'Restaurar de um backup';

  @override
  String get settingsReplaceCurrent => 'Substitui a atual';

  @override
  String get settingsWhyKryfo => 'Por que o Kryfo';

  @override
  String get settingsHowItProtectsYou => 'Como ele protege você';

  @override
  String get settingsResetMyInviteLink => 'Redefinir meu link de convite';

  @override
  String get settingsOldLinksAndCodes => 'Links e códigos antigos param de funcionar, para todos';

  @override
  String get settingsResetInviteLink => 'Redefinir o link de convite?';

  @override
  String get settingsAnyoneWithAnOld => 'Quem tiver um código ou link antigo deixa de conseguir falar com você, por qualquer rota. Quem tem mas nunca usou vai precisar de um novo seu. Contatos, conversas e histórico continuam.';

  @override
  String get settingsReset => 'Redefinir';

  @override
  String get settingsInviteResetShareThe => 'Convite redefinido · compartilhe o novo código';

  @override
  String get settingsWhatWeCanSee => 'O que conseguimos ver';

  @override
  String get settingsTheHonestList => 'A lista honesta';

  @override
  String get settingsVersion => 'Versão';

  @override
  String get settingsReportAnIssue => 'Relatar um problema';

  @override
  String get settingsReportInKryfo => 'Escrever no Kryfo';

  @override
  String get settingsReportInKryfoSub => 'A conversa com Marios. Você pode escrever anonimamente.';

  @override
  String get settingsReportByEmail => 'Enviar um e-mail';

  @override
  String get settingsReportByEmailSub => 'gnosiworks@proton.me, pelo seu app de e-mail';

  @override
  String get settingsBugOrSecurityFlaw => 'Bug ou falha de segurança';

  @override
  String get settingsOpenSource => 'Código aberto';

  @override
  String get settingsLinkCopied => 'Link copiado';

  @override
  String get settingsTheOfflineMapIn => 'O mapa offline em Ferramentas é desenhado a partir do Natural Earth (domínio público). Os nomes das cidades vêm do GeoNames, geonames.org, sob CC BY 4.0.';

  @override
  String get settingsNotIndependentlyAuditedPre => 'Sem auditoria independente. Alfa: bom para testes, ainda não para uso de alto risco.';

  @override
  String get settingsFollowTitle => 'Seguir a GnosiWorks (desenvolvedor)';

  @override
  String get settingsFollowBrowserNote => 'Abre no seu navegador, fora do Kryfo.';

  @override
  String get settingsFollowOpen => 'Abrir';

  @override
  String settingsFollowOn(Object name) {
    return 'Seguir no $name, fora do Kryfo';
  }

  @override
  String get settingsDangerZone => 'Zona de perigo';

  @override
  String get settingsWipeKryfoFromThis => 'Apagar o Kryfo deste celular';

  @override
  String get settingsWipeKryfoFromThisDesk => 'Apagar o Kryfo deste computador';

  @override
  String get toolsMoreTools => 'Mais ferramentas';

  @override
  String get toolsMakeAPrivateQr => 'Criar um código QR privado';

  @override
  String get toolsLinksWiFiContacts => 'Links, Wi-Fi, contatos e mais. Feito offline';

  @override
  String get toolsLockAFile => 'Trancar um arquivo';

  @override
  String get toolsWithAPasswordOpens => 'Com senha. Abre em qualquer lugar com age';

  @override
  String get toolsOpenALockedFile => 'Abrir um arquivo trancado';

  @override
  String get toolsAnyAgeFileSomeone => 'Qualquer arquivo .age que alguém enviou para você';

  @override
  String get toolsWorksOfflineNoContacts => 'Funciona offline · não precisa de contatos';

  @override
  String get toolsUsefulFrom => 'Útil desde';

  @override
  String get toolsTheFirstMinute => 'o primeiro minuto.';

  @override
  String get toolsEverythingHereHappensOn => 'Tudo aqui acontece neste celular. Nada é enviado, e ninguém mais precisa estar no Kryfo.';

  @override
  String get toolsEverythingHereHappensOnDesk => 'Tudo aqui acontece neste computador. Nada é enviado, e ninguém mais precisa estar no Kryfo.';

  @override
  String get toolsPhotoCleaner => 'Limpador de fotos';

  @override
  String get toolsRemovesHiddenInfo => 'Remove informações ocultas (metadados) como lugar, hora e modelo do celular';

  @override
  String get toolsPickAPhotoAnd => 'Escolha uma foto ou vídeo para ver o que ele revela e depois remova tudo com um toque. Você também pode compartilhar um com o Kryfo pela galeria.';

  @override
  String get toolsPickAPhotoAndDesk => 'Escolha uma foto ou vídeo para ver o que ele revela e depois remova tudo com um clique. Você também pode soltar aqui ou colar.';

  @override
  String get toolsPickAPhoto => 'Escolher uma foto';

  @override
  String get toolsVideo => 'Vídeo';

  @override
  String get transportTransport => 'Transporte';

  @override
  String get transportNothingHereLeavesThe => 'Nada daqui sai do celular. É o mesmo estado que o motor usa para decidir o que fazer.';

  @override
  String get transportNothingHereLeavesTheDesk => 'Nada daqui sai do computador. É o mesmo estado que o motor usa para decidir o que fazer.';

  @override
  String get transportStayingAlive => 'Mantendo vivo';

  @override
  String get transportCanSend => 'Pode enviar';

  @override
  String get commonYes => 'Sim';

  @override
  String get transportNotYet => 'Ainda não';

  @override
  String get transportOnline => 'Online';

  @override
  String get transportOffline => 'Offline';

  @override
  String get transportQueuedToSend => 'Na fila para enviar';

  @override
  String get transportOnionPublished => 'Onion publicado';

  @override
  String transportYes(Object uploads) {
    return 'Sim ($uploads)';
  }

  @override
  String transportTryingS(Object pubFor) {
    return 'Tentando há ${pubFor}s';
  }

  @override
  String transportBenchedS(Object r) {
    return 'Em pausa ${r}s';
  }

  @override
  String transportFails(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString falhas',
      one: '$countString falha',
    );
    return '$_temp0';
  }

  @override
  String get transportOk => 'OK';

  @override
  String get transportRelaySubscriptions => 'Inscrições em retransmissores';

  @override
  String get transportLastSent => 'Último envio';

  @override
  String get transportNever => 'Nunca';

  @override
  String transportSAgo(Object sx) {
    return 'há ${sx}s';
  }

  @override
  String get transportLastReceived => 'Último recebimento';

  @override
  String transportSAgo2(Object rx) {
    return 'há ${rx}s';
  }

  @override
  String get transportWithNoContactsThe => 'Sem contatos, o app não se inscreve em nenhum endereço de retransmissor, então nenhuma mensagem consegue chegar até você. Escaneie alguém para resolver.';

  @override
  String get transportWithNoContactsTheDesk => 'Sem contatos, o app não se inscreve em nenhum endereço de retransmissor, então nenhuma mensagem consegue chegar até você. Adicione alguém para resolver.';

  @override
  String get transportSendAnythingWaitingNow => 'Enviar agora o que está esperando';

  @override
  String get transportSending => 'Enviando…';

  @override
  String get transportNothingLeftWaiting => 'Nada mais esperando';

  @override
  String transportStillWaiting(Object count) {
    return 'Ainda esperando: $count';
  }

  @override
  String get transportOff => 'Desligado';

  @override
  String get transportStarting => 'Iniciando';

  @override
  String get transportBootstrapped => 'Inicializado';

  @override
  String get transportPublishingAddress => 'Publicando endereço';

  @override
  String get transportReachable => 'Acessível';

  @override
  String get transportOurRelayOnion => 'Nosso retransmissor (onion)';

  @override
  String get transportNever2 => 'nunca';

  @override
  String get transportJustNow => 'Agora mesmo';

  @override
  String transportMAgo(Object inMinutes) {
    return 'há ${inMinutes}min';
  }

  @override
  String transportHAgo(Object inHours) {
    return 'há ${inHours}h';
  }

  @override
  String transportDAgo(Object inDays) {
    return 'há ${inDays}d';
  }

  @override
  String transportM(Object inMinutes) {
    return '${inMinutes}min';
  }

  @override
  String transportHM(Object inHours, Object d) {
    return '${inHours}h ${d}min';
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
  String get transportYesCheckedJustNow => 'Sim · verificado agora mesmo';

  @override
  String transportNoLast(Object ago) {
    return 'Não · última vez $ago';
  }

  @override
  String get transportLastMessageIn => 'Última mensagem recebida';

  @override
  String get transportBatteryExemption => 'Exceção de bateria';

  @override
  String get transportUnknown => 'Desconhecido';

  @override
  String get transportExempt => 'Com exceção';

  @override
  String get transportNotExemptTapTo => 'Sem exceção · toque para resolver';

  @override
  String get transportProcessUp => 'Processo ativo';

  @override
  String get transportLastStop => 'Última parada';

  @override
  String get transportStopKilled => 'Encerrado à força pelo sistema';

  @override
  String get transportStopLowMemory => 'Pouca memória';

  @override
  String get transportStopCrashed => 'Travou';

  @override
  String get transportStopNotResponding => 'Não respondia';

  @override
  String get transportStopByYou => 'Parado por você';

  @override
  String get transportStopByPhone => 'Parado pelo telefone';

  @override
  String get transportStopBySecurityApp => 'Parado pelo app de segurança';

  @override
  String get transportStopUpdated => 'Atualizado';

  @override
  String get transportStopBySystem => 'Parado pelo sistema';

  @override
  String get transportStopTooMuch => 'Usou demais';

  @override
  String get transportStopPermission => 'Permissão alterada';

  @override
  String get transportStopClosedItself => 'Fechou sozinho';

  @override
  String get transportStopOther => 'Parado';

  @override
  String transportEngine(Object mb, Object mb2) {
    return '$mb · motor $mb2';
  }

  @override
  String get transportLastRelayArrival => 'Última pelo retransmissor';

  @override
  String get transportLastCheckIn => 'Última consulta';

  @override
  String get transportNoneYet => 'Nenhuma ainda';

  @override
  String get transportLastTorReconnect => 'Última reconexão do Tor';

  @override
  String get transportCatchUpByRelay => 'Recuperação via retransmissor';

  @override
  String get transportControlPort => 'Porta de controle';

  @override
  String get transportReconnects => 'Reconexões';

  @override
  String get transportWhyNetwork => 'Mudança de rede';

  @override
  String get transportWhyHand => 'Manual';

  @override
  String get transportWhyRelays => 'Nenhum retransmissor respondeu';

  @override
  String get transportWhyStall => 'Arranque travado';

  @override
  String get transportWhyTorOff => 'O Tor estava desligado';

  @override
  String get transportWhyDialer => 'Nenhum retransmissor em 3 minutos';

  @override
  String get transportWhyOnion => 'De volta ao Onion';

  @override
  String get transportWhyBridges => 'Pontes alteradas';

  @override
  String get transportWhyAuto => 'Automático';

  @override
  String get transportWhyOffline => 'Sem rede';

  @override
  String get transportWhyCircuits => 'Circuitos novos';

  @override
  String get transportWhyOther => 'Outro';

  @override
  String transportDialsTimeouts(int dials, int timeouts) {
    final intl.NumberFormat dialsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String dialsString = dialsNumberFormat.format(dials);
    final intl.NumberFormat timeoutsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String timeoutsString = timeoutsNumberFormat.format(timeouts);

    String _temp0 = intl.Intl.pluralLogic(
      dials,
      locale: localeName,
      other: '$dialsString tentativas',
      one: '$dialsString tentativa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      timeouts,
      locale: localeName,
      other: '$timeoutsString tempos esgotados',
      one: '$timeoutsString tempo esgotado',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get transportJobRuns => 'Execuções';

  @override
  String transportLast(Object jobRuns, Object ago) {
    return '$jobRuns · última $ago';
  }

  @override
  String get transportQuietStretches => 'Períodos de silêncio';

  @override
  String get transportNone => 'Nenhum';

  @override
  String get transportClearThisRecord => 'Limpar este registro';

  @override
  String get transportNothingYetThisProcess => 'Nada ainda neste processo';

  @override
  String transportM2(Object mins) {
    return '${mins}min';
  }

  @override
  String transportHM2(Object mins, Object mins2) {
    return '${mins}h ${mins2}min';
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
      other: 'Recomendado por $countString',
      one: 'Recomendado por',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperAtmosphere => 'Atmosfera';

  @override
  String get wallpaperJustForYouThey => 'Só para você. A pessoa vê o dela.';

  @override
  String get wallpaperYourPhoto => 'Sua foto';

  @override
  String get wallpaperDefault => 'Padrão';

  @override
  String get wallpaperDim => 'Escurecer o papel de parede';

  @override
  String get wallpaperNotSet => 'O papel de parede não foi aplicado. Tente de novo.';

  @override
  String get wallpaperFromYourPhotos => 'Das suas fotos';

  @override
  String get wallpaperKeepIt => 'Manter';

  @override
  String get whyKryfoWhyKryfo => 'Por que o Kryfo';

  @override
  String get whyKryfoKryfoKreeFoGreek => 'Kryfo · KRÍ-fo · do grego, “escondido”.\nUm lugar tranquilo para conversar, feito para que ninguém esteja olhando.';

  @override
  String get whyKryfoRoutedThroughTor => 'Roteado pelo Tor';

  @override
  String get whyKryfoByDefaultEveryMessage => 'Por padrão, toda mensagem passa pelo Tor, uma cadeia de retransmissores. Ninguém, nem nós nem a sua rede, consegue ver com quem você fala ou onde você está.';

  @override
  String get whyKryfoEndToEndEncrypted => 'Criptografado de ponta a ponta';

  @override
  String get whyKryfoMessagesAreSealedWith => 'As mensagens são lacradas com chaves que só você e a pessoa com quem você fala têm. Não conseguimos lê-las.';

  @override
  String get whyKryfoNoServersHoldingYour => 'Nenhum servidor guardando a sua vida';

  @override
  String get whyKryfoNoAccountNoPhone => 'Sem conta, sem número de telefone, sem servidor central guardando suas conversas. Elas ficam neste celular, criptografadas no armazenamento.';

  @override
  String get whyKryfoNoAccountNoPhoneDesk => 'Sem conta, sem número de telefone, sem servidor central guardando suas conversas. Elas ficam neste computador, criptografadas no armazenamento.';

  @override
  String get whyKryfoNothingLeaks => 'Nada vaza';

  @override
  String get whyKryfoNoReceiptsTyping => 'Sem confirmação de leitura e sem enviar sua lista de contatos. Que você está digitando, só a pessoa para quem você escreve vê, direto pelo Tor, nunca por um servidor. A maioria dos apps vaza metadados. O Kryfo é feito para não vazar.';

  @override
  String get whyKryfoVerifyItIsReally => 'Confirme que é mesmo a pessoa';

  @override
  String get whyKryfoCompareASafetyNumber => 'Compare um número de segurança pessoalmente ou por um canal de confiança, para saber que ninguém está se passando pelo seu contato.';

  @override
  String get whyKryfoTheHonestPart => 'A parte honesta';

  @override
  String get whyKryfoKryfoIsPreAlpha => 'O Kryfo está em alfa e não passou por auditoria. A criptografia é real, mas nenhum especialista de fora a verificou ainda, então ainda não dependa dele quando a sua segurança estiver em jogo.';

  @override
  String get cleanerLocation => 'Localização';

  @override
  String get cleanerAlreadyBlankedByAndroid => 'já removida pelo Android';

  @override
  String get cleanerPhoneModel => 'Modelo do celular';

  @override
  String get cleanerTimeTaken => 'Hora da captura';

  @override
  String get cleanerSerialNumber => 'Número de série';

  @override
  String get cleanerOwnerName => 'Nome do dono';

  @override
  String get cleanerHiddenThumbnail => 'Miniatura oculta';

  @override
  String get cleanerContentCredentials => 'Credenciais de conteúdo';

  @override
  String get cleanerHdrLayer => 'Camada HDR';

  @override
  String get cleanerDataAfterThePicture => 'Dados depois da imagem';

  @override
  String cleaner1OtherField(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString outros campos',
      one: '$countString outro campo',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsFourRandomWordsBeat => 'Quatro palavras aleatórias ganham de uma esperta.';

  @override
  String lockWordsTooShortAtLeast(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Curta demais. Pelo menos $countString caracteres.',
      one: 'Curta demais. Pelo menos $countString caractere.',
    );
    return '$_temp0';
  }

  @override
  String get lockWordsWeakWhoeverGetsThe => 'Fraca. Quem pegar o arquivo pode chutar tão rápido quanto quiser.';

  @override
  String get lockWordsFairLongerIsStronger => 'Razoável. Mais longa é mais forte.';

  @override
  String get lockWordsStrongFourRandomWords => 'Forte. Quatro palavras aleatórias ganham de uma esperta.';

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
  String get photoStoryFarFromAnyTown => 'Longe de qualquer cidade';

  @override
  String photoStoryNear(Object where) {
    return 'Perto de $where';
  }

  @override
  String photoStoryAboutKmFrom(Object near, Object where) {
    return 'A cerca de $near km de $where';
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
  String get photoStoryNotAKindKryfo => 'Não é um tipo que o Kryfo consegue ler.';

  @override
  String get photoStorySoItWillNot => 'Então ele não vai chutar.';

  @override
  String get photoStoryThisFileIsDamaged => 'Este arquivo está danificado ou incompleto.';

  @override
  String get photoStoryKryfoCouldNotRead => 'O Kryfo não conseguiu ler até o fim.';

  @override
  String get photoStoryWhereItWasRecorded => 'Onde foi gravado';

  @override
  String get photoStoryWhereItWasTaken => 'Onde foi tirada';

  @override
  String photoStoryLocation(Object coordsLine) {
    return 'Localização: $coordsLine';
  }

  @override
  String photoStoryHeightAboveTheSea(Object fix) {
    return 'Altitude: $fix m';
  }

  @override
  String get photoStoryLocationHiddenByAndroid => 'Localização oculta pelo Android';

  @override
  String get photoStoryAndroidBlanksItWhen => 'O Android remove a localização quando uma foto é escolhida desse jeito. Compartilhar com o Kryfo pela galeria costuma manter. A que está na sua galeria ainda pode ter.';

  @override
  String get photoStoryLocationBlankedByAndroid => 'Localização: removida pelo Android antes de o Kryfo ver';

  @override
  String photoStoryF(Object r) {
    return 'f/$r';
  }

  @override
  String get photoStoryWhatTookIt => 'Com o que foi feita';

  @override
  String photoStoryPhoneOrCamera(Object phone) {
    return 'Celular ou câmera: $phone';
  }

  @override
  String get photoStoryWhenItWasRecorded => 'Quando foi gravado';

  @override
  String get photoStoryToTheSecondWith => 'Até o segundo, com o fuso horário';

  @override
  String get photoStoryToTheSecond => 'Até o segundo';

  @override
  String photoStoryTime(Object dateFormat) {
    return 'Hora: $dateFormat';
  }

  @override
  String get photoStoryLens => 'Lente';

  @override
  String photoStoryLens2(Object lens) {
    return 'Lente: $lens';
  }

  @override
  String get photoStorySoftware => 'Software';

  @override
  String photoStorySoftware2(Object software) {
    return 'Software: $software';
  }

  @override
  String get photoStorySerialNumber => 'Número de série';

  @override
  String photoStorySerialNumber2(Object serial) {
    return 'Número de série: $serial';
  }

  @override
  String get photoStoryOwnerName => 'Nome do dono';

  @override
  String photoStoryOwner(Object r) {
    return 'Dono: $r';
  }

  @override
  String get photoStoryHiddenThumbnail => 'Miniatura oculta';

  @override
  String get photoStoryASmallCopyOf => 'Uma cópia pequena da imagem dentro do arquivo. Pode mostrar o que um corte removeu';

  @override
  String get photoStoryMakerNotes => 'Notas do fabricante';

  @override
  String get photoStoryMakerNotesABlock => 'Notas do fabricante: um bloco que só o fabricante consegue ler';

  @override
  String get photoStoryEditingHistory => 'Histórico de edição';

  @override
  String get photoStoryXmpEditingHistoryAnd => 'XMP: histórico de edição e tags';

  @override
  String get photoStoryCaptions => 'Legendas';

  @override
  String get photoStoryIptcCaptionsAndCredits => 'IPTC: legendas e créditos';

  @override
  String get photoStoryComment => 'Comentário';

  @override
  String get photoStoryAWrittenComment => 'Um comentário escrito';

  @override
  String get photoStoryContentCredentials => 'Credenciais de conteúdo';

  @override
  String get photoStorySecondPicture => 'Segunda imagem';

  @override
  String get photoStoryASecondPictureInside => 'Uma segunda imagem dentro do arquivo';

  @override
  String get photoStoryMotionVideo => 'Vídeo de movimento';

  @override
  String get photoStoryAShortVideoInside => 'Um vídeo curto dentro do arquivo';

  @override
  String get photoStorySaveTime => 'Salvo em';

  @override
  String get photoStoryTheTimeItWas => 'A hora em que foi salvo pela última vez';

  @override
  String get photoStoryTimeStamps => 'Carimbos de hora';

  @override
  String get photoStoryCreationTimeStamps => 'Carimbos de hora da criação';

  @override
  String get photoStoryDataAfterThePicture => 'Dados depois da imagem';

  @override
  String photoStoryDataAfterTheEnd(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dados depois do fim da imagem: $countString bytes',
      one: 'Dados depois do fim da imagem: $countString byte',
    );
    return '$_temp0';
  }

  @override
  String photoStoryTextField(Object k) {
    return 'Campo de texto: $k';
  }

  @override
  String photoStoryVideoTag(Object k) {
    return 'Tag de vídeo: $k';
  }

  @override
  String photoStoryAlso(Object k) {
    return 'Também: $k';
  }

  @override
  String photoStoryCameraSettingsFlashFocus(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ajustes da câmera (flash, foco, exposição)',
      one: '$countString ajuste da câmera (flash, foco, exposição)',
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
      other: 'mais $countString campos',
      one: 'mais $countString campo',
    );
    return '$_temp0';
  }

  @override
  String get photoStoryCameraSettings => 'Ajustes da câmera';

  @override
  String photoStoryAccurateToAbout(Object metres) {
    return 'Precisão de cerca de $metres.';
  }

  @override
  String get photoStoryEnoughToFindThe => 'O suficiente para achar a porta.';

  @override
  String get photoStoryEnoughToFindTheStreet => 'O suficiente para achar a rua.';

  @override
  String get photoStoryEnoughToFindTheArea => 'O suficiente para achar a região.';

  @override
  String get photoStoryItKnowsWhereYou => 'Sabe onde você estava.';

  @override
  String get photoStoryDownToTheBuilding => 'Até o prédio.';

  @override
  String get photoStoryAndroidHidTheLocation => 'O Android escondeu a localização.';

  @override
  String get photoStoryTheOriginalMayStill => 'O original ainda pode ter a localização.';

  @override
  String get photoStoryNoLocationInThis => 'Nenhuma localização neste arquivo.';

  @override
  String get photoStoryItStillSaysPlenty => 'Ainda diz bastante coisa.';

  @override
  String get photoStoryThisOneKnowsNothing => 'Este arquivo não sabe nada.';

  @override
  String get photoStoryNothingToRemove => 'Nada para remover.';

  @override
  String get qrPayloadOpensALink => 'ABRE UM LINK';

  @override
  String qrPayloadOpens(Object host) {
    return 'ABRE $host';
  }

  @override
  String get qrPayloadShowsANote => 'MOSTRA UMA NOTA';

  @override
  String get qrPayloadScanToJoin => 'ESCANEIE PARA ENTRAR';

  @override
  String qrPayloadScanToJoin2(Object oneLine) {
    return 'ESCANEIE PARA ENTRAR · $oneLine';
  }

  @override
  String get qrPayloadANetworkNameIs => 'Um nome de rede tem no máximo 32 caracteres.';

  @override
  String get qrPayloadAWiFiPassword => 'Uma senha de Wi-Fi tem pelo menos 8 caracteres.';

  @override
  String get qrPayloadSavesAContact => 'SALVA UM CONTATO';

  @override
  String get qrPayloadWritesAnEmail => 'ESCREVE UM E-MAIL';

  @override
  String get qrPayloadThatDoesNotLook => 'Isso não parece um endereço de e-mail.';

  @override
  String get qrPayloadCallsANumber => 'LIGA PARA UM NÚMERO';

  @override
  String get qrPayloadWritesAText => 'ESCREVE UM SMS';

  @override
  String get qrPayloadOpensAMap => 'ABRE UM MAPA';

  @override
  String get qrPayloadLatitudeRunsFrom90 => 'A latitude vai de -90 a 90, a longitude de -180 a 180.';

  @override
  String get qrPayloadPayThisAddress => 'PAGA PARA ESTE ENDEREÇO';

  @override
  String get qrPayloadABitcoinAddressIs => 'Um endereço bitcoin só tem letras e números.';

  @override
  String get qrPayloadTheAmountIsIn => 'O valor é em BTC, com até 8 casas decimais.';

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
      other: 'mais $restString pessoas',
      one: 'mais $restString pessoa',
    );
    return '$names, $names2 e $_temp0 que você conhece';
  }

  @override
  String vouchTextVouchedBy(Object vouchNames) {
    return 'Recomendado por $vouchNames';
  }

  @override
  String vouchTextIntroducedBy(Object vouchNames) {
    return 'Apresentado por $vouchNames';
  }

  @override
  String vouchTextThisSharesSAddress(Object a, Object b) {
    return 'Isso compartilha o endereço de $a com $b';
  }

  @override
  String get bootFailedKryfoCouldNotStart => 'O Kryfo não conseguiu iniciar';

  @override
  String get bootFailedThisIsAFault => 'Isto é uma falha neste aparelho, não na rede. O Tor não tem nada a ver com isso.';

  @override
  String get bootFailedKeysDidNotAnswer => 'O armazenamento de chaves do seu celular parou de responder. Fechar e reabrir o Kryfo costuma resolver.';

  @override
  String get bootFailedKeysDidNotAnswerDesk => 'O armazenamento de chaves deste computador parou de responder. Fechar e reabrir o Kryfo costuma resolver.';

  @override
  String get bootFailedCloseAndReopen => 'Fechar e reabrir o Kryfo';

  @override
  String get bootFailedStillStuck => 'Se tentar de novo não ajudar';

  @override
  String get bootFailedRestoreBackup => 'Restaurar um backup';

  @override
  String get bootFailedStartFresh => 'Começar do zero';

  @override
  String get bootFailedStartFreshTitle => 'Começar do zero?';

  @override
  String get bootFailedStartFreshLine => 'Isso apaga tudo o que o Kryfo guarda neste celular: conversas, contatos, mídia, conversas ocultas e suas três palavras. Um arquivo de backup salvo em outro lugar não é afetado.';

  @override
  String get bootFailedStartFreshLineDesk => 'Isso apaga tudo o que o Kryfo guarda neste computador: conversas, contatos, mídia, conversas ocultas e suas três palavras. Um arquivo de backup salvo em outro lugar não é afetado.';

  @override
  String get bootFailedStartFreshNext => 'Continuar';

  @override
  String get bootFailedStartFreshSure => 'Apagar tudo neste celular?';

  @override
  String get bootFailedStartFreshSureDesk => 'Apagar tudo neste computador?';

  @override
  String get bootFailedStartFreshSureLine => 'Isso não pode ser desfeito. O Kryfo fecha e abre de novo como se tivesse acabado de ser instalado.';

  @override
  String get bootFailedStartFreshYes => 'Apagar e começar do zero';

  @override
  String get kryfoLinkTextThatLinkIsNot => 'Esse link não é um que o Kryfo consegue ler';

  @override
  String kryfoLinkTextAdd(Object who) {
    return 'Adicionar $who?';
  }

  @override
  String kryfoLinkTextThisIsAnInvite(Object who) {
    return 'Este é um convite para conversar com $who. Só adicione se você souber de onde o link veio.';
  }

  @override
  String get kryfoLinkTextAddThem => 'Adicionar';

  @override
  String get kryfoLinkTextNotNow => 'Agora não';

  @override
  String kryfoLinkTextYouAlreadyHave(Object who) {
    return 'Você já tem $who';
  }

  @override
  String kryfoLinkTextSomeoneElse(Object who) {
    return 'Você chama alguém das suas conversas de $who. Este link é de outra pessoa. Só adicione se você souber de onde ele veio.';
  }

  @override
  String kryfoLinkTextJoin(Object roomName) {
    return 'Entrar em $roomName';
  }

  @override
  String get kryfoLinkTextKryfoLink => 'Link do Kryfo';

  @override
  String kryfoLinkTextAdd2(Object who) {
    return 'Adicionar $who';
  }

  @override
  String get kryfoLinkTextBurnerRoom => 'Sala temporária';

  @override
  String get kryfoLinkTextThisRoomHasClosed => 'Esta sala foi fechada';

  @override
  String kryfoLinkTextClosesIn(Object time) {
    return 'Fecha em $time';
  }

  @override
  String kryfoLinkTextClosesInUpTo(int cap, Object time) {
    final intl.NumberFormat capNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String capString = capNumberFormat.format(cap);

    String _temp0 = intl.Intl.pluralLogic(
      cap,
      locale: localeName,
      other: 'Fecha em $time · até $capString',
    );
    return '$_temp0';
  }

  @override
  String get kryfoLinkTextJoin2 => 'Entrar';

  @override
  String get kryfoLinkTextYouJoinUnderA => 'Você entra com uma chave feita para esta sala. Ninguém nela vê as suas três palavras.';

  @override
  String get linkStubFetchedOverTorBy => 'Buscado via Tor · pelo seu aparelho';

  @override
  String get linkStubFetchedOverTorByTheirDevice => 'Buscado via Tor · pelo aparelho da pessoa';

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
  String get mediaBubblesFile => 'ARQUIVO';

  @override
  String get mediaBubblesAudioUnavailable => 'Áudio indisponível';

  @override
  String get mediaBubblesHidden => 'Oculto';

  @override
  String get mediaBubblesPlaying => 'Reproduzindo';

  @override
  String get mediaBubblesSendPhoto => 'Enviar foto';

  @override
  String get mediaBubblesAddACaption => 'Adicionar uma legenda…';

  @override
  String get motionStandby => 'EM ESPERA';

  @override
  String get motionConnecting => 'CONECTANDO';

  @override
  String get motionBuilding => 'MONTANDO';

  @override
  String get motionPublishing => 'PUBLICANDO';

  @override
  String get motionReady => 'PRONTO';

  @override
  String get motionPreparingToConnect => 'Preparando para conectar';

  @override
  String get motionFindingAPrivatePath => 'Procurando um caminho privado';

  @override
  String get motionCarvingThePath => 'Abrindo o caminho';

  @override
  String get motionAnnouncingYourArrival => 'Anunciando sua chegada';

  @override
  String get motionYouReAnonymous => 'Você está no anonimato';

  @override
  String get motionReadyToChat => 'Pronto para conversar';

  @override
  String get motionTorIsStartingIn => 'O Tor está iniciando em segundo plano. Este gráfico se acende conforme a conexão se forma.';

  @override
  String get motionMakingAFreshRoute => 'Criando uma rota nova por retransmissores anônimos.';

  @override
  String get motionBouncingThroughRelaysSo => 'Passando por retransmissores para que ninguém consiga rastrear isto até você.';

  @override
  String get motionTellingTheNetworkYou => 'Avisando a rede que você está online, sem revelar onde.';

  @override
  String get motionYourIpIsHidden => 'Seu IP está oculto. Só quem tem o seu Kryfo consegue falar com você.';

  @override
  String get motionAddressFinishing => 'As mensagens já saem pelo Tor. Seu endereço privado termina de ficar pronto em segundo plano.';

  @override
  String get motionBuilding2 => 'montando';

  @override
  String get motionOpen => 'aberto';

  @override
  String get motionLive => 'ativo';

  @override
  String motionCircuit(Object circuit) {
    return 'Circuito · *$circuit*';
  }

  @override
  String get motionDelivered => 'Entregue';

  @override
  String get motionSent => 'Enviado';

  @override
  String get motion1Hop => '1 salto';

  @override
  String get motion3Hops => '3 saltos';

  @override
  String get movedStripThisKryfoHasMoved => 'Este Kryfo mudou para outro aparelho. Nada enviado daqui chega a ninguém.';

  @override
  String get navBarChats => 'Conversas';

  @override
  String get navBarTools => 'Ferramentas';

  @override
  String get navBarSupport => 'Apoiar';

  @override
  String get navBarMe => 'Eu';

  @override
  String get pairCodePanelPuttingYourInviteIn => 'Preparando seu convite';

  @override
  String get pairCodePanelYourInviteIsNot => 'Seu convite ainda não está pronto';

  @override
  String get pairCodePanelWorking => 'Trabalhando';

  @override
  String get pairCodePanelBurned => 'Esse código sumiu. Crie um novo quando a pessoa estiver pronta.';

  @override
  String get pairCodePanelCodeCopied => 'Código copiado';

  @override
  String pairCodePanelBurnsIn(Object mm, Object ss) {
    return 'Some em $mm:$ss';
  }

  @override
  String get pairCodePanelTheyTapAddChoose => 'A pessoa toca em adicionar, escolhe código e digita estes números.';

  @override
  String pinsPinnedMessages(Object count) {
    return 'Mensagens fixadas · $count';
  }

  @override
  String get pinsPinnedMessages2 => 'Mensagens fixadas';

  @override
  String get pinsPhoto => 'Foto';

  @override
  String get pinsVoiceMessage => 'Mensagem de voz';

  @override
  String get pinsMessage => 'Mensagem';

  @override
  String pinsToday(Object hm) {
    return 'Hoje · $hm';
  }

  @override
  String get pinsPinned => 'Fixada';

  @override
  String pinsOf(Object pinsLength, Object kMaxPins) {
    return '$pinsLength de $kMaxPins';
  }

  @override
  String get pinsNothingPinnedHereYet => 'Nada fixado aqui ainda. Segure uma mensagem e escolha Fixar, e ela fica aqui esperando por todos na conversa.';

  @override
  String get pinsJump => 'Ir';

  @override
  String get pinsUnpin => 'Desafixar';

  @override
  String previewStripFetchedOverTor(Object domainOf) {
    return '$domainOf · buscado pelo Tor';
  }

  @override
  String get previewStripDropThePreview => 'Tirar a prévia';

  @override
  String get previewStripAddPreview => 'Adicionar prévia';

  @override
  String get previewStripFetchingOverTor => 'Buscando pelo Tor…';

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
  String get torBootSplashNoShortcutsNoTraces => 'Sem atalhos, sem rastros';

  @override
  String get torBootSplashTheNetworkThatKeeps => 'A rede que protege sua privacidade está esquentando';

  @override
  String get torBootSplashMadeOnThisPhone => 'Feito neste celular. Nada é enviado para lugar nenhum.';

  @override
  String get torBootSplashMadeOnThisPhoneDesk => 'Feito neste computador. Nada é enviado para lugar nenhum.';

  @override
  String get torBootSplashFirstLaunchTakesA => 'A primeira abertura leva um momento · só na inicialização';

  @override
  String get torBootSplashTakingLonger => 'Isso está demorando mais que o normal';

  @override
  String get torBootSplashHopEntry => 'Entrada';

  @override
  String get torBootSplashHopMiddle => 'Meio';

  @override
  String get torBootSplashHopExit => 'Saída';

  @override
  String get videoBubbleNothingHereOpensThat => 'Nada aqui abre isso · compartilhando no lugar';

  @override
  String videoBubbleMb(Object b) {
    return '$b MB';
  }

  @override
  String videoBubbleKb(Object b) {
    return '$b KB';
  }

  @override
  String get videoBubbleVideo => 'Vídeo';

  @override
  String get notificationsChannelName => 'Mensagens';

  @override
  String get cameraClose => 'Fechar';

  @override
  String get cameraFlash => 'Flash';

  @override
  String get cameraPhoto => 'Foto';

  @override
  String get cameraVideo => 'Vídeo';

  @override
  String get cameraRetake => 'Refazer';

  @override
  String get seenIntroductions => 'Apresentações';

  @override
  String get donateAddress => 'Endereço';

  @override
  String get donateCopy => 'Copiar';

  @override
  String get donateDone => 'Pronto';

  @override
  String get donateTierSupporter => 'Apoiador';

  @override
  String get donateTierPatron => 'Mecenas';

  @override
  String get donateTierGuardian => 'Guardião';

  @override
  String get chatBlock => 'Bloquear';

  @override
  String get chatDecline => 'Recusar';

  @override
  String get chatAccept => 'Aceitar';

  @override
  String get bridgesConnecting => 'Conectando';

  @override
  String get restoreMade => 'Criado';

  @override
  String get restoreContacts => 'Contatos';

  @override
  String get restoreMessages => 'Mensagens';

  @override
  String get restoreAttachments => 'Anexos';

  @override
  String get restoreHiddenChats => 'Conversas ocultas';

  @override
  String get restoreHiddenFollow => 'Suas conversas ocultas, com um novo PIN das conversas ocultas que você vai escolher no final.';

  @override
  String get restoreChooseHiddenPin => 'Este backup guarda conversas ocultas. Escolha um PIN das conversas ocultas para elas.';

  @override
  String get restoreHiddenLockFirst => 'As conversas ocultas precisam do bloqueio do app, então o Kryfo ganha primeiro um PIN próprio.';

  @override
  String get profileIdentity => 'Identidade';

  @override
  String get avatarPickerShape => 'Forma';

  @override
  String get avatarPickerColour => 'Cor';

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
  String get avatarPickerYourInitial => 'Sua inicial';

  @override
  String get transportStatus => 'Status';

  @override
  String get transportBootstrap => 'Inicialização';

  @override
  String get transportNetwork => 'Rede';

  @override
  String get transportConnectivity => 'Conectividade';

  @override
  String get transportRelays => 'Retransmissores';

  @override
  String get transportTraffic => 'Tráfego';

  @override
  String get transportContacts => 'Contatos';

  @override
  String get transportKnown => 'Conhecidos';

  @override
  String get transportListening => 'Escutando';

  @override
  String get transportMemory => 'Memória';

  @override
  String get settingsConnected => 'Conectado';

  @override
  String get settingsOn => 'Ativado';

  @override
  String get settingsOff => 'Desativado';

  @override
  String get settingsPaused => 'Pausado';

  @override
  String get settingsCoverFast => 'Pausado no modo rápido';

  @override
  String get settingsCoverAlwaysOn => 'Requer Sempre ativo';

  @override
  String get settingsCoverSaver => 'Pausado com Economia de dados';

  @override
  String get settingsCoverPush => 'Pausado por um tempo após o push';

  @override
  String get settingsCoverOffline => 'Pausado sem conexão';

  @override
  String get settingsCoverStarting => 'Iniciando…';

  @override
  String get settingsCoverStartingLine => 'Aguardando nossos servidores ficarem prontos';

  @override
  String get coverInfoLabel => 'Sobre o tráfego de cobertura leve';

  @override
  String get coverInfoBody => 'Envia pequenas mensagens de preenchimento para a sua própria caixa de entrada enquanto você usa o Kryfo, para que suas mensagens reais sejam mais difíceis de identificar.';

  @override
  String get coverInfoRunsWhen => 'Funciona quando:';

  @override
  String get coverInfoPrivate => 'O modo Privado está ativo';

  @override
  String get coverInfoSaverOff => 'A Economia de dados está desativada';

  @override
  String get coverInfoOpen => 'O Kryfo está aberto (ou na bandeja no PC)';

  @override
  String get coverInfoGotIt => 'Entendi';

  @override
  String get coverInfoMet => 'Sim';

  @override
  String get coverInfoNotMet => 'Agora não';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsPrivacy => 'Privacidade';

  @override
  String get settingsSecurity => 'Segurança';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get settingsProtectBackup => 'Backup';

  @override
  String get settingsBackupNotYet => 'Ainda não';

  @override
  String get settingsBackupToday => 'Hoje';

  @override
  String get settingsBackupYesterday => 'Ontem';

  @override
  String settingsBackupDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Há $count dias',
      one: 'Há $count dia',
    );
    return '$_temp0';
  }

  @override
  String get settingsVoice => 'Voz';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get wallpaperGradients => 'Gradientes';

  @override
  String get wallpaperPatterns => 'Padrões';

  @override
  String get wallpaperMoods => 'Climas';

  @override
  String get confirmSheetKeep => 'Manter';

  @override
  String get confirmSheetSave => 'Salvar';

  @override
  String get confirmSheetCancel => 'Cancelar';

  @override
  String get bridgesFoundAVolunteer => 'Voluntário encontrado, conectando';

  @override
  String get bridgesScanABridgeCode => 'Escanear um código de ponte';

  @override
  String get settingsBridgesForNetworksThat => 'Pontes, para redes que bloqueiam o Tor';

  @override
  String get bridgesCouldNotReachTheTor => 'Não deu para falar com o Projeto Tor';

  @override
  String get torBootSplashConnect => 'Conectar';

  @override
  String get bridgesOffline => 'Offline';

  @override
  String get bridgesNothingGotThrough => 'Nada conseguiu passar';

  @override
  String get bridgesPasteABridge => 'Colar uma ponte';

  @override
  String get bridgesKryfoCanAskThe => 'O Kryfo pode pedir uma ponte ao Projeto Tor para contornar o bloqueio.';

  @override
  String get bridgesNotNeededRightNow => 'Não é necessário agora';

  @override
  String get bridgesBuiltInBridges => 'Pontes integradas';

  @override
  String get bridgesKryfoCanGetAround => 'O Kryfo agora consegue contornar bloqueios ao Tor';

  @override
  String get bridgesThatSNotABridge => 'Isso não é uma linha de ponte';

  @override
  String get transportBridgeError => 'Último erro';

  @override
  String get bridgesDirect => 'Direto';

  @override
  String get bridgesAskingTheTorProject => 'Perguntando ao Projeto Tor o que funciona aqui…';

  @override
  String get bridgesNoneOfTheseAre => 'Nenhuma destas é uma linha de ponte que o Kryfo entende.';

  @override
  String get bridgesAutomatic => 'Automático';

  @override
  String get bridgesStraightToTor => 'Direto para o Tor, sem precisar de ponte';

  @override
  String get bridgesKryfoConnectsAsSoon => 'O Kryfo se conecta assim que você voltar a ficar online.';

  @override
  String get bridgesMore => 'Mais';

  @override
  String bridgesTryingAnotherWayOf(String attempt, String attempts) {
    return 'Tentando outro jeito… ($attempt de $attempts)';
  }

  @override
  String get bridgesLookingForAVolunteer => 'Procurando um voluntário';

  @override
  String get bridgesFastestWhereTorIsnt => 'O mais rápido onde o Tor não está bloqueado. O Kryfo nunca se conecta fora do Tor.';

  @override
  String get transportBridgePhase => 'Fase';

  @override
  String get bridgesAsleepBetweenCheckIns => 'Em repouso entre consultas';

  @override
  String get bridgesThroughABridge => 'Por uma ponte';

  @override
  String get bridgesAskingForAFreshBridge => 'Pedindo ao Projeto Tor uma ponte nova';

  @override
  String get bridgesBuiltIn => 'integrada';

  @override
  String get bridgesPasteOrScanALineDesk => 'Cole uma linha do Projeto Tor ou de alguém em quem você confia.';

  @override
  String get bridgesDetails => 'Detalhes';

  @override
  String get transportBridgeMode => 'Pontes';

  @override
  String get bridgesYourBridgeCouldNot => 'Sua ponte não conseguiu iniciar';

  @override
  String get bridgesKryfoStaysOfflineRather => 'O Kryfo fica offline em vez de se conectar sem ela.';

  @override
  String get bridgesSignInToThisWifi => 'Faça login neste Wi-Fi';

  @override
  String get bridgesThisNetworkWantsA => 'Esta rede pede um login primeiro. Assim que você entrar, o Kryfo se conecta.';

  @override
  String get bridgesThisNetworkWantsADesk => 'Esta rede pede um login primeiro. Entre pelo navegador ou confira a conexão de rede do computador. Assim que você entrar, o Kryfo se conecta.';

  @override
  String get bridgesWaitingForWifiSignIn => 'Aguardando login no Wi-Fi';

  @override
  String get bridgesOpenWifiSettings => 'Abrir configurações de Wi-Fi';

  @override
  String get bridgesUsingBuiltIn => 'Usando pontes integradas';

  @override
  String get bridgesUsingSnowflake => 'Usando Snowflake';

  @override
  String get bridgesUsingTorProject => 'Usando pontes do Projeto Tor';

  @override
  String get bridgesBridgeRemoved => 'Ponte removida';

  @override
  String get bridgesUndo => 'Desfazer';

  @override
  String bridgesRemoveBridgeN(String n) {
    return 'Remover ponte $n';
  }

  @override
  String get bridgesTurnOnAutomatic => 'Ativar automático';

  @override
  String get bridgesPasteABridgeLine => 'Cole uma linha de ponte';

  @override
  String get bridgesInUse => 'Em uso';

  @override
  String get bridgesPasteTheLineThey => 'Cole uma linha de ponte ou escaneie o código dela. Use linhas do Projeto Tor ou de pessoas que você conhece.';

  @override
  String get bridgesYouReOnAMode => 'Seu modo não usa o Tor. Estas opções valem quando você voltar para ele.';

  @override
  String get bridgesPasteOrScanALine => 'Cole ou escaneie uma linha do Projeto Tor ou de alguém em quem você confia.';

  @override
  String get bridgesNothingYet => 'Nada ainda';

  @override
  String get torBootSplashIfTorIsBlocked => 'Se o Tor estiver bloqueado ou vigiado onde você está, o Kryfo pode iniciar por uma ponte.';

  @override
  String get bridgesScanACode => 'Escanear um código';

  @override
  String get bridgesSwitchToAutomatic => 'Mudar para automático';

  @override
  String get bridgesClockWrong => 'A data ou a hora do seu celular parece errada';

  @override
  String get bridgesClockWrongDesk => 'A data ou a hora do seu computador parece errada';

  @override
  String get bridgesClockWrongFix => 'Corrija nas configurações do celular.';

  @override
  String get bridgesClockWrongFixDesk => 'Corrija nas configurações do computador.';

  @override
  String get torBootSplashTorIsBlockedHere => 'Aqui o Tor está bloqueado ou vigiado';

  @override
  String get torBootSplashStartThroughABridge => 'Iniciar por uma ponte';

  @override
  String get torBootSplashNeverTriesTorPlainly => 'Aqui o Kryfo nunca tenta o Tor diretamente. Ele encontra uma ponte que funcione, ou você escolhe a sua na próxima tela.';

  @override
  String get bridgesTryingAnotherWay => 'Tentando outro jeito…';

  @override
  String get bridgesFindingAWayIn => 'Procurando um jeito de entrar…';

  @override
  String get bridgesGoesThroughAVolunteer => 'Passa pelo computador de um voluntário. Difícil de bloquear, lento para começar.';

  @override
  String get bridgesTorSeemsBlocked => 'Parece que o Tor está bloqueado nesta rede';

  @override
  String get bridgesTorIsBlockedOnThis => 'O Tor está bloqueado nesta rede';

  @override
  String bridgesKryfoCouldNotRead(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O Kryfo não conseguiu ler $countString destas linhas',
      one: 'O Kryfo não conseguiu ler $countString destas linhas',
    );
    return '$_temp0';
  }

  @override
  String get bridgesTorNoBridge => 'Tor, sem ponte';

  @override
  String get bridgesKryfoFindsAWay => 'O Kryfo encontra um jeito que funcione onde você está.';

  @override
  String get bridgesTorVpnLine => 'Dentro de uma VPN do Tor como o Orbot, o Kryfo começa por uma ponte.';

  @override
  String get bridgesThisBridgeIsnTGetting => 'Esta ponte não está conseguindo passar';

  @override
  String get bridgesBridgesTheTorProject => 'Pontes que o Projeto Tor passou para você antes.';

  @override
  String get bridgesConnectingDots => 'Conectando…';

  @override
  String get bridgesNotNow => 'Agora não';

  @override
  String get bridgesObfs4BridgesThatCome => 'Pontes que vêm com o Kryfo (obfs4). Rápidas de testar, muitas vezes bloqueadas.';

  @override
  String get bridgesYourNetworkMayBe => 'Sua rede pode estar limitada';

  @override
  String get bridgesCheckingForMessages => 'Verificando mensagens…';

  @override
  String get bridgesSavedLines => 'Linhas salvas';

  @override
  String get bridgesPasteTheLineTheyDesk => 'Cole uma linha de ponte. Use linhas do Projeto Tor ou de pessoas que você conhece.';

  @override
  String get bridgesPastedLower => 'colada';

  @override
  String get bridgesAlmostThere => 'Quase lá';

  @override
  String get bridgesUseThisBridge => 'Usar esta ponte';

  @override
  String bridgesUseTheseBridges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usar estas $countString pontes',
    );
    return '$_temp0';
  }

  @override
  String get transportBridgeMethod => 'Método';

  @override
  String get bridgesPointAtTheBridge => 'Aponte para o código QR da ponte';

  @override
  String get bridgesConnectingThroughYourBridge => 'Conectando pela sua ponte…';

  @override
  String get bridgesThisLineIsTooLong => 'Esta linha é longa demais para o Tor.';

  @override
  String get bridgesAutomaticFindsAWay => 'O Automático encontra um jeito sozinho quando o Tor está bloqueado. Para achar uma ponte, o Kryfo pode perguntar ao Projeto Tor, se você concordar.';

  @override
  String get bridgesFromTheTorProjectLower => 'do Projeto Tor';

  @override
  String get bridgesBridgesGoDeadWithout => 'As pontes podem parar de funcionar sem aviso. O Automático pode encontrar outro jeito.';

  @override
  String get bridgesWhenTorIsBlockedAutomatic => 'Quando o Tor está bloqueado, o Automático pergunta ao Projeto Tor o que funciona no seu país.';

  @override
  String get bridgesPlainAdvice => 'O Kryfo escolhe as pontes automaticamente. Snowflake e WebTunnel funcionam na maioria dos lugares. Se uma não conectar, tente outra, pegue uma ponte privada do Projeto Tor ou peça uma linha de ponte a um amigo.';

  @override
  String get bridgesPrivateHint => 'Não conecta automaticamente? Pegue uma ponte privada do Projeto Tor e cole abaixo.';

  @override
  String get bridgesPrivateWebsite => 'Site';

  @override
  String get bridgesPrivateEmail => 'E-mail';

  @override
  String get bridgesPrivateEmailFrom => 'Envie do Gmail ou do Riseup';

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
  String get bridgesWatchedTitle => 'Minha rede é vigiada';

  @override
  String get bridgesWatchedLine => 'O Kryfo nunca tenta o Tor sem uma ponte.';

  @override
  String get bridgesWatchedFastCost => 'Sua rede pode ver que você usa o Kryfo.';

  @override
  String get bridgesWatchedDirectCost => 'Sua rede pode ver que você usa o Tor.';

  @override
  String get bridgesWatchedNowAuto => 'Agora no Automático, então o Tor sempre começa por uma ponte';

  @override
  String get bridgesAskTorProject => 'Perguntar ao Projeto Tor';

  @override
  String get bridgesTooLongForTor => 'Longa demais para o Tor';

  @override
  String bridgesMethodFrom(String method, String from) {
    return '$method, $from';
  }

  @override
  String get bridgesKryfoCanTUseThis => 'O Kryfo não consegue usar esta linha';

  @override
  String get bridgesTryAutomatic => 'Testar automático';

  @override
  String get bridgesNoInternet => 'Sem internet';

  @override
  String get bridgesConnection => 'Conexão';

  @override
  String get bridgesGetABridge => 'Obter uma ponte';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageMatchPhone => 'Igual ao celular';

  @override
  String get languageMatchPhoneDesk => 'Igual ao sistema';

  @override
  String languageMatchPhoneValue(Object language) {
    return 'Igual ao celular ($language)';
  }

  @override
  String languageMatchPhoneValueDesk(Object language) {
    return 'Igual ao sistema ($language)';
  }

  @override
  String get languageRedrawLine => 'O Kryfo se redesenha no novo idioma e abre nas suas conversas.';

  @override
  String languageButton(Object language) {
    return 'Idioma: $language';
  }

  @override
  String get androidServiceTitle => 'O Kryfo está ativo';

  @override
  String get androidServiceText => 'Sua linha criptografada fica aberta para as mensagens chegarem';

  @override
  String get androidChannelName => 'Mantendo a conexão';

  @override
  String get androidChannelDescription => 'Mantém o Kryfo conectado para que mensagens criptografadas cheguem enquanto ele está fechado. Desativar isto interrompe a entrega.';

  @override
  String get videoViewerPlay => 'Reproduzir';

  @override
  String get videoViewerPause => 'Pausar';

  @override
  String get videoViewerPlayAgain => 'Reproduzir de novo';

  @override
  String get videoViewerCannotPlay => 'Este celular não consegue reproduzir este vídeo aqui.';

  @override
  String get videoViewerCannotPlayDesk => 'Este computador não consegue reproduzir este vídeo aqui.';

  @override
  String get videoViewerOpenElsewhere => 'Abrir em outro app';

  @override
  String get photoKnowsLookedFor => 'Procuramos';

  @override
  String get photoKnowsNotInIt => 'Não tem';

  @override
  String get languageNameEn => 'Inglês';

  @override
  String get languageNameDe => 'Alemão';

  @override
  String get languageNameFr => 'Francês';

  @override
  String get languageNameEs => 'Espanhol';

  @override
  String get languageNamePt => 'Português (Brasil)';

  @override
  String get languageNameIt => 'Italiano';

  @override
  String get languageNameRu => 'Russo';

  @override
  String get languageNameUk => 'Ucraniano';

  @override
  String get languageNameTr => 'Turco';

  @override
  String get languageNameZh => 'Chinês (simplificado)';

  @override
  String get languageNameZhHant => 'Chinês (tradicional)';

  @override
  String get languageNameVi => 'Vietnamita';

  @override
  String get languageNameId => 'Indonésio';

  @override
  String get languageNameFa => 'Persa';

  @override
  String get languageNameAr => 'Árabe';

  @override
  String get languageNameHi => 'Hindi';

  @override
  String get languageNamePl => 'Polonês';

  @override
  String get languageNameJa => 'Japonês';

  @override
  String get languageNameKo => 'Coreano';

  @override
  String get languageNameBn => 'Bengali';

  @override
  String get languageNameMy => 'Birmanês';

  @override
  String get languageNameUr => 'Urdu';

  @override
  String get languageNameAm => 'Amárico';

  @override
  String get languageLaterLine => 'Você pode mudar isso quando quiser nas configurações.';

  @override
  String get plusAdd => 'Adicionar à conversa';

  @override
  String get plusPhotos => 'Fotos e vídeos';

  @override
  String get plusFile => 'Arquivo';

  @override
  String get plusIntroduce => 'Apresentar alguém';

  @override
  String get plusSendFile => 'Enviar um arquivo';

  @override
  String get pollAttach => 'Enquete';

  @override
  String get pollNewTitle => 'Nova enquete';

  @override
  String get pollQuestionHint => 'Pergunte algo ao grupo';

  @override
  String get pollOptionsLabel => 'Opções';

  @override
  String pollOptionHint(Object n) {
    return 'Opção $n';
  }

  @override
  String get pollAddOption => 'Adicionar opção';

  @override
  String get pollMaxLine => 'No máximo doze opções.';

  @override
  String get pollMultiple => 'Várias respostas';

  @override
  String get pollMultipleLine => 'Dá para escolher mais de uma.';

  @override
  String get pollSend => 'Enviar enquete';

  @override
  String get pollKind => 'Enquete';

  @override
  String get pollKindMulti => 'Enquete · várias respostas';

  @override
  String get pollKindClosed => 'Resultado final';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votos',
      one: '$count voto',
      zero: 'Nenhum voto ainda',
    );
    return '$_temp0';
  }

  @override
  String get pollVote => 'Votar';

  @override
  String get pollTakeBack => 'Retirar meu voto';

  @override
  String get pollClose => 'Encerrar enquete';

  @override
  String get pollCloseTitle => 'Encerrar esta enquete?';

  @override
  String get pollCloseLine => 'Todos veem o resultado final, e ninguém pode votar depois disso.';

  @override
  String get pollCloseYes => 'Encerrar';

  @override
  String pollPreview(Object question) {
    return 'Enquete: $question';
  }

  @override
  String get pollWhoVoted => 'Quem votou';

  @override
  String get pollNobody => 'Ninguém ainda';

  @override
  String get pollYou => 'Você';

  @override
  String pollOptionA11y(Object option, Object share) {
    return '$option, $share';
  }

  @override
  String get pollPickOne => 'Escolha uma';

  @override
  String get pollPickSeveral => 'Escolha uma ou mais';

  @override
  String get searchHint => 'Pesquisar conversas e mensagens';

  @override
  String get searchFilterAll => 'Tudo';

  @override
  String get searchFilterPhotos => 'Fotos';

  @override
  String get searchFilterVideos => 'Vídeos';

  @override
  String get searchFilterFiles => 'Arquivos';

  @override
  String get searchFilterLinks => 'Links';

  @override
  String get searchChats => 'Conversas';

  @override
  String get searchMessages => 'Mensagens';

  @override
  String get searchIntroTitle => 'Pesquise nas suas conversas';

  @override
  String get searchIntroLine => 'Nomes, palavras, fotos, arquivos e links. A pesquisa acontece neste celular e não envia nada a lugar nenhum.';

  @override
  String get searchIntroLineDesk => 'Nomes, palavras, fotos, arquivos e links. A pesquisa acontece neste computador e não envia nada a lugar nenhum.';

  @override
  String get searchNothing => 'Nada encontrado';

  @override
  String get searchNothingLine => 'Tente outra palavra ou outro filtro.';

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
      other: 'mais $count',
      one: 'mais $count',
    );
    return '$_temp0';
  }

  @override
  String searchFilling(Object share) {
    return 'Adicionando mensagens antigas · $share';
  }

  @override
  String get searchClear => 'Limpar';

  @override
  String get handleShowInSearch => 'Mostrar-me na pesquisa';

  @override
  String handleShownAs(Object name) {
    return 'Aparece como $name';
  }

  @override
  String get handleNameInSearch => 'Nome na pesquisa';

  @override
  String get handleNameInSearchLine => 'Opcional. Aparece ao lado do seu nome de usuário quando alguém pesquisa. Qualquer pessoa pode encontrar este nome de usuário e te mandar mensagem.';

  @override
  String get handleNameHint => 'Seu nome, ou deixe em branco';

  @override
  String get handleShowMe => 'Mostrar-me';

  @override
  String get handleSearchOff => 'Você saiu da pesquisa';

  @override
  String handleSearchOn(Object handle) {
    return 'Você está na pesquisa como @$handle';
  }

  @override
  String get handleRegistryFailed => 'Não foi possível falar com o registro.\nTente de novo em um minuto.';

  @override
  String get handleStillReaching => 'Ainda falando com o registro.\nPelo Tor isso pode demorar um pouco.';

  @override
  String get handleSearchNeedsTor => 'A busca por nome de usuário precisa do Tor. Enquanto isso, adicione por QR ou link.';

  @override
  String get handleNeedsTor => 'Os nomes de usuário passam pelo Tor.\nFuncionam assim que o Tor se conectar.';

  @override
  String get handleRegistryBusy => 'O registro está ocupado.\nTente de novo em um minuto.';

  @override
  String get handleRefusedFull => 'O registro recusou: está cheio agora.';

  @override
  String get handleRefusedOlder => 'O registro recusou: já tem uma mudança mais recente.\nConfira o relógio e tente de novo.';

  @override
  String get handleRefusedBadInvite => 'O registro recusou: não conseguiu ler o seu convite.';

  @override
  String get handleRefusedNotYourInvite => 'O registro recusou: o convite não é da sua chave.';

  @override
  String get handleRefusedUpdate => 'O registro recusou: esta versão do Kryfo é antiga demais.\nAtualize o Kryfo para usar nomes de usuário.';

  @override
  String get handleRefused => 'O registro recusou.';

  @override
  String get handleGetABridge => 'Obter uma ponte';

  @override
  String get handleCheckClock => 'Confira a data e a hora do celular e tente de novo.';

  @override
  String get handleCheckClockDesk => 'Confira a data e a hora do computador e tente de novo.';

  @override
  String get searchPeople => 'Pessoas';

  @override
  String searchPeopleAsk(Object query) {
    return 'Procurar “$query” entre os nomes de usuário públicos';
  }

  @override
  String get searchPeopleLine => 'Perguntado via Tor. O registro não guarda nenhum registro disso.';

  @override
  String get searchPeopleNone => 'Nenhum nome de usuário público corresponde';

  @override
  String get searchPeopleOffline => 'O Tor ainda não está pronto';

  @override
  String get searchPeopleBusy => 'Muitas pesquisas agora. Tente de novo daqui a pouco.';

  @override
  String get searchPeopleUnreachable => 'Não foi possível falar com o registro';

  @override
  String get peopleVerified => 'Nome de usuário verificado';

  @override
  String get peopleAdd => 'Adicionar';

  @override
  String peopleFingerprint(Object fp) {
    return 'Impressão digital da chave · $fp';
  }

  @override
  String get peopleFingerprintLine => 'Confira se é a mesma que a pessoa vê no app dela.';

  @override
  String get peopleAdding => 'Adicionando…';

  @override
  String handleNobodyHasClaimed(Object handle) {
    return 'Ninguém reservou $handle';
  }

  @override
  String get handleThatHandleIsTaken => 'Esse nome de usuário já está em uso';

  @override
  String get pinPickDifferent => 'Escolha outro PIN';

  @override
  String get lockFingerAfterPin => 'Digite seu PIN uma vez para usar a digital de novo.';

  @override
  String get lockFingerLockedOut => 'Tentativas demais com a digital. Use seu PIN, ou desbloqueie o celular uma vez com o bloqueio de tela dele para usar a digital de novo.';

  @override
  String get lockFingerRefused => 'Seu celular não manteve o desbloqueio com a digital para o Kryfo, então ele está desligado. Seu PIN continua funcionando.';

  @override
  String get lockFingerTryAgain => 'Seu celular estava ocupado naquele momento. Tente de novo com a digital ou use seu PIN.';

  @override
  String get pinsFingerRefused => 'Seu celular não deixou ligar o desbloqueio com a digital para o Kryfo. Seu PIN continua funcionando.';

  @override
  String get pinsAdvanced => 'Proteção avançada';

  @override
  String get pinsAdvancedLine => 'Para quando alguém obriga você a desbloquear o celular.';

  @override
  String get pinsAdvancedLineDesk => 'Para quando alguém obriga você a desbloquear o computador.';

  @override
  String get pinsWipeLine => 'Digitado na tela de bloqueio, apaga o Kryfo deste celular.';

  @override
  String get pinsWipeLineDesk => 'Digitado na tela de bloqueio, apaga o Kryfo deste computador.';

  @override
  String get pinsDecoyPin => 'PIN de disfarce';

  @override
  String get pinsDecoyLine => 'Abre um Kryfo vazio, como se acabasse de ser instalado.';

  @override
  String get pinsChangeDecoyPin => 'Mudar PIN de disfarce';

  @override
  String get pinsRemoveTheDecoyPin => 'Remover o PIN de disfarce?';

  @override
  String get pinsTheDecoyGoes => 'O Kryfo vazio que ele abre vai junto.';

  @override
  String get pinsTurnOffWithDecoy => 'Todos os PINs saem, e junto com eles o disfarce, o Kryfo dele e qualquer conversa oculta. Qualquer pessoa com seu celular abre o Kryfo como se fosse você.';

  @override
  String get pinsTurnOffWithDecoyDesk => 'Todos os PINs saem, e junto com eles o disfarce, o Kryfo dele e qualquer conversa oculta. Qualquer pessoa no seu computador abre o Kryfo como se fosse você.';

  @override
  String get pinsHowThisWorks => 'Como funciona';

  @override
  String get flowEnterYourPin => 'Digite seu PIN';

  @override
  String get flowEnterYourPinLine => 'O que abre o Kryfo.';

  @override
  String get flowWipeTitle => 'Um PIN de apagamento';

  @override
  String get flowWipe1 => 'Digitado na tela de bloqueio no lugar do seu PIN, ele apaga o Kryfo deste celular e o fecha. Para quem estiver olhando, o app só parou.';

  @override
  String get flowWipe1Desk => 'Digitado na tela de bloqueio no lugar do seu PIN, ele apaga o Kryfo deste computador e o fecha. Para quem estiver olhando, o app só parou.';

  @override
  String get flowWipe2 => 'Ele leva cada conversa e sua identidade junto, e o disfarce se você tiver um.';

  @override
  String get flowWipeChoose => 'Escolha um PIN de apagamento';

  @override
  String get flowWipeDone => 'PIN de apagamento definido';

  @override
  String get flowWipeDoneLine => 'Nada na tela de bloqueio mostra que ele existe.';

  @override
  String get flowDecoyTitle => 'Um PIN de disfarce';

  @override
  String get flowDecoy1 => 'Abre um Kryfo vazio, como se acabasse de ser instalado.';

  @override
  String get flowDecoyFinger => 'Enquanto houver um PIN de disfarce, este app abre só com o seu PIN. Se a digital estiver ativada no disfarce, um dedo abre o disfarce, nunca este app.';

  @override
  String get flowDecoyDigits => 'Use o mesmo número de dígitos do seu PIN, porque quem estiver olhando pode contar os pontos.';

  @override
  String get flowDecoyShade => 'As notificações que já estão na barra já foram vistas. Enquanto o disfarce estiver aberto, nenhuma nova aparece.';

  @override
  String get flowDecoyShadeDesk => 'As notificações que já estão na tela já foram vistas. Enquanto o disfarce estiver aberto, nenhuma nova aparece.';

  @override
  String get flowDecoyChoose => 'Escolha um PIN de disfarce';

  @override
  String get flowDecoyDone => 'PIN de disfarce definido';

  @override
  String get flowDecoyDoneLine => 'Digite-o na tela de bloqueio para abrir o Kryfo vazio. Para sair, troque de app e digite seu PIN.';

  @override
  String get flowLaw => 'Em alguns países, recusar-se a desbloquear um celular ou esconder dados das autoridades já é crime por si só. Conheça a lei dos lugares para onde você viaja.';

  @override
  String get flowLawDesk => 'Em alguns países, recusar-se a desbloquear um dispositivo ou esconder dados das autoridades já é crime por si só. Conheça a lei dos lugares para onde você viaja.';

  @override
  String get howWipe => 'Digitado na tela de bloqueio, o PIN de apagamento apaga cada conversa, sua identidade e qualquer disfarce, e depois fecha o Kryfo. Funciona mesmo quando o teclado está travado depois de tentativas erradas.';

  @override
  String get howDecoy => 'O PIN de disfarce abre um segundo Kryfo, vazio, com três palavras próprias. As mensagens para o seu Kryfo de verdade continuam chegando por baixo, em silêncio. Para sair do disfarce, troque de app e digite seu PIN.';

  @override
  String get flowNotSet => 'Não deu para definir. Tente de novo.';

  @override
  String get pinsHiddenChats => 'Conversas ocultas';

  @override
  String get pinsHiddenLine => 'As conversas escolhidas ficam fora de vista até você digitar o PIN das conversas ocultas: nem na lista, nem na busca, sem notificações.';

  @override
  String get pinsSetUp => 'Configurar';

  @override
  String get pinsChangeHiddenPin => 'Mudar PIN das conversas ocultas';

  @override
  String get pinsHideMoreChats => 'Ocultar mais conversas';

  @override
  String get pinsRemoveHiddenChats => 'Remover conversas ocultas';

  @override
  String get pinsRemoveHiddenTitle => 'Remover as conversas ocultas?';

  @override
  String get pinsRemoveHiddenLine => 'Elas voltam para a sua lista de conversas, e o PIN das conversas ocultas deixa de abrir qualquer coisa.';

  @override
  String get pinsTurnOffHiddenFirst => 'As conversas ocultas precisam do bloqueio do app. Remova-as primeiro, e elas voltam para a sua lista de conversas.';

  @override
  String get flowVaultTitle => 'Conversas ocultas';

  @override
  String get flowVault1 => 'Escolha conversas e grupos para ocultar. Seu PIN abre o Kryfo sem eles. Um PIN das conversas ocultas abre tudo, conversas ocultas incluídas.';

  @override
  String get flowVault2 => 'Enquanto estão fora de vista, elas nunca notificam nem mostram contador. As mensagens continuam chegando e esperam, seladas, pelo seu PIN das conversas ocultas.';

  @override
  String get flowVaultFinger => 'Sua digital abre o Kryfo sem as conversas ocultas.';

  @override
  String get flowVaultDigits => 'Dê também seis dígitos ou mais ao seu PIN, porque quem estiver olhando pode contar os pontos.';

  @override
  String get flowVaultReplace => 'Já configurou? Abra o Kryfo com o PIN das conversas ocultas e escolha Ocultar conversa no menu de qualquer conversa. Isto substitui qualquer conversa oculta que este celular já tenha.';

  @override
  String get flowVaultReplaceDesk => 'Já configurou? Abra o Kryfo com o PIN das conversas ocultas e escolha Ocultar conversa no menu de qualquer conversa. Isto substitui qualquer conversa oculta que este computador já tenha.';

  @override
  String get flowVaultChoose => 'Escolha um PIN das conversas ocultas';

  @override
  String get flowVaultChooseLine => 'Seis dígitos ou mais.';

  @override
  String get flowEnterHiddenPinLine => 'O que abre suas conversas ocultas.';

  @override
  String get flowVaultForgetTitle => 'Guarde este PIN';

  @override
  String get flowVaultForget => 'Se você esquecer este PIN, suas conversas ocultas somem para sempre. Ninguém consegue recuperá-las.';

  @override
  String get flowVaultForgetOk => 'Entendi';

  @override
  String get flowVaultPickTitle => 'Escolha conversas para ocultar';

  @override
  String get flowVaultPickLine => 'Elas saem da sua lista de conversas agora. Seu PIN das conversas ocultas as traz de volta.';

  @override
  String flowVaultPickButton(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ocultar $countString conversas',
      one: 'Ocultar $countString conversa',
      zero: 'Não ocultar nada por enquanto',
    );
    return '$_temp0';
  }

  @override
  String get flowVaultPickEmpty => 'Ainda não há conversas para ocultar.';

  @override
  String get flowVaultBackupTitle => 'Fazer um backup agora?';

  @override
  String get flowBackupFirst => 'Fazer um backup antes?';

  @override
  String get flowVaultBackupLine => 'Um backup feito agora guarda também suas conversas ocultas, com uma frase-senha própria. Se você esquecer o PIN das conversas ocultas, ele é o único caminho de volta até elas.';

  @override
  String get flowVaultBackupNow => 'Fazer um backup';

  @override
  String get flowVaultNotNow => 'Agora não';

  @override
  String get flowVaultDone => 'Conversas ocultas configuradas';

  @override
  String get flowVaultDoneLine => 'Digite seu PIN das conversas ocultas na tela de bloqueio para vê-las. Troque de app e elas ficam fora de vista de novo. Para ocultar outra conversa depois, abra o Kryfo com esse PIN e escolha Ocultar conversa no menu dela.';

  @override
  String get flowVaultChanged => 'PIN das conversas ocultas alterado';

  @override
  String get flowVaultChangedLine => 'Suas conversas ocultas abrem com o novo. O antigo não abre mais nada.';

  @override
  String get howVault => 'Seu PIN das conversas ocultas abre o Kryfo com as conversas ocultas; seu PIN e sua digital, sem elas. Para ocultar mais conversas, abra o Kryfo com ele e escolha Ocultar conversa. Configurar as conversas ocultas de novo substitui as que este celular tem. Esqueça o PIN das conversas ocultas e elas somem para sempre.';

  @override
  String get howVaultDesk => 'Seu PIN das conversas ocultas abre o Kryfo com as conversas ocultas; seu PIN, sem elas. Para ocultar mais conversas, abra o Kryfo com ele e escolha Ocultar conversa. Configurar as conversas ocultas de novo substitui as que este computador tem. Esqueça o PIN das conversas ocultas e elas somem para sempre.';

  @override
  String get chatHide => 'Ocultar conversa';

  @override
  String get groupHide => 'Ocultar grupo';

  @override
  String get chatHidden => 'Oculta';

  @override
  String get chatHiddenToast => 'Oculta da sua lista de conversas';

  @override
  String get chatShowInList => 'Mostrar na lista de conversas';

  @override
  String get stickerOpen => 'Figurinhas';

  @override
  String get stickerRecent => 'Recentes';

  @override
  String stickerA11y(String emoji) {
    return 'Figurinha $emoji';
  }

  @override
  String get stickerRemoveRecent => 'Remover dos recentes';

  @override
  String get stickerCouldNotLoad => 'Não foi possível carregar as figurinhas';

  @override
  String get stickerLabel => 'Figurinha';

  @override
  String get timedMessageLabel => 'Mensagem temporária';

  @override
  String get stickerNewer => 'De um Kryfo mais novo';

  @override
  String get devLinkMismatch => 'Este link diz que é o Marios, mas a chave dele não corresponde. Não foi adicionado.';

  @override
  String get devName => 'Marios';

  @override
  String get devRowTitle => 'Marios · criou o Kryfo';

  @override
  String get devWelcome => 'Oi, eu sou o Marios e faço o Kryfo. Me conte qualquer coisa: bugs, ideias, dúvidas. Eu leio tudo.';

  @override
  String get devPinned => 'Embutido no Kryfo';

  @override
  String get devAnonymous => 'Anônimo';

  @override
  String get devAboutLine => 'A chave do Marios vem embutida no Kryfo. Cada mensagem dele é conferida com ela, então ninguém mais consegue escrever como ele.';

  @override
  String get devKeyLabel => 'A chave dele';

  @override
  String get devDeleteLine => 'Todas as mensagens somem, e a conversa não volta mais.';

  @override
  String get devDeleteLineAnon => 'Todas as mensagens e o nome criado para esta conversa somem, e a conversa não volta mais.';

  @override
  String get devDeleteLineBack => 'Todas as mensagens somem, e a conversa não volta mais. O que você enviou também sai do celular do Marios.';

  @override
  String get devDeleteLineAnonBack => 'Todas as mensagens e o nome criado para esta conversa somem, e a conversa não volta mais. O que você enviou também sai do celular do Marios.';

  @override
  String devDeleteNotTakenBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens não saíram do celular do Marios',
      one: '$count mensagem não saiu do celular do Marios',
    );
    return '$_temp0';
  }

  @override
  String get devDeleteFailed => 'Não foi possível apagar a conversa. Tente de novo.';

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
  String get settingsWriteToMarios => 'Escrever para o Marios';

  @override
  String get settingsWriteToMariosHint => 'Bugs, ideias, perguntas';

  @override
  String get seenDevChat => 'A conversa com o Marios';

  @override
  String get seenDevChatCell => 'Se você escrever';

  @override
  String get seenDevChatLine => 'Nada até você escrever. Depois, o que você envia, e suas três palavras, a menos que você escreva anonimamente.';

  @override
  String get devWriteAnonymously => 'Escrever anonimamente';

  @override
  String get devUseMyWords => 'Usar minhas três palavras';

  @override
  String get devWhoSeesWhat => 'Como funciona';

  @override
  String get devWhoWords => 'Com suas três palavras, é uma conversa como qualquer outra: o Marios pode te responder, e seu rosto e seu selo de apoiador ficam com você.';

  @override
  String get devWhoAnon => 'Se você escrever anonimamente, o Kryfo cria um nome e chaves novos só para esta conversa. Eles ficam neste celular e nunca são usados em outro lugar.';

  @override
  String get devWhoAnonDesk => 'Se você escrever anonimamente, o Kryfo cria um nome e chaves novos só para esta conversa. Eles ficam neste computador e nunca são usados em outro lugar.';

  @override
  String get devWhoNothingYet => 'Nada sai do seu celular até você enviar sua primeira mensagem.';

  @override
  String get devWhoNothingYetDesk => 'Nada sai do seu computador até você enviar sua primeira mensagem.';

  @override
  String get devWhoChoiceStays => 'Sua escolha fica valendo para esta conversa.';

  @override
  String get devUpdateToWrite => 'Atualize o Kryfo para mandar mensagem ao Marios.';

  @override
  String get devKeyCheckFailed => 'Não foi possível conferir a chave do Marios. Nada foi enviado.';

  @override
  String get devLockLine => 'O Marios vai ler essas mensagens. Você pode escrever mais assim que ele responder.';

  @override
  String get devNewKey => 'O Marios tem uma chave nova';

  @override
  String get devStartNewChat => 'Começar uma nova conversa';

  @override
  String get devKeyRetired => 'Esta chave foi desativada. Nada mais pode ser enviado ou recebido aqui.';

  @override
  String get devNamelessLine => 'O nome criado para esta conversa fica no celular onde foi criado, então aqui ela só pode ser lida.';

  @override
  String get devNamelessLineDesk => 'O nome criado para esta conversa fica no aparelho onde foi criado, então aqui ela só pode ser lida.';

  @override
  String get devStartNewLine => 'Todas as mensagens daqui somem, e uma conversa nova se abre.';

  @override
  String get devVoiceDisguised => 'Sua voz vai disfarçada nesta conversa';

  @override
  String get devChatOptions => 'Opções da conversa';

  @override
  String get requestsSomeoneNew => 'Alguém novo';

  @override
  String get nameTakenTitle => 'Outra pessoa usa estas palavras';

  @override
  String get nameTakenLine => 'Alguém aqui recebeu estas palavras por um pedido, uma apresentação ou um grupo, com outra chave, e ninguém as conferiu. Palavras podem ser copiadas. Se este link veio da pessoa que você conhece, use-o e depois compare o número de segurança com ela.';

  @override
  String get nameTakenChatLine => 'Sua conversa com estas palavras veio de um pedido, uma apresentação ou um grupo, com outra chave, e ninguém a conferiu. Palavras podem ser copiadas. Se este link veio da pessoa que você conhece, use-o: aquela conversa é apagada e você compara o número de segurança na nova. Não sabe de onde veio o link? Fique com o que você já tem.';

  @override
  String get nameTakenDeletedLine => 'Você apagou uma conversa com estas palavras, que usava outra chave. Se este link veio da pessoa que você conhece, use-o e depois compare o número de segurança com ela.';

  @override
  String get nameTakenTombLine => 'Você removeu deste celular alguém com estas palavras porque não era quem dizia ser. Se este link veio da pessoa que você conhece, use-o e depois compare o número de segurança com ela.';

  @override
  String get nameTakenTombLineDesk => 'Você removeu deste computador alguém com estas palavras porque não era quem dizia ser. Se este link veio da pessoa que você conhece, use-o e depois compare o número de segurança com ela.';

  @override
  String get nameTakenUse => 'Usar este link';

  @override
  String get nameTakenKeep => 'Manter o que já tenho';

  @override
  String get appYourOwnInvite => 'Este é o seu próprio convite. Compartilhe com outra pessoa para se conectar.';

  @override
  String appLinkNeedsUpdate(Object id) {
    return '$id precisa atualizar o Kryfo antes que vocês possam se adicionar.';
  }

  @override
  String appLinkWordsTaken(Object id) {
    return 'Já tem alguém aqui como $id, com outra chave. Compare o número de segurança com a pessoa para saber quem é quem. Nada foi adicionado.';
  }

  @override
  String appLinkWordsVerified(Object id) {
    return 'Você verificou $id com outra chave. Nada foi adicionado.';
  }

  @override
  String appTheyAreBlocked(Object id) {
    return 'Você bloqueou $id. Desbloqueie em “Bloqueados”, nas Configurações, para adicionar de novo.';
  }

  @override
  String get notThemNumbersDiffer => 'Os números são diferentes';

  @override
  String get notThemLine => 'Se os números forem mesmo diferentes, talvez outra pessoa esteja usando o nome dela ou esteja entre vocês.';

  @override
  String get notThemButton => 'Não é essa pessoa';

  @override
  String get notThemSheetTitle => 'Remover este contato e bloquear a chave dele?';

  @override
  String get notThemSheetLine => 'A conversa, as mensagens e os arquivos somem deste celular. Só um link ou código que você adicionar fica de novo com as três palavras. Compare o número de segurança com quem você adicionar.';

  @override
  String get notThemSheetLineDesk => 'A conversa, as mensagens e os arquivos somem deste computador. Só um link ou código que você adicionar fica de novo com as três palavras. Compare o número de segurança com quem você adicionar.';

  @override
  String get notThemRemove => 'Remover e bloquear';

  @override
  String get notThemDone => 'Removido, e a chave bloqueada';

  @override
  String get groupAdminGoneLine => 'O admin foi removido deste celular. As mudanças do grupo não chegam mais até você.';

  @override
  String get groupAdminGoneLineDesk => 'O admin foi removido deste computador. As mudanças do grupo não chegam mais até você.';

  @override
  String get blockedKey => 'Chave bloqueada';

  @override
  String get appKeyBlocked => 'Você bloqueou esta chave. Desbloqueie em “Bloqueados”, nas Configurações, para adicionar.';

  @override
  String get devLinkGone => 'Você apagou a conversa com o Marios. Para começar uma nova, toque em “Escrever para o Marios” nas Configurações.';

  @override
  String lockTooManyTriesFor(Object left) {
    return 'Tentativas demais · $left';
  }

  @override
  String get gifBadge => 'GIF';

  @override
  String get gifPlay => 'Reproduzir GIF';

  @override
  String get gifSentInside => 'Enviado dentro da sua mensagem';

  @override
  String get gifOptInTitle => 'Busque GIFs com privacidade';

  @override
  String get gifOptInLead => 'A busca de GIFs precisa da internet, então fica desligada até você querer.';

  @override
  String get gifOptInOverTor => 'Busca pelo Tor';

  @override
  String get gifOptInThroughKryfo => 'Busca pelo Kryfo';

  @override
  String get gifOptInAsksForYou => 'O servidor do Kryfo pede ao serviço de GIFs por você. O serviço nunca vê você, e o servidor não guarda registro do que você buscou.';

  @override
  String get gifOptInAsksForYouFast => 'O servidor do Kryfo pede ao serviço de GIFs por você, então o serviço nunca vê você. No Rápido, nosso servidor vê seu endereço IP enquanto você busca, e não guarda registro dele nem do que você buscou.';

  @override
  String get gifOptInLikeAPhoto => 'O GIF viaja criptografado, como uma foto. O celular do seu amigo não baixa nada.';

  @override
  String get gifOptInOffWhenever => 'Desligue quando quiser';

  @override
  String get gifOptInWhereToTurnOff => 'Configurações, Privacidade, Busca de GIFs. Os GIFs do seu celular sempre funcionam sem ela.';

  @override
  String get gifOptInWhereToTurnOffDesk => 'Configurações, Privacidade, Busca de GIFs. Os GIFs do seu computador sempre funcionam sem ela.';

  @override
  String get gifTurnOn => 'Ligar a busca de GIFs';

  @override
  String get gifNotNow => 'Agora não';

  @override
  String gifAskOverTor(String brand) {
    return 'A busca de GIFs passa pelo servidor do Kryfo via Tor. $brand nunca vê você. Quer ligar?';
  }

  @override
  String gifAskThroughKryfo(String brand) {
    return 'A busca de GIFs vai direto ao servidor do Kryfo, que no Rápido vê seu endereço IP. $brand nunca vê você. Quer ligar?';
  }

  @override
  String get gifAskTurnOn => 'Ligar';

  @override
  String get gifSearchOff => 'A busca de GIFs está desligada';

  @override
  String get gifSavedOnPhone => 'Os GIFs salvos no seu celular estão em *Neste celular*.';

  @override
  String get gifSavedOnPhoneDesk => 'Os GIFs salvos no seu computador estão em *Neste computador*.';

  @override
  String get gifTab => 'GIFs';

  @override
  String get gifPhoneTab => 'Neste celular';

  @override
  String get gifPhoneTabDesk => 'Neste computador';

  @override
  String get gifSearchHint => 'Buscar GIFs';

  @override
  String get gifClear => 'Limpar busca';

  @override
  String get gifServiceNeverSeesYou => 'O serviço de GIFs nunca vê você';

  @override
  String get gifTrending => 'Em alta';

  @override
  String get gifOffline => 'O Tor ainda está conectando. Os GIFs chegam assim que ele estiver pronto.';

  @override
  String get gifBusy => 'Muitas buscas agora. Tente de novo daqui a pouco.';

  @override
  String get gifUnreachable => 'Não foi possível falar com o serviço de GIFs do Kryfo.';

  @override
  String get gifNothingFound => 'Nenhum GIF encontrado. Tente outras palavras.';

  @override
  String get gifCouldNotLoadMore => 'Não foi possível carregar mais';

  @override
  String get gifLoading => 'Carregando GIFs';

  @override
  String get gifCouldNotGet => 'Não foi possível pegar esse GIF. Tente de novo.';

  @override
  String gifPoweredBy(String brand) {
    return 'Powered by $brand';
  }

  @override
  String gifNeverSeesYou(String brand) {
    return 'Buscado pelo Kryfo, $brand nunca vê você.';
  }

  @override
  String gifTileA11y(String number) {
    return 'GIF $number';
  }

  @override
  String get gifPhoneLine => 'GIFs salvos neste celular. Nada vai para a internet.';

  @override
  String get gifPhoneLineDesk => 'GIFs salvos neste computador. Nada vai para a internet.';

  @override
  String get gifPhoneChoose => 'Escolher um GIF';

  @override
  String get settingsGifSearch => 'Busca de GIFs';

  @override
  String get settingsGifSearchHint => 'Desligada até você ligar. O servidor do Kryfo busca por você, então o serviço de GIFs nunca vê você.';

  @override
  String get shareChooseChat => 'Escolher uma conversa';

  @override
  String get shareNoChats => 'Ainda não há conversas';

  @override
  String get shareNoOne => 'Ninguém com quem compartilhar';

  @override
  String get shareCheckPhoto => 'Verificar esta foto';

  @override
  String get shareCheckVideo => 'Verificar este vídeo';

  @override
  String get shareSendCleanLine => 'Os dados ocultos saem antes';

  @override
  String get shareCheckLine => 'Veja o que ela traz, aqui neste telefone';

  @override
  String shareFileOverLimit(String max) {
    return 'Os arquivos podem ter até $max. Este é maior.';
  }

  @override
  String get shareSendFile => 'Enviar este arquivo?';

  @override
  String shareSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar estes $count arquivos?',
    );
    return '$_temp0';
  }

  @override
  String sharePhotoTooBig(String size, String max) {
    return 'Esta foto tem $size. O Kryfo prepara fotos de até $max.';
  }

  @override
  String sharePhotoOverLimit(String size, String max) {
    return 'Reduzida, esta foto ainda tem $size. Os arquivos deste chat podem ter até $max.';
  }

  @override
  String get valveStillConnecting => 'Ainda conectando… Suas mensagens saem assim que a conexão voltar.';

  @override
  String get valveCouldNotReconnect => 'O Kryfo não conseguiu se reconectar. Reiniciar resolve isso e suas mensagens continuam guardadas.';

  @override
  String get valveRestartKryfo => 'Reiniciar o Kryfo';

  @override
  String get updateAvailable => 'Atualização disponível';

  @override
  String updateReady(String version) {
    return 'O Kryfo $version está pronto para baixar';
  }

  @override
  String get settingsCheckForUpdates => 'Verificar atualizações';

  @override
  String get settingsCheckForUpdatesHint => 'Uma vez por dia, pelo Tor. Pergunta ao kryfo.app qual é a versão mais recente e não envia nada sobre você.';

  @override
  String get settingsCheckNow => 'Verificar agora';

  @override
  String get settingsCheckNowBusy => 'Verificando…';

  @override
  String get updateOpenPage => 'Abrir a página de download';

  @override
  String get updateNewest => 'Você tem o Kryfo mais recente';

  @override
  String get updateCouldNotCheck => 'Não deu para verificar. Tente de novo mais tarde.';

  @override
  String get voiceDisguiseHere => 'Disfarçar minha voz aqui';

  @override
  String get chatBlockScreenshots => 'Bloquear capturas de tela';

  @override
  String get chatShotsWhenTheyUpdate => 'Disponível quando a pessoa usar a versão mais recente do Kryfo em um celular';

  @override
  String get chatShotsWhenTheyUpdateDesk => 'Disponível no Kryfo para Android';

  @override
  String get chatShotsBothPhones => 'O Kryfo bloqueia capturas e gravação de tela desta conversa nos dois celulares, e também copiar, encaminhar ou salvar as mensagens do outro.';

  @override
  String get chatShotsBlocksBoth => 'Bloqueia capturas e gravação de tela nos dois celulares, e também copiar, encaminhar ou salvar as mensagens do outro.';

  @override
  String get chatShotsBlockedHere => 'O Kryfo bloqueia capturas de tela nesta conversa';

  @override
  String get chatShotsMenuNote => 'Copiar, encaminhar e salvar as mensagens dessa pessoa está desativado nesta conversa';

  @override
  String get chatShotsKeptOpen => 'Abrir os arquivos dessa pessoa em outros apps está desativado nesta conversa';

  @override
  String searchKeptMatches(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString resultados · abra a conversa para ver',
      one: '$countString resultado · abra a conversa para ver',
    );
    return '$_temp0';
  }

  @override
  String get savedKeptInChat => 'Salvo de uma conversa que bloqueia capturas de tela · abra a conversa para ver';

  @override
  String get roomShotsMenuNote => 'Copiar, encaminhar e salvar as mensagens dos outros está desativado nesta sala';

  @override
  String get roomShotsKeptOpen => 'Abrir arquivos dos outros em outros apps está desativado nesta sala';

  @override
  String get chatShotsYouTurnedOn => 'Você ativou o bloqueio de capturas de tela. Copiar, encaminhar e salvar as mensagens do outro também fica desativado.';

  @override
  String get chatShotsYouTurnedOff => 'Você desativou o bloqueio de capturas de tela';

  @override
  String get chatNowPostQuantum => 'As mensagens desta conversa agora usam criptografia pós-quântica';

  @override
  String chatShotsTheyTurnedOn(String name) {
    return '$name ativou o bloqueio de capturas de tela. Copiar, encaminhar e salvar as mensagens do outro também fica desativado.';
  }

  @override
  String chatShotsTheyTurnedOff(String name) {
    return '$name desativou o bloqueio de capturas de tela';
  }

  @override
  String get roomShotsBlocked => 'O Kryfo bloqueia capturas e gravação de tela desta sala em todos os celulares dela, e também copiar, encaminhar ou salvar as mensagens dos outros.';

  @override
  String get roomShotsBlockedDesk => 'Copiar, encaminhar e salvar as mensagens dos outros está desativado nesta sala. O Kryfo para Android também bloqueia capturas e gravação de tela.';

  @override
  String get roomShotsAlwaysOn => 'Sempre ativado numa sala, em todos os celulares dela';

  @override
  String get roomShotsAlwaysOnDesk => 'Sempre ativado numa sala, no Kryfo para Android';

  @override
  String get homeShotsPerChat => 'O bloqueio de capturas de tela agora é por conversa.';

  @override
  String get homeShotsTurnOnForAll => 'Ativar em todas as suas conversas?';

  @override
  String get homeShotsTurnOn => 'Ativar em todas';

  @override
  String get homeShotsLeaveOff => 'Deixar desativado';

  @override
  String get homeShotsTheySeeIt => 'O Kryfo também bloqueia no outro celular, e copiar, encaminhar e salvar as mensagens do outro fica desativado. A outra pessoa vai ver que você ativou.';

  @override
  String homeShotsTurnedOn(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O Kryfo agora bloqueia capturas de tela em $countString conversas',
      one: 'O Kryfo agora bloqueia capturas de tela em $countString conversa',
    );
    return '$_temp0';
  }

  @override
  String get voiceDisguisedHere => 'Sua voz vai disfarçada nesta conversa';

  @override
  String get voiceSlideUpToLock => 'Deslize para cima para travar';

  @override
  String get voiceStopRecording => 'Parar a gravação';

  @override
  String get voiceDeleteNote => 'Apagar o áudio';

  @override
  String get voiceDisguised => 'Disfarçada';

  @override
  String get voiceYourVoice => 'Sua voz';

  @override
  String get voiceDisguiseThisNote => 'Disfarçar este áudio';

  @override
  String get voiceNotDisguised => 'Não deu para disfarçar este áudio, então ele não foi enviado';

  @override
  String get voiceNoRoom => 'Não há espaço livre suficiente neste celular. Libere um pouco de espaço e tente de novo.';

  @override
  String get voiceNoRoomDesk => 'Não há espaço livre suficiente neste computador. Libere um pouco de espaço e tente de novo.';

  @override
  String get voiceNoRoomNotSent => 'Não havia espaço suficiente para disfarçar este áudio, então ele não foi enviado';

  @override
  String get voiceDisguising => 'Disfarçando';

  @override
  String get voiceLockedNotSent => 'O Kryfo foi bloqueado antes de seu áudio sair, então ele não foi enviado';

  @override
  String get voiceNotSent => 'Seu áudio não foi enviado';

  @override
  String get settingsDisguiseByDefault => 'Disfarçar minha voz por padrão';

  @override
  String get settingsDisguiseByDefaultHint => 'Cada conversa pode mudar isso no próprio menu';

  @override
  String get fileInstallerLine => 'Este é o instalador de um app. Só instale apps de pessoas em quem você confia.';

  @override
  String get fileAppInstaller => 'Instalador de app';

  @override
  String get fileSaveToDevice => 'Salvar no aparelho';

  @override
  String get fileOpenHint => 'Abre em outro app';

  @override
  String get fileSaved => 'Salvo';

  @override
  String fileSavedIn(String place) {
    return 'Salvo em $place';
  }

  @override
  String get fileSavedUnchecked => 'Salvo, mas o Kryfo não conseguiu conferir a cópia';

  @override
  String get fileNotSaved => 'Não foi possível salvar o arquivo';

  @override
  String get fileNotSavedNoSpace => 'Não foi salvo: não há espaço suficiente ali';

  @override
  String fileTooBig(String size, String max) {
    return 'Este arquivo tem $size. Os arquivos podem ter até $max.';
  }

  @override
  String get fileGoesAsItIs => 'Este arquivo vai exatamente como está. O Kryfo limpa fotos, vídeos, arquivos PDF, Office e OpenDocument, e áudio.';

  @override
  String get fileSomeGoAsTheyAre => 'Fotos, vídeos, documentos e áudio são limpos. Os outros arquivos vão como estão.';

  @override
  String get voiceStoppedAtLimit => 'As mensagens de voz param aos 30 minutos. Ouça e depois envie.';

  @override
  String get gettingMessagesHelperBody => 'O servidor dele vê seu endereço IP e quando chegam mensagens.\nNunca o que dizem. Na hora e leve.';

  @override
  String get gettingMessagesHelperUseOnion => 'Mudar para Privado';

  @override
  String get gettingMessagesHelperSetUp => 'Configurar';

  @override
  String get gettingMessagesHelperNote => 'Despertares falsos são misturados, o que dificulta para o servidor do app auxiliar saber quando chegam as mensagens de verdade. Um servidor auxiliar próprio revela o endereço dele ao nosso retransmissor. Conversas ocultas, salas além das primeiras e, de vez em quando, um contato comum, cerca de um mês em cada cinco, esperam a consulta que o Kryfo ainda faz a cada 15 minutos.';

  @override
  String get gettingMessagesHelperOnionOnly => 'Precisa do Privado';

  @override
  String get gettingMessagesHelperChecking => 'Verificando…';

  @override
  String get gettingMessagesHelperRelayNotYet => 'Nosso retransmissor ainda não oferece isso';

  @override
  String get helperSheetNeedTitle => 'Você precisa de um app auxiliar';

  @override
  String get helperSheetNeedLine => 'Um app auxiliar mantém uma conexão leve para todos os seus apps e acorda o Kryfo quando algo chega. Qualquer app UnifiedPush serve, o ntfy é um bom começo.';

  @override
  String get helperSheetGetNtfy => 'Instalar o ntfy';

  @override
  String get helperSheetOtherApps => 'Outros apps auxiliares';

  @override
  String get helperSheetPickTitle => 'Escolha um app auxiliar';

  @override
  String get helperSheetPickLine => 'O Kryfo só pede que ele acorde o app. Suas mensagens nunca passam por ele.';

  @override
  String helperSheetSetUp(Object name) {
    return '$name está pronto';
  }

  @override
  String helperSheetNoAnswer(Object name) {
    return '$name não respondeu. Tente de novo.';
  }

  @override
  String get homeHelperGoneTitle => 'Seu app auxiliar sumiu';

  @override
  String get homeHelperGoneLine => 'O Kryfo faz uma consulta a cada 15 minutos até você escolher outro jeito.';

  @override
  String get homeHelperGoneChoose => 'Escolher outro jeito';

  @override
  String get homeHelperRelayTitle => 'O retransmissor parou de acordar o Kryfo';

  @override
  String get gettingMessagesHelperRefused => 'Nosso retransmissor não está aceitando alguns registros deste celular no momento. Essas conversas chegam com a consulta a cada 15 minutos, e o Kryfo continua tentando. Escolher outro app auxiliar ou outro servidor também pode ajudar.';

  @override
  String albumLabel(Object count) {
    return 'Álbum, $count itens';
  }

  @override
  String albumCounter(Object at, Object total) {
    return '$at de $total';
  }

  @override
  String albumMore(Object count) {
    return 'Mais $count';
  }

  @override
  String get albumOnItsWay => 'A caminho';

  @override
  String get albumQuoted => 'Álbum';

  @override
  String get albumUnsendTitle => 'Desfazer o envio deste álbum?';

  @override
  String get mediaSendAddMore => 'Adicionar mais';

  @override
  String get mediaSendRemove => 'Remover';

  @override
  String get mediaSendProtect => 'Proteger de capturas de tela';

  @override
  String get mediaSendProtectedOn => 'Protegidas · capturas de tela bloqueadas';

  @override
  String mediaSendUpTo(Object count) {
    return 'Até $count de cada vez';
  }

  @override
  String get mediaSendVideo => 'Enviar vídeo';

  @override
  String get requestSenderMediaLater => 'Fotos e arquivos são liberados depois que a pessoa aceitar você, para manter vocês dois seguros.';

  @override
  String get requestReceiverMediaLater => 'Fotos e arquivos são liberados depois que você aceitar a pessoa, para você ficar em segurança.';

  @override
  String get groupEndedYou => 'Você encerrou este grupo';

  @override
  String groupEndedBy(Object name) {
    return '$name encerrou este grupo';
  }

  @override
  String get groupEndedBar => 'Este grupo foi encerrado';

  @override
  String get groupInfoEndGroup => 'Encerrar grupo';

  @override
  String get groupInfoEndThisGroup => 'Encerrar este grupo para todos?';

  @override
  String get groupInfoEndGroupLine => 'Ele é excluído para todos: as mensagens e mídias são removidas do celular de cada membro que atualizou o app.';

  @override
  String get groupInfoEndGroupLineDesk => 'Ele é excluído para todos: as mensagens e mídias são removidas do aparelho de cada membro que atualizou o app.';

  @override
  String get groupInfoDeleteGroup => 'Excluir grupo';

  @override
  String get groupInfoDeleteThisGroup => 'Excluir este grupo?';

  @override
  String get groupInfoDeleteGroupLine => 'O grupo encerrado sai da sua lista de conversas.';

  @override
  String get groupEndedOldNotice => 'Encerrei este grupo, então ninguém pode mais enviar mensagens nele. Atualize o Kryfo para vê-lo como encerrado.';

  @override
  String get groupInfoEndGroupDetail => 'O Kryfo remove o grupo do celular de cada membro que tem a atualização.';

  @override
  String get groupInfoEndGroupDetailDesk => 'O Kryfo remove o grupo do aparelho de cada membro que tem a atualização.';

  @override
  String get translateAction => 'Traduzir';

  @override
  String get translateShowOriginal => 'Ver original';

  @override
  String translateBarTo(Object language) {
    return 'Traduzir · $language';
  }

  @override
  String get translateBarMore => 'Opções de tradução';

  @override
  String translateBarNever(Object language) {
    return 'Nunca oferecer · $language';
  }

  @override
  String get translateBarHide => 'Ocultar nesta conversa';

  @override
  String get translateWorking => 'Traduzindo…';

  @override
  String get translateFailed => 'Não foi possível traduzir';

  @override
  String translateNotAvailable(String language) {
    return 'Tradução ainda não disponível para $language';
  }

  @override
  String translateFrom(Object language) {
    return 'Traduzido · $language';
  }

  @override
  String get translateViaEnglish => 'Traduzido via inglês';

  @override
  String get translateLangZh => 'Chinês';

  @override
  String translatePackTitle(Object language) {
    return 'Tradução neste celular: $language';
  }

  @override
  String translatePackTitleDesk(Object language) {
    return 'Tradução neste computador: $language';
  }

  @override
  String translatePackLine(Object language, Object size) {
    return 'As mensagens são traduzidas neste celular e nunca saem dele. Para isso é preciso o pacote de idioma $language, cerca de $size, baixado uma vez pelo Tor.';
  }

  @override
  String translatePackLineDesk(Object language, Object size) {
    return 'As mensagens são traduzidas neste computador e nunca saem dele. Para isso é preciso o pacote de idioma $language, cerca de $size, baixado uma vez pelo Tor.';
  }

  @override
  String translatePackLineFast(Object language, Object size) {
    return 'As mensagens são traduzidas neste celular e nunca saem dele. Para isso é preciso o pacote de idioma $language, cerca de $size, baixado uma vez do nosso servidor.';
  }

  @override
  String translatePackLineFastDesk(Object language, Object size) {
    return 'As mensagens são traduzidas neste computador e nunca saem dele. Para isso é preciso o pacote de idioma $language, cerca de $size, baixado uma vez do nosso servidor.';
  }

  @override
  String get translatePackNoLib => 'A tradução não funciona neste celular.';

  @override
  String get translatePackNoLibDesk => 'A tradução não funciona neste computador.';

  @override
  String translateDownload(Object size) {
    return 'Baixar · cerca de $size';
  }

  @override
  String get translateDownloadAnyway => 'Baixar agora mesmo assim';

  @override
  String get translateResume => 'Continuar download';

  @override
  String translateProgress(Object done, Object total) {
    return '$done de $total';
  }

  @override
  String get translateFinishing => 'Verificando os arquivos…';

  @override
  String translateInstalled(Object size) {
    return 'Neste celular · $size';
  }

  @override
  String translateInstalledDesk(Object size) {
    return 'Neste computador · $size';
  }

  @override
  String get translateNeedsWifi => '“Só no Wi-Fi” está ativado e este celular não está no Wi-Fi.';

  @override
  String get translateNeedsWifiDesk => '“Só no Wi-Fi” está ativado e este computador não está no Wi-Fi.';

  @override
  String get translateFailNoTor => 'O Tor ainda não está conectado. Tente de novo quando ele conectar.';

  @override
  String get translateFailNetwork => 'O download parou. Tente de novo e ele continua de onde parou.';

  @override
  String get translateFailBadFile => 'Um arquivo não batia com o que o Kryfo espera e foi descartado. Tente de novo.';

  @override
  String get translateFailNoEngine => 'Não é possível baixar pacotes de idioma neste celular.';

  @override
  String get translateFailNoEngineDesk => 'Não é possível baixar pacotes de idioma neste computador.';

  @override
  String translatePaused(Object size) {
    return 'Pausado · $size até agora';
  }

  @override
  String get translateSettingsTitle => 'Tradução';

  @override
  String get translateSettingsRow => 'Traduzir mensagens';

  @override
  String get translateSettingsHint => 'Neste celular, nunca em um servidor';

  @override
  String get translateSettingsHintDesk => 'Neste computador, nunca em um servidor';

  @override
  String get translatePacksSection => 'Pacotes de idioma';

  @override
  String translateNotDownloaded(Object size) {
    return 'Não baixado · cerca de $size';
  }

  @override
  String get translateDownloading => 'Baixando pelo Tor';

  @override
  String get translateDownloadingFast => 'Baixando...';

  @override
  String get translateLanguagesSection => 'Idiomas';

  @override
  String get translateMyLanguages => 'Idiomas que eu leio';

  @override
  String get translateMyLanguagesHint => 'Mensagens nesses idiomas não são oferecidas para tradução.';

  @override
  String get translateInto => 'Traduzir para';

  @override
  String get translateAppLanguage => 'O idioma do app';

  @override
  String get translateBehaviourSection => 'Downloads e conversas';

  @override
  String get translateAutoDefault => 'Traduzir conversas automaticamente';

  @override
  String get translateAutoDefaultHint => 'Para conversas que você não configurou. Cada conversa pode ligar ou desligar.';

  @override
  String get translateWifiOnly => 'Baixar pacotes só no Wi-Fi';

  @override
  String get translatePrivacyTitle => 'O que fica privado';

  @override
  String get translatePrivacyNote => 'A tradução acontece neste celular. Nenhuma mensagem é enviada a lugar algum para ser traduzida. Baixar um pacote informa ao servidor qual pacote é. Ele vem pelo Tor, então o servidor não sabe quem pediu.';

  @override
  String get translatePrivacyNoteDesk => 'A tradução acontece neste computador. Nenhuma mensagem é enviada a lugar algum para ser traduzida. Baixar um pacote informa ao servidor qual pacote é. Ele vem pelo Tor, então o servidor não sabe quem pediu.';

  @override
  String get translatePrivacyNoteFast => 'A tradução acontece neste celular. Nenhuma mensagem é enviada a lugar algum para ser traduzida. Baixar um pacote informa ao servidor qual pacote é. No Rápido, ele vem direto do nosso servidor. Vemos qual pacote é, e não guardamos registro.';

  @override
  String get translatePrivacyNoteFastDesk => 'A tradução acontece neste computador. Nenhuma mensagem é enviada a lugar algum para ser traduzida. Baixar um pacote informa ao servidor qual pacote é. No Rápido, ele vem direto do nosso servidor. Vemos qual pacote é, e não guardamos registro.';

  @override
  String get translateAutoInChat => 'Traduzir automaticamente';

  @override
  String get translateAutoInChatHint => 'Mensagens em outros idiomas aparecem traduzidas. O original fica a um toque.';

  @override
  String get translateAlwaysChat => 'Sempre traduzir esta conversa';

  @override
  String translateNeverDone(Object language) {
    return 'As mensagens ficam como estão · $language';
  }

  @override
  String get translateUndo => 'Desfazer';

  @override
  String get translateNeverSection => 'Nunca oferecidos';

  @override
  String get translateOfferAllAgain => 'Oferecer todos de novo';

  @override
  String get translateOfferAgain => 'Oferecer de novo';

  @override
  String get translateOnHint => 'Oferecida sob mensagens em outros idiomas';

  @override
  String get translatePrivacyKept => 'As traduções ficam guardadas, criptografadas, com a conversa neste celular e são apagadas com ela.';

  @override
  String get translatePrivacyKeptDesk => 'As traduções ficam guardadas, criptografadas, com a conversa neste computador e são apagadas com ela.';

  @override
  String get translateOffDeletes => 'Ao desativar, as traduções salvas são apagadas.';

  @override
  String get bridgesNoneUntilOnion => 'Nada até ativar o Onion';

  @override
  String get bridgesRelayThisNetworkSees => 'O Rápido passa onde o Tor é bloqueado, mas esta rede pode ver que você se conecta ao Kryfo.';

  @override
  String get settingsLicences => 'Licenças';

  @override
  String get settingsLicencesValue => 'Do que o Kryfo é feito';

  @override
  String get licencesKryfoLine => 'O Kryfo é software livre sob a Licença Pública Geral GNU, versão 3 ou posterior. Qualquer pessoa pode ler, alterar e compartilhar o código.';

  @override
  String get licencesSourceCode => 'Código-fonte';

  @override
  String get licencesSignalTitle => 'Protocolo Signal';

  @override
  String licencesSignalLine(String version) {
    return 'O Kryfo inclui a libsignal $version, feita pelo Signal, sob a Licença Pública Geral Affero GNU, versão 3. O código-fonte está em github.com/signalapp/libsignal e junto de cada versão do Kryfo.';
  }

  @override
  String get licencesAgplText => 'GNU AGPL 3.0, texto completo';

  @override
  String get licencesSignalSource => 'Código-fonte da libsignal';

  @override
  String get licencesParts => 'Componentes de código aberto';

  @override
  String get licencesInSignal => 'Na biblioteca do Signal';

  @override
  String get licencesInApp => 'No app';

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
  String get licencesInEngine => 'No motor de rede';

  @override
  String get licencesLoadFailed => 'Não foi possível carregar';

  @override
  String get licencesInVoice => 'Na transcrição de voz';

  @override
  String get licencesInTranslation => 'Na tradução de mensagens';

  @override
  String get settingsCopyLinkHint => 'Copiar link';

  @override
  String get motionNoRelayYet => 'AINDA SEM RETRANSMISSOR';

  @override
  String get motionTheRouteIsUp => 'A rota está aberta';

  @override
  String get motionMessagesGoOnceARelay => 'As mensagens saem assim que um retransmissor responder por esta rota.';

  @override
  String get motionOffline => 'OFFLINE';

  @override
  String get motionNoNetwork => 'Sem rede';

  @override
  String get motionTorPicksUpAgain => 'Sem rede, nada sai. O Tor continua assim que ela voltar.';

  @override
  String deliveryModeStateLast(String state, Object last) {
    return '$state · $last';
  }

  @override
  String homeWaitingState(int count, String state) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esperando · $state',
    );
    return '$_temp0';
  }

  @override
  String get settingsIconAndNotifications => 'Ícone e notificações';

  @override
  String iconSettingsValue(String icon) {
    return '$icon, notificações neutras';
  }

  @override
  String get iconSectionTitle => 'Ícone do app';

  @override
  String get iconHint => 'Sua tela inicial e sua lista de apps mostram este ícone e este nome no lugar do Kryfo.';

  @override
  String get iconHintKryfo => 'Escolha um ícone e um nome comuns para a tela inicial e a lista de apps.';

  @override
  String get iconWhatChanges => 'O que isso muda';

  @override
  String iconConfirmTitle(String name) {
    return 'Trocar o ícone para $name?';
  }

  @override
  String iconConfirmLine(String name) {
    return 'O Kryfo fecha e abre de novo. Se o ícone sair da tela inicial, procure $name nos seus apps e coloque-o de volta.';
  }

  @override
  String get iconConfirmButton => 'Trocar ícone';

  @override
  String get iconNoPinLine => 'Quem tocar nele vê o Kryfo. Com um PIN no app, a pessoa vê um teclado de PIN.';

  @override
  String get iconSetPin => 'Criar um PIN';

  @override
  String iconChanged(String name) {
    return 'Ícone trocado para $name';
  }

  @override
  String iconPreviewLabel(String name) {
    return 'Sua tela inicial vai mostrar $name';
  }

  @override
  String iconButtonLabel(String name) {
    return '$name, ícone do app';
  }

  @override
  String get notifShowAll => 'Nome e mensagem';

  @override
  String get notifShowNew => 'Só “Nova mensagem”';

  @override
  String get notifShowPlain => 'Neutras';

  @override
  String get notifPlainHint => 'Sem nome, sem mensagem, sem as cores do Kryfo. Um ícone neutro e uma linha.';

  @override
  String get notifPlainLine => 'Algo novo';

  @override
  String get notifPlainChannel => 'Avisos';

  @override
  String get notifHeaderLimit => 'O topo de cada notificação continua dizendo Kryfo. O Android não deixa um app mudar isso.';

  @override
  String get gettingMessagesWhatShows => 'O que as notificações mostram';

  @override
  String get iconSheetChangesTitle => 'O que muda';

  @override
  String get iconSheetChanges => 'O ícone e o nome na tela inicial e na lista de apps, o menu de compartilhar e a tela de apps abertos. Com Neutras, o que as notificações mostram.';

  @override
  String get iconSheetStaysTitle => 'O que continua Kryfo';

  @override
  String get iconSheetStays => 'A linha de cima de cada notificação, as páginas de configurações e de bateria do celular, a loja de apps e o próprio Kryfo quando alguém o abre.';

  @override
  String get iconSheetGlance => 'Aguenta uma olhada na sua tela inicial. Não esconde o Kryfo de quem olha as configurações do seu celular.';

  @override
  String get iconSheetPrivateSpace => 'Seu celular pode ter um jeito próprio de esconder apps: o espaço privado, nas configurações.';

  @override
  String get iconSheetSecureFolder => 'Seu celular pode ter um jeito próprio de esconder apps: a Pasta Segura, nas configurações.';

  @override
  String get iconSheetXiaomi => 'Seu celular pode ter um jeito próprio de esconder apps: ocultar apps, nas configurações.';

  @override
  String get androidIconNotes => 'Notas';

  @override
  String get androidIconWeather => 'Clima';

  @override
  String get androidIconTasks => 'Tarefas';

  @override
  String get androidIconNews => 'Notícias';

  @override
  String get androidServiceTitlePlain => 'Ativo';

  @override
  String get lockStateUnlockPlain => 'Desbloquear';

  @override
  String get iconSheetSaves => 'Enquanto um ícone neutro estiver ativo, novas fotos, vídeos e arquivos são salvos com nomes comuns nas pastas de sempre do seu celular. O que já foi salvo continua onde está.';

  @override
  String get deliveryModeGooglePush => 'Push do Google';

  @override
  String get deliveryModeGoogle => 'Google';

  @override
  String get notificationsLead => 'Como as mensagens novas chegam a este celular, como soam e o que mostram. Você pode mudar quando quiser.';

  @override
  String get notificationsLeadDesk => 'Como as mensagens novas chegam a este computador, como soam e o que mostram. Você pode mudar quando quiser.';

  @override
  String get notificationsHowTheyReachYou => 'Como as mensagens chegam a você';

  @override
  String get notificationsRecommended => 'Recomendado';

  @override
  String get notificationsGoogleBody => 'O Google vê quando seu celular acorda.\nNunca quem escreveu nem o que foi dito.\nNa hora e leve na bateria.';

  @override
  String get notificationsGoogleOnFast => 'No Rápido, nossos servidores veem seu IP enquanto acordam seu celular, mas nunca o guardamos.';

  @override
  String get notificationsGoogleStarting => 'Ativando…';

  @override
  String get notificationsGoogleNoStart => 'O push do Google não conseguiu começar. Confira a conexão e tente de novo.';

  @override
  String get notificationsGoogleNote => 'Despertares falsos são misturados, o que dificulta para o Google saber quando chegam as mensagens de verdade. Nosso retransmissor só guarda endereços que não consegue ligar entre si. O serviço de push roda no nosso segundo servidor. Os dois servidores juntos poderiam ligá-los, e com a ajuda do Google à sua conta Google. Apreender só um não basta, mas administramos os dois, então nós poderíamos. Se isso importa para você, escolha outro jeito. Conversas ocultas, salas além das primeiras e, de vez em quando, um contato comum, cerca de um mês em cada cinco, esperam a consulta que o Kryfo ainda faz a cada 15 minutos.';

  @override
  String get notificationsGoogleRefused => 'Nosso retransmissor não está aceitando alguns registros deste celular no momento. Essas conversas chegam com a consulta a cada 15 minutos, e o Kryfo continua tentando.';

  @override
  String get notificationsSoundAndVibration => 'Som e vibração';

  @override
  String get notificationsSoundHint => 'Nas configurações do próprio Android';

  @override
  String get notificationsEachShows => 'Cada notificação mostra';

  @override
  String get notificationsBatteryTips => 'Dicas de bateria';

  @override
  String get notificationsBatteryAllowed => 'Permitido';

  @override
  String get notificationsBatteryNotYet => 'Não permitido';

  @override
  String get notificationsMakerSwitch => 'O botão do fabricante do celular';

  @override
  String get onboardingHowYourMessages => 'Como suas mensagens *viajam*.';

  @override
  String get onboardingRouteLead => 'Você pode mudar isso quando quiser em Configurações.';

  @override
  String get onboardingRoutePrivateCost => 'Pelo Tor. Uma mensagem leva alguns segundos.';

  @override
  String get onboardingRoutePrivateGain => 'Ninguém fica sabendo seu endereço IP, nem nossos servidores.';

  @override
  String get onboardingRouteFastCost => 'Nossos servidores veem seu endereço IP enquanto você está conectado.\nSua rede pode ver que você usa o Kryfo.';

  @override
  String get onboardingRouteFastGain => 'Pula o Tor: mais rápido e gasta menos bateria.';

  @override
  String get onboardingRouteBlockedLead => 'O Kryfo fica no Tor, por uma ponte quando precisa.\nO Rápido está em Configurações, se você precisar.';

  @override
  String get onboardingRouteBlockedGain => 'Encontra sozinho um jeito de contornar bloqueios.';

  @override
  String get onboardingDeliveryHeadline => 'Quando as mensagens *chegam*.';

  @override
  String get onboardingDeliveryLead => 'Você pode mudar isso quando quiser em Notificações.';

  @override
  String get homeGoogleTitle => 'O push do Google chegou';

  @override
  String get homeGoogleLine => 'Na hora e poupa a bateria. O Google pode ver quando seu celular é acordado, nunca quem escreveu nem o que foi dito.';

  @override
  String get homeGoogleUse => 'Usar';

  @override
  String get homeGoogleOn => 'O push do Google está ligado';

  @override
  String get homeGoogleGoneTitle => 'O push do Google não está disponível';

  @override
  String get appNotificationsLink => 'Notificações →';

  @override
  String devGooglePushes(int got, int low) {
    return 'Pushes do Google $got · rebaixados $low';
  }

  @override
  String get passFieldLabel => 'Frase-senha';

  @override
  String get padUseLetters => 'Usar letras';

  @override
  String get padUseDigits => 'Usar números';

  @override
  String get passWeak => 'Fraca';

  @override
  String get passFair => 'Razoável';

  @override
  String get passStrong => 'Forte';

  @override
  String passStrengthIs(Object level) {
    return 'Força: $level';
  }

  @override
  String get lockKeyBusy => 'O chip de segurança do celular está ocupado. Tente de novo daqui a pouco.';

  @override
  String get lockKeyLocked => 'Desbloqueie o celular uma vez com o PIN dele e tente de novo.';

  @override
  String get lockKeyWaiting => 'O chip de segurança do celular ainda está verificando';

  @override
  String get lockKeyLost => 'Este celular perdeu a chave que confere seus PINs, então alguns PINs podem não abrir. Dá para redefinir o Kryfo e restaurar um backup.';

  @override
  String get lockKeyReset => 'Redefinir o Kryfo';

  @override
  String get lockKeyResetTitle => 'Redefinir o Kryfo?';

  @override
  String get lockKeyResetLine => 'Tudo o que o Kryfo tem neste celular é apagado e o Kryfo fecha. Depois você pode restaurar um backup. As conversas ocultas só voltam de um backup feito enquanto estavam abertas.';

  @override
  String get lockKeyResetSureTitle => 'Isso não pode ser desfeito';

  @override
  String get lockKeyResetSureLine => 'Todas as conversas, chaves e ajustes do Kryfo neste celular somem agora.';

  @override
  String get lockKeyResetSure => 'Apagar tudo';

  @override
  String get flowVaultPassLine => 'Pelo menos 12 caracteres. O teclado do celular vê o que você digita, então use um que não aprenda nem sincronize palavras.';

  @override
  String get flowVaultPassLineDesk => 'Pelo menos 12 caracteres. Use uma que você não usa em nenhum outro lugar.';

  @override
  String get flowVaultPassAgain => 'A mesma frase-senha de novo';

  @override
  String get cardTitle => 'Conclua a atualização de segurança';

  @override
  String get cardLine => 'Se você usa outros PINs, digite cada um aqui uma vez.';

  @override
  String get cardType => 'Digitar um PIN';

  @override
  String get cardAnswer => 'Pronto. Digite outro, ou toque em Pronto quando terminar.';

  @override
  String get keyLine => 'Seus PINs só funcionam neste celular. Se o celular um dia perder a chave que os confere, será preciso redefinir o Kryfo e restaurar um backup. As conversas ocultas só voltam de um backup feito enquanto estavam abertas.';

  @override
  String get keyLineUnlocked => 'Seus PINs só funcionam neste celular, e só enquanto ele está desbloqueado. Se o celular um dia perder a chave que os confere, será preciso redefinir o Kryfo e restaurar um backup. As conversas ocultas só voltam de um backup feito enquanto estavam abertas.';

  @override
  String get keyLineScreenLock => 'Ative um bloqueio de tela no celular para que esta proteção valha também quando ele estiver bloqueado.';

  @override
  String get fileServerTryLater => 'O servidor de arquivos está cheio agora. Tente de novo daqui a pouco.';

  @override
  String fileTooBigUntilUpdate(String size, String max) {
    return 'Este arquivo tem $size. Nesta conversa os arquivos podem ter até $max até que todos atualizem o Kryfo.';
  }

  @override
  String fileOverUntilUpdate(String max) {
    return 'Nesta conversa os arquivos podem ter até $max até que todos atualizem o Kryfo. Este é maior.';
  }

  @override
  String get fileDayLimit => 'Você já enviou muitos arquivos grandes hoje. Tente de novo amanhã.';

  @override
  String get groupShotsBlocksAll => 'Bloqueia capturas e gravação de tela em todos os celulares deste grupo, e também copiar, encaminhar ou salvar as mensagens dos outros.';

  @override
  String get groupShotsBlocksAllDesk => 'Desativa aqui copiar, encaminhar e salvar as mensagens dos outros. O Kryfo para Android também bloqueia capturas e gravação de tela.';

  @override
  String get groupShotsStartsWhenAll => 'Esperando todos aqui poderem bloquear capturas no aparelho';

  @override
  String get groupShotsOnForAll => 'Ativado para todos aqui';

  @override
  String get groupShotsOnForAllDesk => 'Ativado no Kryfo para Android';

  @override
  String get groupShotsOffAdminOnly => 'Desativado. Só o admin pode mudar isso';

  @override
  String get groupShotsWaitAdminOnly => 'Esperando todos aqui poderem bloquear capturas no aparelho. Só o admin pode mudar isso';

  @override
  String get groupShotsOnAdminOnly => 'Ativado para todos aqui. Só o admin pode mudar isso';

  @override
  String get groupShotsOnAdminOnlyDesk => 'Ativado no Kryfo para Android. Só o admin pode mudar isso';

  @override
  String groupShotsWaitingFor(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esperando $countString pessoas',
      one: 'Esperando $countString pessoa',
    );
    return '$_temp0';
  }

  @override
  String get groupShotsWaitingTitle => 'Ainda não incluídos';

  @override
  String get groupShotsWaitingHint => 'O bloqueio de capturas vale para todos assim que os aparelhos dessas pessoas puderem bloquear capturas. Toque em alguém para remover do grupo.';

  @override
  String get groupShotsNeedsUpdate => 'Ainda não consegue bloquear capturas no aparelho, ou não ficou online desde então';

  @override
  String get groupShotsBlockedByYou => 'Bloqueado por você';

  @override
  String get groupShotsYouTurnedOnWait => 'Você ativou o bloqueio de capturas. Ele vale para todos quando todos aqui puderem bloquear capturas no aparelho.';

  @override
  String groupShotsTheyTurnedOnWait(String name) {
    return '$name ativou o bloqueio de capturas. Ele vale para todos quando todos aqui puderem bloquear capturas no aparelho.';
  }

  @override
  String get groupShotsStarted => 'O bloqueio de capturas está ativado para todos aqui. Copiar, encaminhar e salvar as mensagens dos outros também fica desativado.';

  @override
  String get groupShotsStartedDesk => 'O bloqueio de capturas está ativado no Kryfo para Android. Copiar, encaminhar e salvar as mensagens dos outros também fica desativado.';

  @override
  String get groupShotsPaused => 'Alguém aqui ainda não consegue bloquear capturas no aparelho. Volta a valer para todos quando conseguir.';

  @override
  String get groupShotsCantYet => 'Ainda não bloqueia capturas';

  @override
  String get groupShotsAddTitle => 'Adicionar mesmo assim?';

  @override
  String get groupShotsAddPauses => 'O bloqueio de capturas não vai valer para todos aqui até que possam bloquear capturas no aparelho.';

  @override
  String get groupShotsLeaveStays => 'O bloqueio de capturas continua como está.';

  @override
  String get groupShotsBlockedHere => 'O Kryfo bloqueia capturas de tela neste grupo';

  @override
  String get groupShotsBlockedHereDesk => 'Copiar, encaminhar e salvar está desativado neste grupo';

  @override
  String get groupShotsMenuNote => 'Copiar, encaminhar e salvar as mensagens dos outros está desativado neste grupo';

  @override
  String get groupShotsKeptOpen => 'Abrir arquivos dos outros em outros apps está desativado neste grupo';

  @override
  String get groupShotsOldNotice => 'Ativei o bloqueio de capturas de tela neste grupo. Seu Kryfo ainda não consegue fazer isso, então atualize, por favor.';

  @override
  String get captureShotTaken => 'Captura de tela feita. Ninguém mais foi avisado.';

  @override
  String get captureRecording => 'Esta tela está sendo gravada. Ninguém mais foi avisado.';

  @override
  String get settingsDevices => 'Aparelhos';

  @override
  String get devicesLinkedDevices => 'Aparelhos conectados';

  @override
  String get devicesThisPhoneOnly => 'Só este celular';

  @override
  String get devicesThisPhoneOnlyDesk => 'Só este computador';

  @override
  String get devicesNameSeparator => ', ';

  @override
  String get devicesThisPhone => 'Este celular';

  @override
  String get devicesThisPhoneDesk => 'Este computador';

  @override
  String get devicesOnlyThisPhone => 'Só este celular pode conectar ou remover aparelhos';

  @override
  String get devicesOnlyThisPhoneDesk => 'Só este computador pode conectar ou remover aparelhos';

  @override
  String devicesLinkedOn(Object date) {
    return 'Conectado em $date';
  }

  @override
  String get devicesUsedToday => 'Usado hoje';

  @override
  String get devicesUsedThisWeek => 'Usado esta semana';

  @override
  String get devicesUsedThisMonth => 'Usado este mês';

  @override
  String get devicesNotUsedYet => 'Ainda não usado';

  @override
  String get devicesUnlinksToday => 'Desconecta hoje se você não abrir';

  @override
  String get devicesUnlinksTomorrow => 'Desconecta amanhã se você não abrir';

  @override
  String devicesUnlinksSoon(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Desconecta em $daysString dias se você não abrir',
    );
    return '$_temp0';
  }

  @override
  String get devicesEmptyTitle => 'Kryfo no seu computador';

  @override
  String get devicesEmptyLine => 'Conecte um computador para ler e enviar suas mensagens nele.';

  @override
  String get devicesContactsSeeNothing => 'Os apps dos seus contatos não mostram seus aparelhos.';

  @override
  String get devicesUnusedRule => 'Um aparelho que você não abre por 30 dias se desconecta sozinho e apaga suas conversas dele.';

  @override
  String get devicesFull => 'Todas as vagas para seus aparelhos estão em uso. Remova um para conectar outro.';

  @override
  String get devicesLinkADevice => 'Conectar um aparelho';

  @override
  String get devicesRemoveAll => 'Remover todos os outros aparelhos';

  @override
  String get devicesRemoveAllTitle => 'Remover todos os outros aparelhos?';

  @override
  String get devicesRemoveAllLine => 'Quando os apps dos seus contatos receberem a mudança, eles param de receber mensagens novas e não podem enviar como você. Este celular guarda tudo.';

  @override
  String get devicesRemoveAllYes => 'Remover todos';

  @override
  String get devicesRemovedAll => 'Agora só este celular';

  @override
  String devicesRemoveTitle(Object name) {
    return 'Remover $name?';
  }

  @override
  String get devicesRemoveLine => 'Quando os apps dos seus contatos receberem a mudança, ele para de receber mensagens novas e não pode enviar como você. Ele apaga suas conversas na próxima vez que ficar online.';

  @override
  String get devicesRemove => 'Remover';

  @override
  String devicesRemoved(Object name) {
    return '$name removido';
  }

  @override
  String get devicesRename => 'Renomear';

  @override
  String devicesRenameTitle(Object name) {
    return 'Renomear $name';
  }

  @override
  String get devicesRenameLine => 'Só você vê este nome. Seus contatos nunca veem.';

  @override
  String get devicesNameComputer => 'Computador';

  @override
  String get devicesDeviceCode => 'Código do aparelho';

  @override
  String get devicesDeviceCodeLine => 'O mesmo código aparece no próprio aparelho, em Configurações.';

  @override
  String get devicesLinkStep1 => 'Abra o Kryfo no seu computador. Ele mostra um código.';

  @override
  String get devicesLinkStep2 => 'Escaneie o código com este celular.';

  @override
  String get devicesLinkStep3 => 'Confira se as duas telas mostram os mesmos seis números.';

  @override
  String get devicesHistory => 'Histórico';

  @override
  String get devicesHistoryCopy => 'Copiar minhas conversas';

  @override
  String get devicesHistoryCopyHint => 'Suas mensagens, com fotos, vídeos e mensagens de voz dos últimos 30 dias.';

  @override
  String get devicesHistoryNone => 'Só contatos e grupos';

  @override
  String get devicesHistoryNoneHint => 'Eles vêm sem nenhuma mensagem.';

  @override
  String get devicesSkipMedia => 'Pular fotos e vídeos';

  @override
  String get devicesSkipMediaHint => 'Só o texto é copiado. Mais rápido e com menos coisa guardada no aparelho.';

  @override
  String get devicesHiddenStay => 'As conversas ocultas e o disfarce ficam neste celular.';

  @override
  String get devicesHiddenStayDesk => 'As conversas ocultas e o disfarce ficam neste computador.';

  @override
  String get devicesScanCode => 'Escanear o código';

  @override
  String get devicesLinkReaching => 'Procurando o aparelho';

  @override
  String get devicesLinkReachingLine => 'Deixe o Kryfo aberto nos dois. Pelo Tor isso pode levar um minuto.';

  @override
  String get devicesLinkCompare => 'Os números são iguais?';

  @override
  String get devicesLinkCompareLine => 'O novo aparelho também mostra seis números. Conecte só se forem iguais.';

  @override
  String get devicesLinkMatch => 'São iguais';

  @override
  String get devicesLinkNoMatch => 'Não são iguais';

  @override
  String get devicesLinkLinking => 'Conectando';

  @override
  String get devicesLinkLinkingLine => 'Preparando o novo aparelho. Deixe os dois abertos.';

  @override
  String get devicesLinkDone => 'Aparelho conectado';

  @override
  String get devicesLinkDoneLine => 'Ele aparece em Aparelhos conectados, onde você pode renomear ou remover.';

  @override
  String get devicesLinkUnreached => 'Não foi possível alcançar o aparelho';

  @override
  String get devicesLinkUnreachedLine => 'Confira se o Kryfo está aberto no novo aparelho mostrando o código e tente de novo.';

  @override
  String get devicesLinkStopped => 'Nada foi conectado';

  @override
  String get devicesLinkStoppedLine => 'Os números precisam ser iguais. Comece de novo com um código novo.';

  @override
  String get devicesLinkInterruptedLine => 'Algo interrompeu a conexão. Comece de novo com um código novo.';

  @override
  String get devicesLinkAlreadyLine => 'Este computador já está conectado. Remova-o em Aparelhos conectados e conecte de novo.';

  @override
  String get scanLinkTitle => 'Escanear o código do aparelho';

  @override
  String get scanLinkPoint => 'Aponte para o código no novo aparelho';

  @override
  String get scanLinkNotOne => 'Esse não é um código de conexão';

  @override
  String get onboardingLinkToMyPhone => 'Conectar ao meu celular';

  @override
  String get joinTitle => 'Conectar ao seu celular';

  @override
  String get joinStep1 => 'Abra o Kryfo no seu celular.';

  @override
  String get joinStep2 => 'Vá em Configurações, depois Aparelhos conectados, depois Conectar um aparelho.';

  @override
  String get joinStep3 => 'Escaneie este código com o seu celular.';

  @override
  String get joinWaiting => 'Esperando o seu celular';

  @override
  String get joinPreparing => 'Preparando o seu código';

  @override
  String get joinPreparingLine => 'O Kryfo está se conectando. Seu código aparece assim que este computador estiver online.';

  @override
  String get joinPreparingSlow => 'A primeira vez pode levar um ou dois minutos enquanto o Tor se conecta.';

  @override
  String get homeLinkedChatsComing => 'Suas conversas ainda estão chegando do seu celular.';

  @override
  String get joinCodeLife => 'O código vale por dez minutos.';

  @override
  String get joinCompareLine => 'Seu celular também mostra seis números. Continue só se forem iguais.';

  @override
  String get joinLinking => 'Conectando ao seu celular';

  @override
  String get joinLinkingLine => 'Deixe o Kryfo aberto no celular até terminar.';

  @override
  String get joinDone => 'Conectado ao seu celular';

  @override
  String get joinDoneLine => 'As novas mensagens chegam também a este aparelho. O número da chave da sua conta:';

  @override
  String get joinOpen => 'Abrir o Kryfo';

  @override
  String get joinUnreached => 'Não foi possível alcançar o seu celular';

  @override
  String get joinUnreachedLine => 'Confira se o celular está online com o Kryfo aberto e tente um código novo.';

  @override
  String get devicesNewNotice => 'Novo aparelho conectado';

  @override
  String devicesNewNoticeLine(Object name, Object date) {
    return '$name foi conectado à sua conta em $date. Abra Aparelhos conectados para ver.';
  }

  @override
  String get devicesNewNoticeMany => 'Novos aparelhos conectados';

  @override
  String devicesNewNoticeManyLine(Object names) {
    return '$names foram conectados à sua conta. Abra Aparelhos conectados para ver.';
  }

  @override
  String get devicesNewNoticeOpen => 'Abrir';

  @override
  String get settingsLinkedToLine => 'Conectado ao seu celular. Backups e convites ficam no celular.';

  @override
  String get devicesYourPhone => 'Seu celular';

  @override
  String get desktopLockTitle => 'O Kryfo está bloqueado';

  @override
  String get desktopLockBody => 'Digite a frase-senha deste computador.';

  @override
  String get desktopLockNewTitle => 'Bloquear o Kryfo neste computador';

  @override
  String get desktopLockNewBody => 'O Kryfo vai pedir esta frase-senha sempre que abrir. Ela bloqueia suas mensagens, fotos, mensagens de voz, arquivos, contatos e chaves neste computador.';

  @override
  String get desktopLockHonest => 'Quem copiar a pasta do Kryfo pode testar frases-senha no próprio computador, tão rápido quanto ele permitir. Quatro ou mais palavras aleatórias resistem. Uma frase-senha curta, não.';

  @override
  String get desktopLockForgot => 'Sem a frase-senha nenhuma das suas mensagens, arquivos ou chaves aqui pode ser aberta, nem por nós.';

  @override
  String get desktopLockField => 'Frase-senha';

  @override
  String get desktopLockRepeat => 'A mesma frase-senha de novo';

  @override
  String get desktopLockSet => 'Bloquear com esta frase-senha';

  @override
  String get desktopLockOpen => 'Abrir o Kryfo';

  @override
  String desktopLockShort(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pelo menos $countString caracteres';
  }

  @override
  String get desktopLockMismatch => 'As duas frases-senha não são iguais';

  @override
  String get desktopLockWrong => 'Essa não é a frase-senha';

  @override
  String get desktopLockFailed => 'O Kryfo não conseguiu abrir o bloqueio aqui. Tente abri-lo de novo.';

  @override
  String get desktopTrayQuit => 'Sair do Kryfo';

  @override
  String get desktopTrayTip => 'O Kryfo está aberto e recebendo mensagens';

  @override
  String get desktopTrayLockedTip => 'Abra o Kryfo para começar a receber mensagens';

  @override
  String get desktopTrayStillRunning => 'O Kryfo continua aberto na bandeja do sistema. Para sair, use o ícone dele na bandeja.';

  @override
  String get desktopRunSection => 'Neste computador';

  @override
  String get desktopTrayHint => 'As mensagens continuam chegando com a janela fechada.';

  @override
  String get desktopTrayOffLine => 'Fechar a janela encerra o Kryfo.\nAs mensagens chegam quando você abrir de novo.';

  @override
  String get desktopTrayNoneLine => 'Este desktop não tem ícone na bandeja do sistema.\nFechar a janela encerra o Kryfo.';

  @override
  String get desktopStartRow => 'Abrir ao ligar o computador';

  @override
  String get desktopStartHint => 'O Kryfo inicia na bandeja do sistema quando você entra neste computador.';

  @override
  String get desktopStartRefused => 'Este computador não deixou o Kryfo abrir junto com ele.\nO Kryfo abre quando você mesmo o iniciar.';

  @override
  String get desktopStartHeldOff => 'O Windows deixou o Kryfo desativado nos aplicativos de inicialização.\nAtive em Configurações do Windows, Aplicativos, Inicialização.';

  @override
  String get desktopMicBlocked => 'O Kryfo pode gravar quando o Windows deixar os aplicativos da área de trabalho usarem o microfone, em Configurações, Privacidade e segurança, Microfone.';

  @override
  String get desktopMicNone => 'Conecte um microfone para gravar um áudio.';

  @override
  String get desktopNoCamera => 'O Kryfo ainda não consegue usar uma câmera neste computador. Use o link ou o código.';

  @override
  String get desktopAlreadyOpen => 'O Kryfo já está aberto neste computador.';

  @override
  String get desktopFolderNotYours => 'A pasta do Kryfo pertence a outra conta deste computador, então o Kryfo não vai abri-la.';

  @override
  String get desktopFolderNotPrivate => 'O Kryfo não conseguiu deixar a pasta dele só para você, então não vai abrir.';

  @override
  String get desktopLockOtherVersion => 'Este bloqueio foi feito por outra versão do Kryfo, que esta não consegue ler.';

  @override
  String get desktopNoMemoryFolder => 'O Kryfo precisa de uma pasta privada na memória enquanto roda, e este computador não oferece nenhuma, então ele não vai abrir.';

  @override
  String get inviteNotYet => 'Este convite ainda não é válido. Confira a hora do seu celular.';

  @override
  String get inviteNotYetDesk => 'Este convite ainda não é válido. Confira a hora do seu computador.';

  @override
  String get inviteExpired => 'Este convite expirou. Peça um novo.';

  @override
  String get inviteDamaged => 'Este convite está danificado. Peça um novo.';

  @override
  String get helloSent => 'Pedido enviado. A pessoa verá quando estiver online.';

  @override
  String get inviteNeeds06 => 'Requer o Kryfo 0.6 ou mais recente.';

  @override
  String get helloSentOld => 'Pedido enviado. Se a pessoa usar uma versão antiga do Kryfo, precisará atualizar primeiro.';

  @override
  String get modesPickHow => 'Escolha como suas mensagens viajam. Você pode mudar quando quiser.';

  @override
  String get modesPrivate => 'Privado';

  @override
  String get modesPrivateTag => 'Tor · pontes quando preciso';

  @override
  String get modesPrivateLine => 'Ninguém fica sabendo seu endereço IP nem quem você é, nem nossos servidores. Encontra sozinho um jeito de contornar bloqueios.';

  @override
  String get modesDefault => 'Padrão';

  @override
  String get modesFastTag => 'Direto para nossos servidores';

  @override
  String get modesFastLine => 'Pula o Tor, então as mensagens chegam mais rápido e gastam menos bateria. Nossos servidores veem seu endereço IP só enquanto você está conectado, e nunca registram nem guardam. Seus contatos nunca veem. Sua rede pode ver que você se conecta ao Kryfo.';

  @override
  String get modesFastConnected => 'Rápido · conectado';

  @override
  String get modesFastConnecting => 'Rápido · conectando';

  @override
  String get modesFastDown => 'Rápido · nossos servidores não respondem';

  @override
  String get modesBackupReady => 'Um reserva está sempre pronto, então você continua conectado mesmo se um cair.';

  @override
  String get modesDetails => 'Detalhes';

  @override
  String get modesBothLine => 'Os dois mantêm cada mensagem com criptografia de ponta a ponta. Só muda quem pode ver seu endereço IP.';

  @override
  String get modesConnectionBridges => 'Conexão e pontes';

  @override
  String get modesWhatServersSee => 'O que nossos servidores podem ver';

  @override
  String get serversTitle => 'Servidores do Rápido';

  @override
  String get serversLine => 'Cada mensagem vai para os dois servidores ao mesmo tempo. O que responde primeiro a leva, e o outro assume se um parar.';

  @override
  String get serversOne => 'Servidor 1';

  @override
  String get serversTwo => 'Servidor 2 · segundo provedor';

  @override
  String get serversConnected => 'Conectado';

  @override
  String get serversConnecting => 'Conectando';

  @override
  String get serversNotAnswering => 'Não responde';

  @override
  String serversMs(int ms) {
    return '$ms ms';
  }

  @override
  String get serversQuicker => 'Mais rápido';

  @override
  String get serversBackups => 'Retransmissores públicos';

  @override
  String get serversBackupsLine => 'Usados enquanto o Servidor 1 está fora, e só pelo Tor, então nunca veem seu endereço IP.';

  @override
  String get serversStandingBy => 'Em espera';

  @override
  String get serversInUse => 'Em uso';

  @override
  String get homeMergedTitle => 'Retransmissor e Rápido agora são um só';

  @override
  String get homeMergedLine => 'Você está no Rápido. Um servidor reserva está sempre pronto, então você continua conectado mesmo se um cair. Nossos servidores veem seu endereço IP, nunca o que você diz.';

  @override
  String get homeMergedGotIt => 'Entendi';

  @override
  String get homeMergedUsePrivate => 'Usar Privado no lugar';

  @override
  String get homeOursDownTitle => 'Nossos servidores não respondem';

  @override
  String get homeOursDownLine => 'Depois de alguns minutos, quando o Tor consegue passar, as mensagens também vão por retransmissores públicos, e voltam aos nossos servidores assim que um responde.';

  @override
  String get homeUsePrivate => 'Usar Privado';

  @override
  String get homeSwitchedToPrivate => 'Mudou para Privado';

  @override
  String get homeUseFast => 'Usar Rápido';

  @override
  String get homeSwitchedToFastRoute => 'Mudou para Rápido';

  @override
  String get bridgesBridgeFirstFastSeen => 'Deixe o Kryfo encontrar uma ponte que passe. O Rápido também funciona, mas esta rede pode ver que você se conecta ao Kryfo.';

  @override
  String get appServersNotAnswering => 'Servidores sem resposta';

  @override
  String get settingsPrivateTor => 'Privado · Tor';

  @override
  String get seenOurServers => 'Nossos servidores';

  @override
  String get seenOurServersCould => 'Nossos servidores poderiam';

  @override
  String get seenIpWhy => 'No Privado tudo sai pelo Tor e nossos servidores veem um nó de saída, nunca você. No Rápido a conexão vai direto para nossos dois servidores: eles veem seu endereço IP enquanto você está conectado e não guardam registro. Enquanto o primeiro está fora, o Rápido também usa retransmissores públicos, só pelo Tor.';

  @override
  String get chatAlbumItDisappearsWithNo => 'Será excluído para todos.';

  @override
  String get groupChatAlbumItDisappearsWithNo => 'Será excluído para todos.';

  @override
  String get homeInviteSomeone => 'Convidar um amigo para o Kryfo';

  @override
  String get onboardingInviteHeadline => 'Agora, *convide alguém*.';

  @override
  String get onboardingInviteLead => 'Envie um link em qualquer mensageiro.\nEle abre o Kryfo ou mostra onde baixá-lo.';

  @override
  String get onboardingInviteSomeone => 'Convidar alguém →';

  @override
  String get onboardingInviteGettingReady => 'Preparando seu link…';

  @override
  String inviteShareText(Object myId, Object link, Object download) {
    return 'Me adicione no Kryfo. Lá meu nome é $myId\n\nToque para me adicionar:\n$link\n\nAinda não tem o Kryfo? Baixe aqui:\n$download\n\nO Kryfo é um mensageiro privado. Sem número de telefone, sem e-mail.';
  }

  @override
  String get inviteNotReady => 'Seu link está quase pronto. Tente de novo em um instante.';

  @override
  String get photoCropTitle => 'Mover e ajustar';

  @override
  String get photoCropUse => 'Usar foto';

  @override
  String get photoCropLabel => 'Sua foto no círculo. Pince para ampliar, arraste para mover';

  @override
  String get photoCouldNotUse => 'Tente outra foto. Não foi possível ler esta.';

  @override
  String get photoTake => 'Tirar uma foto';

  @override
  String get photoChoose => 'Escolher da galeria';

  @override
  String get photoPickFace => 'Escolher um rosto';

  @override
  String get photoView => 'Ver foto';

  @override
  String get photoRemove => 'Remover foto';

  @override
  String get photoYourPhoto => 'Sua foto';

  @override
  String get photoYourPhotoLine => 'Só seus contatos veem, com criptografia de ponta a ponta.';

  @override
  String get photoSetTheirs => 'Definir uma foto';

  @override
  String get photoChangeTheirs => 'Trocar foto';

  @override
  String get photoOnlyHere => 'Só neste celular';

  @override
  String get photoOnlyHereDesk => 'Só neste computador';

  @override
  String photoForThem(Object name) {
    return 'Uma foto para $name';
  }

  @override
  String get photoOnlyHereLine => 'Só você vê. Fica neste celular.';

  @override
  String get photoOnlyHereLineDesk => 'Só você vê. Fica neste computador.';

  @override
  String photoOf(Object name) {
    return 'Foto de $name';
  }

  @override
  String get groupPhotoTitle => 'Foto do grupo';

  @override
  String get groupPhotoLine => 'Todos no grupo veem, com criptografia de ponta a ponta.';

  @override
  String get historyChatStaysShots => 'Esta conversa fica no seu celular porque as capturas de tela estão bloqueadas nela.';

  @override
  String chatDeviceOlderKryfo(String name) {
    return '$name usa uma versão mais antiga do Kryfo. Responda pelo seu celular até a atualização.';
  }

  @override
  String chatDeviceNotYet(String name) {
    return '$name ainda não pode receber mensagens deste computador. Responda pelo seu celular.';
  }

  @override
  String chatDeviceWaitingForApp(String name) {
    return 'Aguardando o app de $name reconhecer este computador. Por enquanto, responda pelo seu celular.';
  }

  @override
  String chatDeviceQuietAWhile(String name) {
    return '$name não escreve há um tempo. Por enquanto, responda pelo seu celular.';
  }

  @override
  String get linkedClearHereOnly => 'Todas as mensagens daqui são apagadas só deste computador. Seu celular as mantém.';

  @override
  String get linkedDeleteHereOnly => 'Todas as mensagens e o contato saem só deste computador. Seu celular mantém a conversa.';

  @override
  String get linkedBlockHereOnly => 'As mensagens dessa pessoa param de chegar a este computador. Ela não fica sabendo. Bloqueie no seu celular para que parem lá também.';

  @override
  String get historyCopyTitle => 'Histórico de conversas';

  @override
  String get historyCopyMaking => 'Preparando suas conversas';

  @override
  String get historyCopyMakingLine => 'Seu celular reúne o que vai ser copiado. Começa em um instante.';

  @override
  String get historyCopyGoing => 'Copiando suas conversas';

  @override
  String get historyCopyGoingLine => 'Mantenha os dois aparelhos online até terminar.';

  @override
  String historyCopySize(Object size) {
    return '$size no total';
  }

  @override
  String get historyCopyWaiting => 'Aguardando o outro aparelho';

  @override
  String get historyCopyWaitingLine => 'A cópia continua sozinha quando os dois aparelhos estiverem online.';

  @override
  String get historyCopyPaused => 'A cópia faz uma pausa curta';

  @override
  String get historyCopyPausedLine => 'Continua em um minuto.';

  @override
  String get historyCopyWhole => 'Todas as mensagens e arquivos chegaram';

  @override
  String get historyCopyWholeLine => 'Não falta nada.';

  @override
  String get historyCopyRows => 'Seus contatos e grupos chegaram';

  @override
  String get historyCopyRowsLine => 'Eles vieram sem nenhuma mensagem. As novas mensagens aparecem no aparelho a partir de agora.';

  @override
  String get historyCopyGaps => 'Quase todas as suas conversas chegaram';

  @override
  String get historyCopyGapsLine => 'Estas conversas têm menos no aparelho novo do que no seu celular.';

  @override
  String historyCopyGapMessages(Object got, Object want) {
    return 'Mensagens: $got de $want';
  }

  @override
  String historyCopyGapFiles(Object got, Object want) {
    return 'Arquivos: $got de $want';
  }

  @override
  String historyCopyLeft(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString itens ficaram no seu celular',
      one: '1 item ficou no seu celular',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyLeftWhy => 'Grandes demais ou ilegíveis para copiar.';

  @override
  String historyCopyLeftChats(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString conversas ficaram no seu celular',
      one: '1 conversa ficou no seu celular',
    );
    return '$_temp0';
  }

  @override
  String get historyCopyEnded => 'A cópia parou';

  @override
  String get historyCopyEndedLine => 'Não chega mais nada. Vincule o aparelho de novo para uma cópia nova.';

  @override
  String get historyCopyFailed => 'A cópia não conseguiu terminar';

  @override
  String get historyCopyFailedLine => 'Vincule o aparelho de novo para uma cópia nova.';

  @override
  String get historyCopyStays => 'Ficou no seu celular';

  @override
  String get historyCopySee => 'Ver a cópia';

  @override
  String a11yPinDigits(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dígitos',
      one: '1 dígito',
      zero: 'Nenhum dígito',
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
      one: '1 caractere',
      zero: 'Nenhum caractere',
    );
    return '$_temp0';
  }

  @override
  String get a11yBackupProgress => 'Progresso do backup';

  @override
  String get a11yRestoreProgress => 'Progresso da restauração';

  @override
  String get a11yExportProgress => 'Progresso da exportação';

  @override
  String get a11yLockFileProgress => 'Progresso do trancamento';

  @override
  String get a11yCleanProgress => 'Progresso da limpeza';

  @override
  String get a11yMessageActions => 'Ações da mensagem';

  @override
  String get a11yRecordVoiceNote => 'Gravar um áudio';

  @override
  String get a11yRecording => 'Gravando';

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
    return 'Vídeo, $date';
  }

  @override
  String a11yVideoFrom(String name, String date) {
    return 'Vídeo de $name, $date';
  }

  @override
  String a11yNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString novas mensagens',
      one: 'Nova mensagem',
    );
    return '$_temp0';
  }

  @override
  String get wideSelectChat => 'Escolha uma conversa';

  @override
  String get wideSelectChatLine => 'Escolha uma conversa na lista para começar a escrever.';

  @override
  String get wideListWidth => 'Largura da lista de conversas';

  @override
  String transferDoneOf(String done, String total) {
    return '$done de $total';
  }

  @override
  String transferDoneLeft(String done, String left) {
    return '$done · $left';
  }

  @override
  String get transferLeftSoon => 'falta menos de um minuto';

  @override
  String transferLeftMinutes(String n) {
    return 'faltam uns $n min';
  }

  @override
  String transferLeftHours(String n) {
    return 'faltam umas $n h';
  }

  @override
  String transferSending(String detail) {
    return 'Enviando · $detail';
  }

  @override
  String transferReceiving(String detail) {
    return 'Recebendo · $detail';
  }

  @override
  String transferBoth(String detail) {
    return 'Enviando e recebendo · $detail';
  }

  @override
  String get transferPause => 'Pausar';

  @override
  String get transferPauseDownload => 'Pausar o download';

  @override
  String get transferDownload => 'Baixar';

  @override
  String get transferResume => 'Retomar';

  @override
  String get transferOnWifi => 'Baixa no Wi-Fi';

  @override
  String transferPausedAt(String detail) {
    return 'Pausado · $detail';
  }

  @override
  String transferWaitsWifiAt(String detail) {
    return 'Aguardando Wi-Fi · $detail';
  }

  @override
  String get transferTapToDownload => 'Toque para receber';

  @override
  String transferSizeLine(String size, String state) {
    return '$size · $state';
  }

  @override
  String get transferNoteTitle => 'Transferência de arquivos';

  @override
  String get transferChannel => 'Transferências de arquivos';

  @override
  String get transferChannelLine => 'Aparece enquanto arquivos são enviados ou baixados. Nunca cita uma conversa ou um arquivo.';

  @override
  String get autoGetTitle => 'Download automático';

  @override
  String get autoGetLine => 'Os arquivos chegam sem toque, conforme você escolher aqui. Um que espera fica no servidor de arquivos para você, uma semana no máximo.';

  @override
  String get autoGetPhotos => 'Fotos';

  @override
  String get autoGetVideos => 'Vídeos';

  @override
  String get autoGetFiles => 'Arquivos';

  @override
  String get autoGetAlways => 'No Wi-Fi e nos dados móveis';

  @override
  String get autoGetWifi => 'Só no Wi-Fi';

  @override
  String get autoGetNever => 'Nunca, eu toco para baixar';

  @override
  String get autoGetVoice => 'Mensagens de voz sempre são baixadas.';

  @override
  String get settingsFiles => 'Arquivos';

  @override
  String get desktopLockAccountBody => 'Tudo o que o Kryfo guarda neste computador é criptografado. Ele abre com a sua conta de usuário.';

  @override
  String get desktopLockAddPassphrase => 'Adicionar uma frase-senha';

  @override
  String get desktopLockWithoutPassphrase => 'Sem ela, qualquer pessoa que use a sua conta de usuário pode abrir o Kryfo.';

  @override
  String get desktopLockKeyringRefused => 'O Kryfo não conseguiu guardar a chave no chaveiro deste computador. Adicione uma frase-senha no lugar.';

  @override
  String get desktopKeyMissing => 'Esta conta de usuário não tem a chave dos dados do Kryfo. Um backup do Kryfo traz tudo de volta. Se você moveu a pasta do Kryfo, adicione uma frase-senha na conta de usuário de onde ela veio e copie-a de novo.';

  @override
  String get desktopKeyUnreachable => 'O Kryfo não consegue chegar à chave neste computador agora. Desbloqueie o seu chaveiro se o computador pedir e tente de novo.';

  @override
  String get desktopPassRow => 'Frase-senha neste computador';

  @override
  String get desktopPassWindowsAccount => 'Bloqueado pela sua conta do Windows';

  @override
  String get desktopPassKeyring => 'Bloqueado pelo seu chaveiro';

  @override
  String get desktopPassOffBody => 'O Kryfo abre com a sua conta de usuário.';

  @override
  String get desktopPassOnBody => 'O Kryfo pede esta frase-senha toda vez que abre.';

  @override
  String get desktopPassChange => 'Mudar a frase-senha';

  @override
  String get desktopPassRemove => 'Remover a frase-senha';

  @override
  String get desktopPassCurrent => 'Frase-senha atual';

  @override
  String get desktopPassNew => 'Nova frase-senha';

  @override
  String get desktopPassStays => 'Este computador não tem um chaveiro que o Kryfo possa usar, então a frase-senha fica.';

  @override
  String get desktopPassAdded => 'Frase-senha adicionada';

  @override
  String get desktopPassRemoved => 'Frase-senha removida';

  @override
  String get desktopPassChanged => 'Frase-senha alterada';

  @override
  String get desktopPassRemoveBody => 'Digite a sua frase-senha para removê-la. Depois o Kryfo abre com a sua conta de usuário.';

  @override
  String get desktopKeyUnreachableWindows => 'O Kryfo não consegue chegar à chave no chip de segurança deste computador agora. Tente de novo daqui a pouco.';

  @override
  String get desktopLockAccountRefused => 'O Kryfo não conseguiu guardar a chave com a sua conta do Windows. Adicione uma frase-senha no lugar.';

  @override
  String get desktopPassStaysWindows => 'O Kryfo não conseguiu guardar a chave com a sua conta do Windows, então a frase-senha fica.';

  @override
  String get desktopBackupCardTitle => 'Um backup de vez em quando';

  @override
  String get desktopBackupCardLine => 'Se algo acontecer, um backup traz tudo de volta.';

  @override
  String get desktopBackupHint => 'Traz tudo de volta se este computador for redefinido.';

  @override
  String chatHealRestored(Object name) {
    return '$name configurou o Kryfo de novo';
  }

  @override
  String chatHealNewSession(Object name) {
    return 'O aparelho de $name iniciou uma nova sessão segura';
  }

  @override
  String chatHealHeldLine(Object name) {
    return 'Você já tinha verificado $name. Nada é enviado até você conferir o número ou continuar a conversa. As mensagens dessa pessoa continuam chegando.';
  }

  @override
  String get chatKeepChatting => 'Continuar a conversa';

  @override
  String chatNeedsUpdateToChat(Object name) {
    return '$name precisa atualizar o Kryfo para continuar a conversa';
  }

  @override
  String get restoreOlderTitle => 'Algumas conversas vão pausar';

  @override
  String restoreOlderOne(Object name) {
    return '$name usa uma versão anterior do Kryfo. A conversa de vocês vai pausar até essa pessoa atualizar.';
  }

  @override
  String restoreOlderTwo(Object first, Object second) {
    return '$first e $second usam uma versão anterior do Kryfo. Suas conversas com eles vão pausar até atualizarem.';
  }

  @override
  String restoreOlderMany(Object first, Object second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count pessoas',
      one: 'mais 1 pessoa',
    );
    return '$first, $second e $_temp0 usam uma versão anterior do Kryfo. Suas conversas com eles vão pausar até atualizarem.';
  }

  @override
  String settingsVersionAlpha(String version) {
    return '$version · alfa';
  }

  @override
  String get settingsDeskInTray => 'Aberto na bandeja do sistema';

  @override
  String get settingsDeskWhileOpen => 'Enquanto o Kryfo está aberto';

  @override
  String get onboardingDeskRunTitle => 'O Kryfo continua *aberto*.';

  @override
  String get onboardingDeskRunLead => 'Feche a janela e o Kryfo espera na bandeja do sistema.\nAs mensagens continuam chegando.\nVocê pode mudar as duas coisas em Configurações, Notificações.';

  @override
  String get savedLongPressAnyMessageDesk => 'Clique com o botão direito em qualquer mensagem e escolha salvar para guardá-la aqui.';

  @override
  String get chatFailedTapToRetryDesk => 'Falhou · clique para repetir';

  @override
  String get groupChatTapToRetryDesk => '! Clique para repetir';

  @override
  String get chatDropHereToSend => 'Solte aqui para enviar';

  @override
  String get chatDropHereToAdd => 'Solte aqui para adicionar';

  @override
  String trayRemove(String name) {
    return 'Remover $name';
  }

  @override
  String trayReadyToSend(Object count) {
    return 'Prontos para enviar: $count';
  }

  @override
  String get trayPastedPicture => 'Imagem colada';

  @override
  String get voiceSeeTranscription => 'Ver transcrição';

  @override
  String get voiceTranscribing => 'Transcrevendo…';

  @override
  String get voiceHideTranscription => 'Ocultar';

  @override
  String get voiceShowOriginalOnly => 'Ver só o original';

  @override
  String get voiceCouldNotTranscribe => 'Não deu para entender as palavras';

  @override
  String get voiceNoSpeech => 'Ninguém fala nesta mensagem';

  @override
  String get voiceTxNoMemory => 'Sem memória livre suficiente agora';

  @override
  String get voiceTranscriptLabel => 'Transcrição';

  @override
  String get voiceSettingsTitle => 'Transcrição de voz';

  @override
  String get voiceOnRow => 'Transcrever mensagens de voz';

  @override
  String get voiceOnHint => 'Oferecida sob cada mensagem de voz';

  @override
  String get voiceOffDeletes => 'Ao desativar, as transcrições salvas são apagadas.';

  @override
  String get voiceModelTitle => 'Modelo de voz';

  @override
  String voiceModelLine(Object size) {
    return 'Um só download de cerca de $size, para todos os idiomas.';
  }

  @override
  String get voiceModelPrivacy => 'Baixado pelo Tor e guardado neste celular. Suas mensagens de voz nunca saem dele.';

  @override
  String get voiceModelPrivacyDesk => 'Baixado pelo Tor e guardado neste computador. Suas mensagens de voz nunca saem dele.';

  @override
  String get voiceModelFailNoTor => 'O Tor ainda não está conectado. O modelo só é baixado pelo Tor, então tente de novo quando ele conectar.';

  @override
  String get voiceModelRemoveTitle => 'Remover o modelo de voz?';

  @override
  String get voiceModelRemoveLine => 'As transcrições já feitas ficam. As novas precisam do modelo de novo.';

  @override
  String get voiceKeptNote => 'As transcrições ficam guardadas, criptografadas, com a conversa neste celular e são apagadas com ela.';

  @override
  String get voiceKeptNoteDesk => 'As transcrições ficam guardadas, criptografadas, com a conversa neste computador e são apagadas com ela.';

  @override
  String get voiceNotNow => 'Agora não';

  @override
  String get linkCheckWaitLine => 'O envio espera até confirmar que este computador está conectado.';

  @override
  String get unlinkedTitle => 'Este aparelho foi desconectado';

  @override
  String get unlinkedRemovedLine => 'Seu celular o removeu da sua conta, então o Kryfo apagou tudo o que guardava aqui.';

  @override
  String get unlinkedUnusedLine => 'Ele não foi aberto por 30 dias, então o Kryfo apagou tudo o que guardava aqui.';

  @override
  String get unlinkedSilentLine => 'Ele ficou 30 dias sem notícias do seu celular, então o Kryfo apagou tudo o que guardava aqui.';

  @override
  String get unlinkedClockLine => 'O relógio dele foi atrasado, então o Kryfo apagou tudo o que guardava aqui para proteger suas conversas.';

  @override
  String get unlinkedBrokenLine => 'O Kryfo não conseguiu saber quando ele foi aberto pela última vez, então apagou tudo o que guardava aqui para proteger suas conversas.';

  @override
  String get unlinkedSelfLine => 'Você o desconectou, então o Kryfo apagou tudo o que guardava aqui.';

  @override
  String get unlinkedAgainLine => 'Seu celular guarda suas conversas. Para usar o Kryfo aqui de novo, conecte este aparelho ao seu celular.';

  @override
  String get unlinkedClose => 'Fechar o Kryfo';

  @override
  String get devicesLeave => 'Desconectar este aparelho';

  @override
  String get devicesLeaveTitle => 'Desconectar este aparelho?';

  @override
  String get devicesLeaveLine => 'O Kryfo avisa seu celular e apaga tudo o que guarda aqui. Seu celular guarda suas conversas.';

  @override
  String get devicesLeaveYes => 'Desconectar e apagar';

  @override
  String get devicesGoneNotice => 'Aparelho removido';

  @override
  String devicesGoneRemovedLine(Object name, Object date) {
    return '$name foi removido da sua conta em $date.';
  }

  @override
  String devicesGoneUnusedLine(Object name, Object date) {
    return '$name não foi usado por 30 dias, então foi removido da sua conta em $date.';
  }

  @override
  String devicesGoneItselfLine(Object name, Object date) {
    return '$name se desconectou sozinho em $date e apagou o que guardava.';
  }

  @override
  String get devicesChangedNotice => 'Seus aparelhos mudaram';

  @override
  String get devicesChangedLine => 'Abra Aparelhos conectados para ver o que mudou.';

  @override
  String get devicesUnknownNotice => 'Aparelho conectado em outro lugar';

  @override
  String get devicesUnknownLine => 'Outra cópia do Kryfo conectou um aparelho à sua conta. Este celular o tirou da sua lista.';

  @override
  String get albumPrevious => 'Anterior';

  @override
  String get albumNext => 'Próximo';

  @override
  String get notesHoldHintDesk => 'Clique com o botão direito em uma nota para copiar ou apagar.';

  @override
  String get pinsNothingPinnedHereYetDesk => 'Nada fixado aqui ainda. Clique com o botão direito em uma mensagem e escolha Fixar, e ela fica aqui esperando por todos na conversa.';

  @override
  String get chatGalleryDesk => 'Imagens';

  @override
  String get groupChatGalleryDesk => 'Imagens';

  @override
  String get photoChooseDesk => 'Escolher um arquivo de imagem';

  @override
  String get wallpaperFromYourPhotosDesk => 'De um arquivo de imagem';

  @override
  String get notificationsSoundAndVibrationDesk => 'Som';

  @override
  String get notificationsDeskSound => 'Som de notificação';

  @override
  String get notificationsDeskSoundKryfo => 'Sons do Kryfo';

  @override
  String get notificationsDeskSoundSystem => 'Som do sistema';

  @override
  String get notificationsPlaySoundHint => 'A cada notificação neste computador';

  @override
  String bridgesShareBridgeN(String n) {
    return 'Compartilhar ponte $n';
  }

  @override
  String get bridgesShareThisBridge => 'Compartilhar esta ponte';

  @override
  String get bridgesShareItPrivately => 'Compartilhe em particular, com pessoas de confiança. Uma ponte fora de páginas públicas continua funcionando por mais tempo.';

  @override
  String get bridgesCopyBridge => 'Copiar ponte';

  @override
  String get bridgesBridgeCopied => 'Ponte copiada';

  @override
  String get bridgesSendBridgeTo => 'Enviar a ponte para';

  @override
  String get linkedAddOnPhone => 'Adicione pessoas no seu celular. Elas aparecem aqui também.';

  @override
  String get linkedGroupOnPhone => 'Crie grupos no seu celular. Eles aparecem aqui também.';

  @override
  String get linkedLinkOnPhone => 'Abra este link no seu celular.';

  @override
  String get linkedDoOnPhone => 'Faça isso no seu celular.';

  @override
  String get linkedAskSent => 'Enviado para o seu celular. A pessoa aparece aqui assim que ele adicionar.';

  @override
  String linkedAskAdded(String name) {
    return '$name agora está nos seus contatos.';
  }

  @override
  String get linkedGroupAskSent => 'Enviado para o seu celular. O grupo aparece aqui assim que ele o criar.';

  @override
  String get linkedChangeAskSent => 'Enviado para o seu celular. A mudança aparece aqui assim que ele a fizer.';

  @override
  String linkedGroupMade(String name) {
    return '$name já está nos seus grupos.';
  }

  @override
  String get linkedRemoveOnPhone => 'Remova pessoas no seu celular.';

  @override
  String get groupMadeFromComputer => 'Criado pelo seu computador.';

  @override
  String groupMadeFromNamed(String name) {
    return 'Criado por $name.';
  }

  @override
  String get tipsTitle => 'Apoiar o Kryfo';

  @override
  String get tipsHeadline => 'Mantenha o Kryfo *gratuito para todos*';

  @override
  String get tipsLine => 'Sem anúncios, sem investidores, sem contas. Uma gorjeta ajuda a pagar os servidores e o trabalho no Kryfo.';

  @override
  String get tipsLeave => 'Deixar uma gorjeta';

  @override
  String get tipsYours => 'Seu';

  @override
  String get tipsAsking => 'Pedindo os preços ao Google Play';

  @override
  String get tipsBadgeOnly => 'Uma gorjeta dá a você um selo de apoiador e nada mais. Tudo no Kryfo continua gratuito para todo mundo, com ou sem gorjeta.';

  @override
  String get tipsThroughPlay => 'O pagamento passa pelo Google Play. Nunca vemos os dados do seu cartão nem o seu nome.';

  @override
  String get tipsBadgeStays => 'O selo fica neste celular. Em Eu você escolhe se ele aparece e se seus contatos o veem.';

  @override
  String get tipsRestore => 'Recuperar meu selo';

  @override
  String get tipsRestoreLine => 'Já deixou uma gorjeta? Seu selo volta em qualquer celular conectado à mesma conta Google.';

  @override
  String tipsRestored(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Seu selo de apoiador voltou',
        'patron': 'Seu selo de mecenas voltou',
        'guardian': 'Seu selo de guardião voltou',
        'other': 'Seu selo de apoiador voltou',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsNothingToRestore => 'Esta conta Google ainda não deixou nenhuma gorjeta';

  @override
  String get tipsUnavailable => 'As gorjetas passam pelo Google Play. Elas aparecem aqui assim que o Google Play funcionar neste celular.';

  @override
  String get tipsSoon => 'As gorjetas chegam aqui em breve.';

  @override
  String get tipsPending => 'O Google Play ainda está concluindo seu pagamento. Seu selo chega assim que ele for aprovado.';

  @override
  String get tipsFailed => 'O Google Play não concluiu o pagamento. Tente de novo daqui a pouco.';

  @override
  String get tipsThanks => 'Obrigado';

  @override
  String tipsGranted(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Agora você tem o selo de apoiador. Ele não libera mais nada: tudo no Kryfo continua gratuito para todo mundo.',
        'patron': 'Agora você tem o selo de mecenas. Ele não libera mais nada: tudo no Kryfo continua gratuito para todo mundo.',
        'guardian': 'Agora você tem o selo de guardião. Ele não libera mais nada: tudo no Kryfo continua gratuito para todo mundo.',
        'other': 'Agora você tem o selo de apoiador. Ele não libera mais nada: tudo no Kryfo continua gratuito para todo mundo.',
      },
    );
    return '$_temp0';
  }

  @override
  String tipsKept(String tier) {
    String _temp0 = intl.Intl.selectLogic(
      tier,
      {
        'supporter': 'Obrigado pela gorjeta. Você fica com seu selo de apoiador, o mais alto.',
        'patron': 'Obrigado pela gorjeta. Você fica com seu selo de mecenas, o mais alto.',
        'guardian': 'Obrigado pela gorjeta. Você fica com seu selo de guardião, o mais alto.',
        'other': 'Obrigado pela gorjeta. Você fica com seu selo de apoiador, o mais alto.',
      },
    );
    return '$_temp0';
  }

  @override
  String get tipsProfileCard => 'Deixe uma gorjeta para manter o Kryfo independente';

  @override
  String chatDeviceLinked(Object name) {
    return '$name conectou um novo aparelho';
  }

  @override
  String chatDeviceRemoved(Object name) {
    return '$name removeu um aparelho';
  }

  @override
  String chatDeviceListUnchecked(Object name) {
    return 'Não foi possível verificar a lista de aparelhos de $name';
  }

  @override
  String get notesDropToKeep => 'Solte aqui para guardar';

  @override
  String get notesKeepAnything => 'Guarde aqui textos, fotos e arquivos. Eles aparecem em todos os seus aparelhos.';

  @override
  String get notesGoneEverywhere => 'Ela é apagada de todos os seus aparelhos para sempre.';

  @override
  String get notesDeleteAllEverywhere => 'Todas as notas são apagadas de todos os seus aparelhos para sempre.';

  @override
  String get notesDeleteAllHereOnly => 'Todas as notas são apagadas só deste aparelho. Seu celular continua com elas.';

  @override
  String get notesAddItem => 'Adicionar uma foto ou um arquivo';

  @override
  String get notesVoiceNotKept => 'Seu áudio não foi guardado';

  @override
  String get handleOlderKryfo => 'Essa pessoa usa uma versão antiga do Kryfo. Peça que ela atualize e depois adicione-a.';

  @override
  String groupMemberNeedsUpdate(Object name) {
    return '$name usa uma versão antiga do Kryfo. Precisará atualizar para receber mensagens aqui.';
  }

  @override
  String get groupMembersNeedUpdate => 'Alguns membros usam uma versão antiga do Kryfo. Precisarão atualizar para receber mensagens aqui.';

  @override
  String get onboardingAlwaysOnNotice => 'O Android precisa de uma notificação silenciosa fixa para as mensagens chegarem com o Kryfo fechado.';

  @override
  String get toolsSendToAChat => 'Enviar para uma conversa';

  @override
  String get toolsOneFileAtATime => 'Um arquivo por vez';

  @override
  String get toolsLockThisFile => 'Trancar este arquivo';

  @override
  String get toolsLockThisFileLine => 'O Kryfo pode trancá-lo com uma senha, para que só quem a sabe consiga abrir.';

  @override
  String get toolsDropHere => 'Solte um arquivo aqui para abri-lo numa ferramenta';

  @override
  String get toolsCopyPicture => 'Copiar imagem';

  @override
  String get toolsPictureCopied => 'Imagem copiada';

  @override
  String get toolsCouldNotCopy => 'Não foi possível copiar a imagem';

  @override
  String get cleanNotYetHere => 'Esta imagem ainda não pode ser limpa aqui';

  @override
  String get cleanNotYetHereLine => 'Uma próxima atualização limpa imagens como esta no computador. Sua imagem continua do jeito que estava.';

  @override
  String get deskLinkRowHint => 'Use aqui o Kryfo do seu celular';

  @override
  String get deskLinkHead => 'Use aqui o Kryfo do seu celular';

  @override
  String get deskLinkLine => 'Este computador passa a mostrar as conversas e os contatos do seu celular e envia como você.';

  @override
  String get deskLinkGoesTitle => 'Antes, este computador é apagado';

  @override
  String get deskLinkGoesLine => 'A identidade dele, as conversas e os contatos neste computador são removidos. As conversas ocultas, o disfarce e Notas também vão. Os arquivos que você salvou nas suas pastas ficam.';

  @override
  String get deskLinkBackupRow => 'Fazer backup antes';

  @override
  String get deskLinkBackupHint => 'Guarda as conversas deste computador num arquivo, com uma frase-senha de 12 caracteres ou mais';

  @override
  String get deskLinkConfirmLine => 'A identidade e as conversas deste computador são apagadas. Depois o Kryfo abre de novo com o código para escanear.';

  @override
  String get deskLinkConfirmYes => 'Apagar e conectar';

  @override
  String get deskLinkReplace => 'Substituir a identidade deste computador';

  @override
  String get deskLinkErasing => 'Apagando este computador';

  @override
  String get deskLinkErasingLine => 'O Kryfo abre de novo em instantes com o código para escanear.';

  @override
  String get deskLinkNotStarted => 'Não deu para iniciar a conexão. Tente de novo mais tarde.';

  @override
  String get settingsLinkedToYourPhone => 'Conectado ao seu celular';

  @override
  String get settingsLinkedPhoneHint => 'Backups e convites ficam no celular';

  @override
  String get settingsUnlinkComputer => 'Desconectar este computador';

  @override
  String get settingsUnlinkComputerTitle => 'Desconectar este computador?';

  @override
  String get settingsUnlinkComputerLine => 'As conversas deste computador são removidas. Seu celular guarda tudo.';

  @override
  String get metaReaderColourProfileName => 'nome do perfil de cor';

  @override
  String get cleanPixelMarksStay => 'Marcas escondidas nos próprios pixels, como as marcas d\'água escondidas de geradores de imagens, e tudo o que se vê na imagem ficam como estão.';

  @override
  String translateOfferDownload(Object language, Object size) {
    return 'Baixar · $language ($size)?';
  }

  @override
  String translateLineDownloading(Object language) {
    return 'Baixando · $language…';
  }

  @override
  String translateLineWaitsWifi(Object language) {
    return 'Aguardando Wi-Fi · $language';
  }

  @override
  String translateLineNotYet(Object language) {
    return 'Tradução de mensagens ainda não disponível · $language';
  }

  @override
  String get translateWaitsWifi => 'Aguardando Wi-Fi. O download começa sozinho assim que este celular estiver no Wi-Fi.';

  @override
  String get translateWaitsWifiDesk => 'Aguardando Wi-Fi. O download começa sozinho assim que este computador estiver no Wi-Fi.';

  @override
  String get translateWaitsWifiShort => 'Aguardando Wi-Fi';

  @override
  String get translateWaitingTor => 'Aguardando Tor';

  @override
  String get translateStalled => 'Nada chegou no último minuto. Ainda tentando.';

  @override
  String translatePackLineTwo(Object language, Object other, Object size) {
    return 'As mensagens são traduzidas neste celular e nunca saem dele. Para isso são necessários os pacotes de idioma $language e $other, cerca de $size no total, baixados uma vez pelo Tor.';
  }

  @override
  String translatePackLineTwoDesk(Object language, Object other, Object size) {
    return 'As mensagens são traduzidas neste computador e nunca saem dele. Para isso são necessários os pacotes de idioma $language e $other, cerca de $size no total, baixados uma vez pelo Tor.';
  }

  @override
  String translatePackLineTwoFast(Object language, Object other, Object size) {
    return 'As mensagens são traduzidas neste celular e nunca saem dele. Para isso são necessários os pacotes de idioma $language e $other, cerca de $size no total, baixados uma vez do nosso servidor.';
  }

  @override
  String translatePackLineTwoFastDesk(Object language, Object other, Object size) {
    return 'As mensagens são traduzidas neste computador e nunca saem dele. Para isso são necessários os pacotes de idioma $language e $other, cerca de $size no total, baixados uma vez do nosso servidor.';
  }

  @override
  String get translateLanguagesHint => 'Cada um é baixado uma vez e depois traduz neste celular';

  @override
  String get translateLanguagesHintDesk => 'Cada um é baixado uma vez e depois traduz neste computador';

  @override
  String get translateSuggested => 'Sugeridos';

  @override
  String get translateMoreLanguages => 'Mais idiomas';

  @override
  String get translateWaysBoth => 'De e para o inglês';

  @override
  String get translateWaysInto => 'Traduz só para o inglês';

  @override
  String get translateWaysFrom => 'Traduz só a partir do inglês';

  @override
  String get translateGet => 'Baixar';

  @override
  String get translateRemove => 'Remover';

  @override
  String translateRemoveTitle(Object language) {
    return 'Remover · $language?';
  }

  @override
  String translateRemoveLine(Object size) {
    return 'Isso libera $size. As traduções salvas com ele também são apagadas. Você pode baixar de novo quando quiser.';
  }

  @override
  String get translateResumeShort => 'Continuar';

  @override
  String get translateTagApp => 'Idioma do app';

  @override
  String get translateTagRead => 'Você lê';

  @override
  String get chatInboxAnswerFromPhone => 'Responda a esta conversa pelo seu celular.';

  @override
  String get chatInboxSendsWhenPhoneOnline => 'Será enviada quando seu celular estiver online.';

  @override
  String get chatInboxFilesFromPhone => 'Envie arquivos pelo seu celular.';

  @override
  String get devicesManyAnswersNotice => 'Confira seu computador';

  @override
  String devicesManyAnswersLine(String name, String count) {
    return '$name tentou enviar mais de $count respostas em uma hora. Se não foi você, remova o aparelho.';
  }

  @override
  String devicesManyDeletesLine(String name, String count) {
    return '$name tentou apagar mais de $count das suas mensagens em uma hora. Se não foi você, remova o aparelho.';
  }

  @override
  String get fileViewInKryfo => 'Ver no Kryfo';

  @override
  String get fileOpenWith => 'Abrir com…';

  @override
  String get fileOpenWithNote => 'O outro app pode ver este arquivo. Até lá, o Kryfo o mantém criptografado.';

  @override
  String get fileOtherAppKeepsCopy => 'O outro app guarda uma cópia.';

  @override
  String fileFrom(String name) {
    return 'De $name';
  }

  @override
  String fileLines(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n linhas',
      one: '$n linha',
    );
    return '$_temp0';
  }

  @override
  String get fileNotWords => 'Este arquivo não é texto. Você pode salvá-lo ou abri-lo com outro app.';

  @override
  String fileShowsFirst(String size) {
    return 'Aqui aparecem os primeiros $size. Salve o arquivo para ler tudo.';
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
  String get fileSearchIn => 'Buscar no arquivo';

  @override
  String get fileSearchHint => 'Encontrar palavras neste PDF';

  @override
  String get fileCopyOutside => 'Uma cópia é salva fora do Kryfo.';

  @override
  String fileSheets(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n planilhas',
      one: '$n planilha',
    );
    return '$_temp0';
  }

  @override
  String fileSlides(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n slides',
      one: '$n slide',
    );
    return '$_temp0';
  }

  @override
  String get fileFindHint => 'Buscar neste arquivo';

  @override
  String fileTableRows(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n linhas',
      one: '$n linha',
    );
    return '$_temp0';
  }

  @override
  String get fileShowTable => 'Ver como tabela';

  @override
  String get fileShowText => 'Ver como texto';

  @override
  String fileTableRow(String n) {
    return 'Linha $n';
  }

  @override
  String fileTableShowsRows(String n) {
    return 'Aqui aparecem as primeiras $n linhas. Outro app pode abrir todas.';
  }

  @override
  String fileTableShowsColumns(String n) {
    return 'Aqui aparecem as primeiras $n colunas. Outro app pode abrir todas.';
  }

  @override
  String get filePictureNotHere => 'O Kryfo não consegue mostrar esta imagem aqui. Você pode salvá-la ou abri-la com outro app.';

  @override
  String get fileSvgSimple => 'Mostrada de forma simples. Outro app mostra cada detalhe.';

  @override
  String get fileZoomIn => 'Aumentar zoom';

  @override
  String get fileZoomOut => 'Diminuir zoom';

  @override
  String get filePdfLocked => 'Este PDF tem senha. Abra com outro app para ler.';

  @override
  String get filePdfUnreadable => 'O Kryfo não consegue mostrar este PDF. Você pode salvá-lo ou abri-lo com outro app.';

  @override
  String get soundOpenPlayer => 'Abre o player';

  @override
  String get soundSpeed => 'Velocidade de reprodução';

  @override
  String get soundClosePlayer => 'Fechar player';

  @override
  String get soundPlayingInKryfo => 'Tocando no Kryfo';

  @override
  String get soundBack15 => 'Voltar 15 segundos';

  @override
  String get soundForward15 => 'Avançar 15 segundos';

  @override
  String get soundRepeat => 'Repetir';

  @override
  String get soundUpNext => 'A seguir';

  @override
  String soundVoiceFrom(String name) {
    return 'Mensagem de voz de $name';
  }

  @override
  String get sendSheetTo => 'Enviar para';

  @override
  String get sendSheetCleaned => 'Limpo antes de enviar';

  @override
  String get sendSheetCleanedSome => 'Fotos e vídeos são limpos';

  @override
  String get sendSheetFiles => 'Arquivos';

  @override
  String get sendSheetRecent => 'Recentes';

  @override
  String get sendSheetChoosePhotos => 'Escolher fotos e vídeos';

  @override
  String get sendSheetBrowseFiles => 'Ver todos os arquivos deste celular';

  @override
  String get sendSheetNoRecent => 'Os arquivos que você envia e recebe nas conversas aparecem aqui.';

  @override
  String sendSheetChosen(String n) {
    return 'Escolhido, número $n';
  }

  @override
  String get sendSheetAsFile => 'Enviar como arquivo';

  @override
  String get sendSheetAsFileLine => 'Qualidade original, sem compressão';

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
    return 'Compartilhado com $name';
  }

  @override
  String sharedIn(String name) {
    return 'Compartilhado em $name';
  }

  @override
  String get sharedTabMedia => 'Mídia';

  @override
  String get sharedTabFiles => 'Arquivos';

  @override
  String get sharedTabVoice => 'Voz';

  @override
  String get sharedTabLinks => 'Links';

  @override
  String get sharedNoPhotos => 'As fotos enviadas nesta conversa aparecem aqui.';

  @override
  String get sharedNoFiles => 'Os arquivos enviados nesta conversa aparecem aqui.';

  @override
  String get sharedNoVoice => 'As mensagens de voz desta conversa aparecem aqui.';

  @override
  String get sharedNoLinks => 'Os links enviados nesta conversa aparecem aqui.';

  @override
  String get sharedYourVoice => 'Sua mensagem de voz';

  @override
  String get sharedOpensLink => 'Abre o link em outro app';

  @override
  String voiceSpeedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String voiceSpeedA11y(String speed) {
    return 'Velocidade de reprodução $speed';
  }

  @override
  String voiceSeekValue(String at, String total) {
    return '$at de $total';
  }

  @override
  String get chatReactHeart => 'Reagir com um coração';

  @override
  String get homeDraftLabel => 'Rascunho:';

  @override
  String homeDraftA11y(String text) {
    return 'Rascunho: $text';
  }

  @override
  String handleSuggestFree(String handle) {
    return '@$handle está livre, usar';
  }

  @override
  String get notifRequestsChannel => 'Pedidos de mensagem';

  @override
  String get notifRequestsChannelLine => 'Primeiras mensagens de pessoas que você ainda não adicionou';

  @override
  String get notifRequestPopups => 'Pop-ups para pedidos de mensagem';

  @override
  String get notifRequestPopupsHint => 'Ligado, um pedido novo aparece com som. Desligado, ele espera em silêncio nas suas notificações.';

  @override
  String homeGroupLine(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String get bannerOpen => 'Abrir a conversa';

  @override
  String bannerOpenWith(String name) {
    return 'Abrir a conversa com $name';
  }

  @override
  String bannerNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString novas mensagens',
      one: '$countString nova mensagem',
    );
    return '$_temp0';
  }

  @override
  String get composerSendSilent => 'Enviar sem som';

  @override
  String get composerSendHoldHint => 'Mantenha pressionado para mais opções';

  @override
  String get homeGroupShotsLine => 'Mensagem';

  @override
  String get autoGetFilesWait => 'Os arquivos são baixados quando você toca neles.';

  @override
  String fileSetGetAll(String size) {
    return 'Baixar tudo · $size';
  }

  @override
  String fileSetGetting(String done, String total) {
    return 'Baixando $done de $total';
  }

  @override
  String fileUntil(String date) {
    return 'até $date';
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
  String get trayHint => 'Toque e segure um arquivo para renomeá-lo. Cada arquivo é limpo antes do envio.';

  @override
  String get trayHintSome => 'Toque e segure um arquivo para renomeá-lo. Fotos e vídeos são limpos. Os outros arquivos vão como estão.';

  @override
  String get trayTimeSoon => 'Menos de um minuto pelo Tor';

  @override
  String trayTimeMinutes(String n) {
    return 'Cerca de $n min pelo Tor';
  }

  @override
  String get trayTimeSoonDirect => 'Menos de um minuto';

  @override
  String trayTimeMinutesDirect(String n) {
    return 'Cerca de $n min';
  }

  @override
  String get torNeedsTrying => 'Precisa de uma conexão Tor, tentando…';

  @override
  String trayMost(String size) {
    return 'até $size por arquivo';
  }

  @override
  String get trayRenameHint => 'Toque e segure para renomear';

  @override
  String get trayRenameTitle => 'Renomear arquivo';

  @override
  String get traySpoiler => 'Spoiler';

  @override
  String get filesSearchHint => 'Buscar arquivos pelo nome';

  @override
  String get filesClearSearch => 'Limpar busca';

  @override
  String get filesAllTypes => 'Todos os tipos';

  @override
  String get filesTypeTitle => 'Mostrar arquivos do tipo';

  @override
  String get filesTypeDocs => 'Documentos';

  @override
  String get filesTypeCode => 'Código e texto';

  @override
  String get filesTypeAudio => 'Áudio';

  @override
  String get filesTypeVideo => 'Vídeos';

  @override
  String get filesTypeArchives => 'Arquivos compactados';

  @override
  String get filesTypeOther => 'Outros arquivos';

  @override
  String get filesFromAnyone => 'De qualquer pessoa';

  @override
  String filesFrom(String name) {
    return 'De: $name';
  }

  @override
  String get filesFromTitle => 'Mostrar arquivos de';

  @override
  String get filesSomeone => 'Um membro';

  @override
  String get filesNewest => 'Mais recentes';

  @override
  String get filesOldest => 'Mais antigos';

  @override
  String get filesLargest => 'Maiores';

  @override
  String get filesOrderTitle => 'Ordenar arquivos por';

  @override
  String get filesOnPhone => 'Neste telefone';

  @override
  String filesCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n arquivos',
      one: '$n arquivo',
    );
    return '$_temp0';
  }

  @override
  String get filesNoMatch => 'Tente outro nome ou filtro.';

  @override
  String get filesOpen => 'Abrir';

  @override
  String get filesShowInChat => 'Mostrar na conversa';

  @override
  String get spoilerLabel => 'Foto com spoiler';

  @override
  String get spoilerTapToSee => 'Toque para ver';

  @override
  String get selectStart => 'Selecionar';

  @override
  String get selectDone => 'Parar de selecionar';

  @override
  String selectCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n selecionados',
      one: '$n selecionado',
    );
    return '$_temp0';
  }

  @override
  String get filesRemoveDownload => 'Remover download';

  @override
  String get filesRemoveDownloadLine => 'Isso libera o espaço dele neste telefone. A mensagem fica. O arquivo não pode ser baixado de novo: peça para enviarem de novo se precisar.';

  @override
  String get filesRemoveDownloadYes => 'Remover';

  @override
  String get fileNotHere => 'Removido deste telefone';

  @override
  String sendSheetDiscardTitle(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $n arquivos?',
      one: 'Descartar 1 arquivo?',
    );
    return '$_temp0';
  }

  @override
  String get sendSheetDiscardLine => 'Nada foi enviado ainda.';

  @override
  String get sendSheetDiscard => 'Descartar';

  @override
  String get sendSheetKeep => 'Manter';

  @override
  String get fileDocUnreadable => 'Este documento não pode ser exibido aqui. Você pode salvá-lo ou abri-lo com outro app.';

  @override
  String get fileDocCut => 'O restante deste documento é longo demais para mostrar aqui.';

  @override
  String get mediaProgressPreparingNow => 'Preparando';

  @override
  String get mediaProgressFinishing => 'Finalizando';

  @override
  String archiveMore(String n) {
    return '+ $n a mais';
  }

  @override
  String archiveUnpacked(String size) {
    return '$size descompactado';
  }

  @override
  String get archiveProtected => 'Protegido';

  @override
  String get settingsShareMenu => 'Mostrar conversas no menu de compartilhar';

  @override
  String get settingsShareMenuHint => 'Suas conversas mais recentes aparecem pelo nome quando você compartilha de outro app.';

  @override
  String get settingsShareMenuHintLocked => 'Suas conversas mais recentes aparecem pelo nome no menu de compartilhar de outros apps só enquanto o Kryfo está desbloqueado.';

  @override
  String get settingsShareMenuDisguised => 'Suas conversas ficam fora do menu de compartilhar enquanto o Kryfo usa outro ícone.';

  @override
  String get connCheckTitle => 'Verificar minha conexão';

  @override
  String get connCheckLine => 'Isto é tudo o que seria compartilhado: como o Tor sai daqui, quanto tempo levou e o que não passou. Sem endereço IP, sem localização, sem linhas de ponte, sem identificadores do aparelho. Nada sai até você copiar ou enviar.';

  @override
  String get connCheckEnglish => 'A verificação está em inglês, para ser lida da mesma forma em qualquer lugar.';

  @override
  String get connCheckAgain => 'Verificar de novo';

  @override
  String get connCheckSend => 'Enviar para o Marios';

  @override
  String get storyRow => 'Conte sua história';

  @override
  String get storyHint => 'Por que você usa o Kryfo, com suas palavras. As histórias só são compartilhadas com o seu consentimento.';

  @override
  String get storyHintAnon => 'Por que você usa o Kryfo, com suas palavras. Você pode escrever anonimamente, e as histórias só são compartilhadas com o seu consentimento.';

  @override
  String get storyTemplate => 'Por que uso o Kryfo:\n\nO que é bloqueado onde eu moro:\n\nRegião (opcional):\n';

  @override
  String get chatFindingMessage => 'Procurando a mensagem';

  @override
  String get chatMessageGone => 'Essa mensagem não existe mais.';

  @override
  String get gifFavTab => 'Favoritos';

  @override
  String get gifFavAdd => 'Adicionar aos favoritos';

  @override
  String get gifFavAdded => 'Adicionado aos favoritos';

  @override
  String get gifFavCouldNotAdd => 'Não deu para adicionar aos favoritos. Tente de novo.';

  @override
  String get gifFavRemove => 'Remover dos favoritos';

  @override
  String get gifFavRemoved => 'Removido dos favoritos';

  @override
  String get gifFavEdit => 'Editar favoritos';

  @override
  String get gifFavEditTitle => 'Seus *favoritos*';

  @override
  String get gifFavEditHint => 'Segure e arraste para reordenar. Toque no X para remover.';

  @override
  String get gifFavKept => 'Guardados neste celular, criptografados. Funciona sem a busca de GIF.';

  @override
  String get gifFavKeptDesk => 'Guardados neste computador, criptografados. Funciona sem a busca de GIF.';

  @override
  String get gifFavEmptyTitle => 'Nenhum favorito ainda';

  @override
  String get gifFavEmptyLine => 'Segure um GIF em uma conversa ou em GIFs para adicionar aqui.';

  @override
  String get gifFavMoveEarlier => 'Mover para antes';

  @override
  String get gifFavMoveLater => 'Mover para depois';

  @override
  String gifFavTileA11y(String number) {
    return 'GIF favorito $number';
  }

  @override
  String get groupPhotoRowHint => 'Todos no grupo veem';

  @override
  String get groupPhotoYouChanged => 'Você mudou a foto do grupo';

  @override
  String groupPhotoTheyChanged(String name) {
    return '$name mudou a foto do grupo';
  }

  @override
  String get groupPhotoYouRemoved => 'Você removeu a foto do grupo';

  @override
  String groupPhotoTheyRemoved(String name) {
    return '$name removeu a foto do grupo';
  }

  @override
  String get docTraceNames => 'nomes de autor';

  @override
  String get docTraceDates => 'datas';

  @override
  String get docTraceApp => 'nomes de app e aparelho';

  @override
  String get docTraceHistory => 'histórico de edição';

  @override
  String get docTracePaths => 'caminhos de pastas';

  @override
  String get docTracePreview => 'imagem de prévia';

  @override
  String get docTraceTags => 'dados da música';

  @override
  String get docTracePhotoDetails => 'dados das fotos';

  @override
  String get docTraceOther => 'outros dados ocultos';

  @override
  String get docListSep => ', ';

  @override
  String docCleanedLine(String list) {
    return 'Limpo antes de enviar: $list';
  }

  @override
  String get docSendAsItIsTitle => 'Enviar como está?';

  @override
  String get docCantCleanLine => 'O Kryfo não consegue limpar este arquivo. Ele vai exatamente como está.';

  @override
  String get docCantCleanLocked => 'Ele é protegido por senha, então o Kryfo não consegue limpá-lo. Ele vai exatamente como está.';

  @override
  String get docCantCleanSigned => 'Ele é assinado, e limpá-lo quebraria a assinatura. Ele vai exatamente como está.';

  @override
  String get docCantCleanPhoto => 'O Kryfo não consegue limpar esta foto. Ela vai exatamente como está.';

  @override
  String get docSendAsItIs => 'Enviar como está';

  @override
  String get deskBarMinimize => 'Minimizar';

  @override
  String get deskBarMaximize => 'Maximizar';

  @override
  String get deskBarRestore => 'Restaurar';

  @override
  String get appearanceSystemBar => 'Usar a barra de título do sistema';

  @override
  String get appearanceSystemBarHint => 'Vale a partir do próximo início do Kryfo';

  @override
  String get reactHeart => 'Coração';

  @override
  String get reactThumbsUp => 'Joinha';

  @override
  String get reactLaughing => 'Risada';

  @override
  String get reactSurprised => 'Surpresa';

  @override
  String get reactSad => 'Tristeza';

  @override
  String get reactFire => 'Fogo';

  @override
  String get reactFokia => 'Fokia';

  @override
  String reactYours(String name) {
    return '$name, a sua';
  }

  @override
  String get reactHoldHint => 'Reproduzir o efeito grande';

  @override
  String reactChipYours(String name, String count) {
    return '$name, $count, incluindo a sua. Toque para retirar';
  }

  @override
  String reactChipTheirs(String name, String count) {
    return '$name, $count. Toque para adicionar a sua';
  }

  @override
  String get fmtBarLabel => 'Formatação';

  @override
  String get fmtBold => 'Negrito';

  @override
  String get fmtItalic => 'Itálico';

  @override
  String get fmtUnderline => 'Sublinhado';

  @override
  String get fmtStrike => 'Tachado';

  @override
  String get fmtCode => 'Código';

  @override
  String get fmtSpoiler => 'Spoiler';

  @override
  String get fmtLink => 'Link';

  @override
  String get fmtQuote => 'Citação';

  @override
  String get fmtList => 'Lista';

  @override
  String get fmtLinkHint => 'Cole ou digite um link';

  @override
  String get fmtLinkAdd => 'Adicionar link';

  @override
  String get fmtLinkCancel => 'Manter as palavras como estão';

  @override
  String get fmtLinkSheetTitle => 'Abrir este link?';

  @override
  String fmtLinkSheetLine(String words) {
    return 'O texto diz “$words”. É para cá que ele leva de verdade:';
  }

  @override
  String get fmtLinkOpen => 'Abrir';

  @override
  String get fmtLinkCopy => 'Copiar o endereço';

  @override
  String get fmtLinkCopied => 'Endereço copiado';

  @override
  String get fmtSpoilerHidden => 'Palavras ocultas, toque para ver';

  @override
  String get fmtCodeLabel => 'Código';

  @override
  String get fmtCopy => 'Copiar';

  @override
  String get fmtCopied => 'Copiado';

  @override
  String get fmtCopyCode => 'Copiar código';

  @override
  String get reactHoldPill => 'Segure ❤️ 🔥 😂 ou Fokia para o efeito grande';

  @override
  String get fmtTipLead => 'Selecione o texto para formatá-lo, ou digite';

  @override
  String get fmtTipSamples => '**negrito** _itálico_ ||spoiler||';

  @override
  String get backupTipPill => 'Faça um backup de vez em quando, caso algo aconteça';

  @override
  String get linkCheckPillChecking => 'Verificando conexão…';

  @override
  String get linkCheckPillRetrying => 'Não foi possível verificar, tentando de novo';

  @override
  String get sendSheetOpenInGallery => 'Abrir na galeria';

  @override
  String get pickNotOnPhone => 'Nenhuma foto chegou. Se ela estiver só na nuvem, abra-a primeiro no Google Fotos.';

  @override
  String get settingsBlockAi => 'Bloquear IA e capturas de tela';

  @override
  String get settingsBlockAiLine => 'Impede capturas de tela e impede que o Gemini e outros assistentes leiam o Kryfo.';

  @override
  String get settingsBlockAiLineDesk => 'Impede capturas e gravação de tela da janela do Kryfo e a mantém fora do Windows Recall.';

  @override
  String get shareOfflineRow => 'Compartilhar o Kryfo offline';

  @override
  String get shareOfflineRowHint => 'Sem internet';

  @override
  String get shareNoKryfoYet => 'Ainda não tem o Kryfo?';

  @override
  String get shareGiveOffline => 'Passe offline, de celular para celular';

  @override
  String get sharePickTitle => 'Compartilhar o Kryfo';

  @override
  String get sharePickHead => 'Sem internet?\n*Passe adiante.*';

  @override
  String get sharePickLine => 'Dê o Kryfo para alguém ao seu lado. Sem loja de apps, sem internet, sem ninguém no meio.';

  @override
  String get shareHow => 'Como';

  @override
  String get sharePhoneToPhone => 'De celular para celular';

  @override
  String get shareBest => 'Melhor';

  @override
  String get sharePhoneHint => 'Seu celular cria um Wi-Fi pequeno. A pessoa escaneia e baixa.';

  @override
  String get sharePhoneHintOwn => 'Ative seu ponto de acesso. A pessoa escaneia e baixa.';

  @override
  String get shareSendFileHint => 'Quick Share, Bluetooth ou qualquer app';

  @override
  String get shareUsb => 'Salvar num pendrive ou cartão SD';

  @override
  String get shareUsbHint => 'Para alguém que você vai encontrar depois';

  @override
  String get shareYourWords => 'As 4 palavras do seu Kryfo';

  @override
  String get shareTheirsShowSame => 'O Kryfo da pessoa mostra as mesmas 4 palavras depois de instalado.';

  @override
  String sharePickFoot(String version, String size) {
    return 'Kryfo $version · $size · para celulares Android. iPhones só instalam pela App Store.';
  }

  @override
  String shareMb(int mb) {
    final intl.NumberFormat mbNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String mbString = mbNumberFormat.format(mb);

    return '$mbString MB';
  }

  @override
  String get shareStepOneTheirs => 'Passo 1 de 2 · o celular da pessoa';

  @override
  String get shareMakingWifi => 'Criando um Wi-Fi pequeno';

  @override
  String get shareMakingWifiLine => 'Só para este celular e o da pessoa. Alguns segundos.';

  @override
  String get shareScanToJoin => 'Escaneie para entrar no meu Wi-Fi';

  @override
  String get shareQrJoinLabel => 'Código QR para entrar no Wi-Fi';

  @override
  String get shareNetwork => 'Rede';

  @override
  String get sharePassword => 'Senha';

  @override
  String get shareOnlyTheseTwo => 'Só para este celular e o da pessoa. Não está conectado à internet.';

  @override
  String get shareLeftWifi => 'Seu celular saiu do próprio Wi-Fi para isso. O Kryfo usa dados móveis até você parar de compartilhar.';

  @override
  String get shareTheyreConnected => 'A pessoa se conectou';

  @override
  String get shareStepOneHotspot => 'Passo 1 de 2 · seu ponto de acesso';

  @override
  String get shareTurnOnHotspot => 'Ative seu ponto de acesso';

  @override
  String get shareOwnLine => 'Nesta versão do Android, o Kryfo não consegue criar o Wi-Fi sozinho. É só um botão nas configurações.';

  @override
  String get shareOpenHotspotSettings => 'Abrir configurações do ponto de acesso';

  @override
  String get shareOwnStep2 => 'Ative o ponto de acesso Wi-Fi';

  @override
  String get shareOwnStep3 => 'Volte para o Kryfo';

  @override
  String get shareHotspotOn => 'Seu ponto de acesso está ativado';

  @override
  String get shareWaitingHotspot => 'Esperando seu ponto de acesso';

  @override
  String get shareOwnJoinLine => 'A pessoa entra pelas configurações de Wi-Fi dela, com o nome e a senha que suas configurações mostram. Se seus dados móveis estiverem ativados, ela pode usá-los enquanto estiver conectada.';

  @override
  String get shareStepTwo => 'Passo 2 de 2 · a câmera da pessoa';

  @override
  String get shareScanToDownload => 'Escaneie para baixar';

  @override
  String get shareQrPageLabel => 'Código QR para baixar o Kryfo';

  @override
  String shareOrOpen(String link) {
    return 'Ou abra $link';
  }

  @override
  String get shareWhileOpen => 'Este código funciona enquanto esta tela estiver aberta.';

  @override
  String shareDownloadsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'downloads concluídos',
      one: 'download concluído',
    );
    return '$_temp0';
  }

  @override
  String shareDownloading(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Baixando · $doneString de $totalString MB';
  }

  @override
  String get shareReadyNext => 'Pronto para a próxima pessoa';

  @override
  String get shareWaitingThem => 'Esperando';

  @override
  String get shareTheirsWillShow => 'O Kryfo da pessoa vai mostrar';

  @override
  String get shareCheckTogether => 'Conferir juntos';

  @override
  String get shareKeepOpen => 'Deixe esta tela aberta até terminarem.';

  @override
  String get shareStop => 'Parar de compartilhar';

  @override
  String get shareCheckTitle => 'Conferir as 4 palavras';

  @override
  String get shareSameWords => 'As mesmas *4 palavras?*';

  @override
  String get shareSameOk => 'As 4 palavras ajudam você a notar uma troca. Para ter certeza de que é autêntica, compartilhe pelo seu próprio Wi-Fi ou por cabo.';

  @override
  String get shareSameBad => 'Palavras diferentes: diga para não usar e apagar.';

  @override
  String get shareBackToSharing => 'Voltar a compartilhar';

  @override
  String get shareDoneHead => 'Kryfo *passado adiante*';

  @override
  String shareDoneLine(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pessoas receberam de você.',
      one: '1 pessoa recebeu de você.',
    );
    return '$_temp0 Peça para conferirem as 4 palavras antes de usar.';
  }

  @override
  String get shareDoneOwn => 'O compartilhamento parou. Seu ponto de acesso ainda está ativado, desative quando terminar.';

  @override
  String get shareNothingKept => 'Nada sobre quem baixou é guardado.';

  @override
  String get shareWifiOffKept => 'O Wi-Fi pequeno foi desligado. Nada sobre quem baixou é guardado.';

  @override
  String shareCheckVersionLine(String version) {
    return 'O da pessoa também deve mostrar Kryfo $version. Uma versão mais antiga? Peça para apagar.';
  }

  @override
  String shareRxVersionLine(String version) {
    return 'Esta cópia é o Kryfo $version. A tela da outra pessoa deve mostrar a mesma versão.';
  }

  @override
  String sharePageVersion(String version) {
    return 'Este é o Kryfo $version. Ele mostra a mesma versão ao abrir pela primeira vez.';
  }

  @override
  String get sharePageAfter => 'Depois de instalar, apague o arquivo baixado e esqueça este Wi-Fi.';

  @override
  String get shareDeskOwnUnchecked => 'Ainda não conferido com a versão publicada. O Kryfo confere assim que o Tor conectar.';

  @override
  String get shareDeskOwnOther => 'Não bate com a versão publicada, então o Kryfo não o entrega.';

  @override
  String get shareDeskOwnCheckHead => 'O Kryfo só entrega instaladores que conferiu';

  @override
  String get shareWifiOffKryfoKept => 'O Wi-Fi pequeno foi desligado. O Kryfo não guarda nada sobre quem baixou.';

  @override
  String get shareShowMyQr => 'Mostrar meu QR para me adicionarem';

  @override
  String get shareStopped => 'Compartilhamento parado';

  @override
  String get shareStoppedZero => 'Ninguém baixou desta vez. O Wi-Fi pequeno foi desligado.';

  @override
  String get shareStoppedZeroOwn => 'Ninguém baixou desta vez. Seu ponto de acesso ainda está ativado, desative nas configurações quando quiser.';

  @override
  String get shareStoppedLeft => 'Você saiu da tela de compartilhar, então o Kryfo parou de compartilhar. Um download em andamento teve 2 minutos para terminar.';

  @override
  String get shareStoppedLock => 'O Kryfo foi bloqueado, então o compartilhamento parou. Um download em andamento teve 2 minutos para terminar.';

  @override
  String get shareStoppedGuess => 'Alguém tentou links errados demais, então o Kryfo parou por segurança. Comece de novo para ter um código novo.';

  @override
  String get shareStartAgain => 'Começar de novo';

  @override
  String get shareFailedHead => 'Seu celular não iniciou o Wi-Fi';

  @override
  String get shareFailedLine => 'Isso acontece quando seu ponto de acesso ou outro compartilhamento de Wi-Fi já está ativado. Desative e tente de novo.';

  @override
  String get shareFileInstead => 'Enviar o arquivo do app';

  @override
  String shareSignedSize(String size) {
    return '$size · assinado pelo Kryfo';
  }

  @override
  String get shareFileLine => 'Quick Share e Bluetooth funcionam sem internet. Depois que instalarem, confiram juntos as 4 palavras.';

  @override
  String get shareChooseApp => 'Escolher um app';

  @override
  String get shareUsbLine => 'Conecte o pendrive ou coloque o cartão e escolha. O Kryfo salva o arquivo do app e uma nota curta com as 4 palavras.';

  @override
  String get shareUsbNoteHint => 'As 4 palavras e como conferir';

  @override
  String get shareChooseWhere => 'Escolher onde';

  @override
  String get shareUsbPlace => 'o pendrive ou o cartão';

  @override
  String get shareSaveToUsb => 'Salvar no USB';

  @override
  String shareCopyingTo(String place) {
    return 'Copiando o Kryfo para $place';
  }

  @override
  String get shareKeepPlugged => 'Deixe conectado até terminar.';

  @override
  String shareSavedTo(String place) {
    return 'Salvo em *$place*';
  }

  @override
  String get shareSavedLater => 'Para quem receber depois: instale o app e confira se as 4 palavras batem com a nota.';

  @override
  String shareNoSpace(String place) {
    return 'Sem espaço suficiente em $place';
  }

  @override
  String shareNoSpaceLine(String need, String free) {
    return 'O Kryfo precisa de $need lá. Há $free livres.';
  }

  @override
  String get shareSaveFailed => 'O Kryfo não conseguiu salvar lá';

  @override
  String get shareSaveFailedLine => 'Talvez o pendrive ou o cartão tenha saído. Tente de novo ou escolha outro lugar.';

  @override
  String get shareChooseAnother => 'Escolher outro lugar';

  @override
  String shareNoteTitle(String version) {
    return 'Kryfo $version para Android';
  }

  @override
  String shareNoteHow(String file) {
    return 'Instale $file e abra. O Kryfo mostra 4 palavras ao abrir pela primeira vez. Elas precisam ser:';
  }

  @override
  String get shareNoteSame => 'Toda cópia do F-Droid, GitHub e kryfo.app mostra estas mesmas palavras. Palavras diferentes? Não use. Apague.';

  @override
  String shareWordsSaid(String words) {
    return 'As 4 palavras: $words';
  }

  @override
  String get sharePageFriend => 'Alguém está compartilhando o Kryfo com você. Sem internet.';

  @override
  String sharePageDownload(String size) {
    return 'Baixar o Kryfo · $size';
  }

  @override
  String get sharePageForAndroid => 'Para celulares Android';

  @override
  String get sharePageForAndroidNewer => 'Para celulares Android. Este arquivo é para celulares mais novos. Se um celular antigo disser “App não instalado”, pegue o Kryfo depois em kryfo.app ou no F-Droid.';

  @override
  String get sharePageThen => 'Depois';

  @override
  String get sharePageStep1 => 'Se o navegador perguntar, toque em Manter';

  @override
  String get sharePageStep2 => 'Abra o arquivo e permita instalações deste navegador';

  @override
  String get sharePageStep3 => 'Abra o Kryfo e confira as 4 palavras com quem compartilhou';

  @override
  String get sharePageWordsLabel => 'O Kryfo de quem compartilhou mostra estas 4 palavras';

  @override
  String get sharePageWordsLine => 'O Kryfo mostra as palavras ao abrir pela primeira vez. Palavras diferentes? Não use. Apague.';

  @override
  String sharePageVerifier(String start, String end) {
    return 'Tem o AppVerifier? A impressão digital começa com $start e termina com $end.';
  }

  @override
  String get sharePageIosA => 'Esta página tem o Kryfo para celulares Android.';

  @override
  String get sharePageIosB => 'iPhones só instalam apps pela App Store.';

  @override
  String get shareRxIsReal => 'Este é o Kryfo de verdade?';

  @override
  String get shareRxCompare => 'Compare estas *4 palavras*';

  @override
  String get shareRxLine => 'Quem compartilhou vê as mesmas 4 palavras. Elas ajudam você a notar uma troca. Para ter certeza de que é autêntica, pegue pelo próprio Wi-Fi dessa pessoa ou por cabo.';

  @override
  String get shareRxSigned => 'As mesmas palavras em toda cópia Android do F-Droid, GitHub e kryfo.app';

  @override
  String get shareRxDifferent => 'Palavras diferentes? Não use. Apague e pegue o Kryfo de novo.';

  @override
  String get shareRxTheyDont => 'Não batem';

  @override
  String get shareRxTheyMatch => 'Batem';

  @override
  String get shareRxWelcome => 'Boas-vindas ao *Kryfo*';

  @override
  String get shareRxWelcomeLine => 'As palavras batem. Vamos configurar.';

  @override
  String get shareRxSetUp => 'Configurar o Kryfo';

  @override
  String get shareGiveOfflinePc => 'Entregue sem internet, a partir deste computador';

  @override
  String get shareKryfoWindows => 'Kryfo para Windows';

  @override
  String get shareKryfoLinux => 'Kryfo para Linux';

  @override
  String get shareKryfoAndroid => 'Kryfo para celulares Android';

  @override
  String get shareDeskPickLine => 'Dê o Kryfo a pessoas perto de você, direto deste computador. Sem loja de apps, ninguém no meio.';

  @override
  String get shareDeskSmallWifi => 'Criar um Wi-Fi pequeno';

  @override
  String get shareDeskSmallHintWin => 'Só para este computador e o da pessoa, o jeito mais seguro em lugares públicos. Se o Windows não conseguir, abrimos as configurações de hotspot dele.';

  @override
  String get shareDeskSmallHintLinux => 'Só para este computador e o da pessoa, o jeito mais seguro em lugares públicos.';

  @override
  String get shareDeskLan => 'Neste Wi-Fi ou rede';

  @override
  String get shareDeskLanHint => 'Para outros computadores. A pessoa abre um link e baixa.';

  @override
  String get shareDeskLanPhones => 'Celulares Android recebem por um Wi-Fi pequeno ou um pendrive, assim ninguém nesta rede consegue trocar o arquivo.';

  @override
  String get shareDeskLanPhonesUsb => 'Celulares Android recebem por um pendrive, assim ninguém nesta rede consegue trocar o arquivo.';

  @override
  String get sharePageAndroidLan => 'Este computador só passa o Kryfo para Android pelo próprio Wi-Fi ou por um pendrive, assim ninguém numa rede compartilhada consegue trocar o arquivo. Peça um dos dois ao seu amigo.';

  @override
  String get shareDeskReplaceHead => 'Substituir arquivos com o mesmo nome?';

  @override
  String get shareDeskReplaceLine => 'Esta pasta já tem arquivos com esses nomes. As cópias do Kryfo ficam no lugar deles.';

  @override
  String get shareDeskReplace => 'Substituir';

  @override
  String get shareDeskUsb => 'Salvar num pendrive ou pasta';

  @override
  String get shareDeskWhat => 'O que este computador compartilha';

  @override
  String get shareDeskReady => 'Pronto';

  @override
  String get shareDeskNoCopy => 'Ainda sem cópia do instalador neste computador';

  @override
  String get shareDeskAndroidRow => 'Celulares Android';

  @override
  String get shareDeskAndroidGet => 'Ainda não está neste computador. Baixe uma vez, pelo Tor.';

  @override
  String get shareDeskMakingLine => 'Só para este computador e o celular da pessoa. Alguns segundos.';

  @override
  String get shareDeskOnlyTwo => 'Só para este computador e o celular da pessoa. Não está conectado à internet.';

  @override
  String get shareDeskOnlineLine => 'Só para este computador e o celular da pessoa. Enquanto estiver conectada, a pessoa pode usar a internet deste computador.';

  @override
  String get shareDeskLeftWifi => 'Este computador saiu do próprio Wi-Fi para isso. Ele volta a se conectar quando você parar de compartilhar.';

  @override
  String get shareDeskStepWin => 'Passo 1 de 2 · hotspot do Windows';

  @override
  String get shareDeskTurnOnWin => 'Ative o hotspot móvel no Windows';

  @override
  String get shareDeskWinLine => 'O Wi-Fi deste computador não consegue criar um para o Kryfo. O Windows consegue, com um botão.';

  @override
  String get shareDeskWinStep2 => 'Ativar o hotspot móvel';

  @override
  String get shareDeskWinOn => 'O hotspot móvel está ativado';

  @override
  String get shareDeskWinWaiting => 'Esperando o hotspot móvel';

  @override
  String get shareDeskWinJoin => 'A pessoa se conecta com o nome e a senha que o Windows mostra ali. Se este computador estiver online, ela pode usar a internet dele enquanto estiver conectada.';

  @override
  String get shareDeskOnWifi => 'Neste Wi-Fi';

  @override
  String get shareDeskFirewall => 'O Windows pergunta se o Kryfo pode acessar esta rede. Escolha redes privadas.';

  @override
  String get shareDeskOnlyNetwork => 'Só nesta rede. Não dá para acessar pela internet.';

  @override
  String get shareDeskOnlySmall => 'Só neste Wi-Fi pequeno.';

  @override
  String get shareDeskNewLink => 'O link é novo toda vez que você abre isto.';

  @override
  String get shareDeskPublicHint => 'Num café ou outro Wi-Fi público, prefira criar um Wi-Fi pequeno ou usar um pendrive.';

  @override
  String get shareDeskPublicHintUsb => 'Num café ou outro Wi-Fi público, prefira usar um pendrive.';

  @override
  String get shareDeskCanGet => 'O que a pessoa pode baixar · confiram as 4 palavras';

  @override
  String shareDeskStartsWith(String command, String hex) {
    return '$command começa com $hex';
  }

  @override
  String get shareDeskSameAndroid => 'As mesmas palavras em toda cópia Android do F-Droid, GitHub e kryfo.app';

  @override
  String shareDeskPhonesSee(String name) {
    return 'Celulares que abrem o link veem “Este computador só tem $name”.';
  }

  @override
  String get shareDeskKeepOpen => 'Deixe esta janela aberta até terminarem.';

  @override
  String get shareDeskBlockedHead => 'O outro aparelho não alcança este computador';

  @override
  String get shareDeskBlockedWin => 'Confiram se estão no mesmo Wi-Fi. Se o Windows perguntou sobre o Kryfo, permita em redes privadas.';

  @override
  String get shareDeskBlockedLinux => 'Um firewall neste computador pode estar bloqueando o Kryfo. Permita, ou use um pendrive.';

  @override
  String get shareDeskUseUsb => 'Usar um pendrive';

  @override
  String get shareDeskUseUsbShort => 'Usar um pendrive';

  @override
  String get shareDeskPublicHead => 'Esta rede não serve para compartilhar';

  @override
  String get shareDeskPublicLine => 'Aqui este computador pode ser acessado pela internet, então o Kryfo não abre uma página nele. Prefira criar um Wi-Fi pequeno ou usar um pendrive.';

  @override
  String get shareDeskPublicLineUsb => 'Aqui este computador pode ser acessado pela internet, então o Kryfo não abre uma página nele. Prefira usar um pendrive.';

  @override
  String get shareDeskOfflineHead => 'Este computador não está em nenhuma rede';

  @override
  String get shareDeskOfflineLine => 'Entre num Wi-Fi, crie um Wi-Fi pequeno ou use um pendrive.';

  @override
  String get shareDeskOfflineLineUsb => 'Entre num Wi-Fi ou numa rede, ou use um pendrive.';

  @override
  String get shareDeskFailedHead => 'Este computador não iniciou o Wi-Fi';

  @override
  String get shareDeskFailedLine => 'O Wi-Fi dele pode estar ocupado ou desligado. Tente de novo, ou compartilhe neste Wi-Fi.';

  @override
  String get shareDeskNoPageHead => 'O Kryfo não conseguiu abrir a página';

  @override
  String get shareDeskNoPageLine => 'Tente de novo. Se continuar, use um pendrive.';

  @override
  String get shareDeskPageOff => 'A página está desligada e a porta fechada.';

  @override
  String get shareDeskWinOffLine => 'A página do Kryfo está desligada. Desative o hotspot móvel nas configurações do Windows quando terminar.';

  @override
  String get shareDeskStoppedZero => 'Ninguém baixou desta vez. A página está desligada e a porta fechada.';

  @override
  String get shareDeskUsbLine => 'Escolha o que salvar, depois o pendrive ou a pasta. Uma nota curta com as 4 palavras vai junto.';

  @override
  String get shareDeskNoteHint => 'As 4 palavras e os comandos de hash';

  @override
  String get shareDeskTotal => 'Total';

  @override
  String get shareDeskChooseFolder => 'Escolher uma pasta';

  @override
  String get shareDeskOpenFolder => 'Abrir pasta';

  @override
  String get shareDeskSavedLater => 'Quem receber depois: compare as 4 palavras ou o hash do arquivo com a nota antes de abrir.';

  @override
  String get shareDeskSpaceFewer => 'Desmarque um arquivo ou escolha outro lugar.';

  @override
  String get shareDeskSpaceOther => 'Escolha outro lugar.';

  @override
  String get shareDeskPickFewer => 'Escolher menos arquivos';

  @override
  String shareDeskNoteTitle(String version) {
    return 'Kryfo $version, passado adiante sem internet';
  }

  @override
  String get shareDeskNoteCheck => 'Confira um arquivo antes de abrir ou instalar. O hash SHA-256 de um arquivo de computador começa com os mesmos caracteres abaixo. Um arquivo Android mostra as 4 palavras quando o Kryfo abre pela primeira vez.';

  @override
  String get shareDeskNoCopyHead => 'Este computador ainda não tem cópia do instalador';

  @override
  String get shareDeskNoCopyWin => 'O Kryfo guarda uma quando é instalado com o arquivo de instalação. Instalações zip e mais antigas não têm.';

  @override
  String get shareDeskNoCopyLinux => 'O Kryfo guarda uma quando o install.sh recebe o tar.gz de onde veio.';

  @override
  String get shareDeskStillAndroid => 'Mesmo assim ele pode passar o Kryfo para celulares Android.';

  @override
  String get shareDeskGetAndroidLine => 'Ele pode passar o Kryfo para celulares Android quando você baixar, pelo Tor.';

  @override
  String get shareDeskGetAndroid => 'Baixar a versão Android';

  @override
  String get shareDeskOtherTitle => 'Baixar as outras versões';

  @override
  String get shareDeskOtherHead => 'Baixe *pelo Tor*';

  @override
  String get shareDeskOtherHeadRunning => 'Baixando *pelo Tor*';

  @override
  String get shareDeskOtherLine => 'Da página de versões do Kryfo. Cada arquivo é conferido com as somas de verificação e a chave de assinatura do Kryfo antes de ser guardado.';

  @override
  String get shareDeskOtherKeep => 'Você pode continuar usando o Kryfo enquanto isso.';

  @override
  String get shareDeskOtherTor => 'Só os arquivos desta versão do Kryfo. Nada começa sozinho.';

  @override
  String shareDeskAlready(String size) {
    return 'Já neste computador · $size';
  }

  @override
  String get shareDeskAndroidMost => 'Android · a maioria dos celulares';

  @override
  String get shareDeskAndroidOlder => 'Android · celulares mais antigos';

  @override
  String get shareDeskMostHint => 'O arquivo menor, para a maioria dos celulares';

  @override
  String get shareDeskChecked => 'Conferido';

  @override
  String get shareDeskNext => 'Próximo';

  @override
  String get shareDeskNotKept => 'Não guardado';

  @override
  String get shareDeskConnecting => 'Conectando pelo Tor';

  @override
  String shareDeskOf(int done, String total) {
    return '$done de $total';
  }

  @override
  String get shareDeskFetchSig => 'Não assinado pelo Kryfo, então foi apagado';

  @override
  String get shareDeskFetchHash => 'Não bateu com as somas de verificação do Kryfo, então foi apagado';

  @override
  String get shareDeskFetchSpace => 'Sem espaço suficiente neste computador';

  @override
  String get shareDeskFetchNet => 'A conexão caiu. Tente de novo para continuar de onde parou.';

  @override
  String get shareDeskStoppedGetting => 'Parado. Tente de novo para continuar de onde parou.';

  @override
  String get shareDeskGetThem => 'Baixar';

  @override
  String get shareDeskStopGetting => 'Parar de baixar';

  @override
  String sharePageDownloadNamed(String name, String size) {
    return 'Baixar $name · $size';
  }

  @override
  String get sharePageAlsoHere => 'Também aqui:';

  @override
  String get sharePageBeforeRun => 'Antes de abrir';

  @override
  String get sharePageCheckPs => 'Confira o arquivo no PowerShell:';

  @override
  String get sharePageCheckTerm => 'Confira o arquivo num terminal:';

  @override
  String sharePageHashStarts(String hex) {
    return 'O hash começa com $hex. A tela do seu amigo mostra o mesmo, com estas 4 palavras:';
  }

  @override
  String get sharePageSmartScreen => 'O Windows pode dizer que protegeu seu PC. Escolha “Mais informações” e depois “Executar assim mesmo”.';

  @override
  String get sharePageDiffStart => 'Começa diferente? Não abra. Apague.';

  @override
  String sharePageOnlyComputer(String name) {
    return 'Este computador só tem $name.';
  }

  @override
  String get sharePageAskAndroid => 'Peça ao seu amigo para baixar primeiro a versão Android, ou para mandar o arquivo do app de outro jeito.';

  @override
  String get shareRxBadHead => 'Não use esta cópia';

  @override
  String get shareRxBadLine => 'Apague agora. Depois pegue o Kryfo em kryfo.app, no F-Droid ou com alguém de confiança.';

  @override
  String get shareRxDelete => 'Apagar este app';

  @override
  String get shareRxCompareAgain => 'Comparar de novo';

  @override
  String get shareRxRedHead => 'Esta cópia não é assinada pelo Kryfo';

  @override
  String get shareRxRedLine => 'As 4 palavras dela não são as do Kryfo. Não use. Apague e pegue o Kryfo de novo.';

  @override
  String shareRxRedCard(String words) {
    return 'As palavras do Kryfo são $words, em toda cópia do F-Droid, GitHub e kryfo.app.';
  }

  @override
  String get shareAppFile => 'Enviar o arquivo do app';

  @override
  String get shareWordsAskLine => 'Peça para a pessoa ler as 4 palavras que o Kryfo dela mostra. Estas são as suas.';

  @override
  String mediaSetPhotosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotos salvas',
      one: '$n foto salva',
    );
    return '$_temp0';
  }

  @override
  String mediaSetVideosSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n vídeos salvos',
      one: '$n vídeo salvo',
    );
    return '$_temp0';
  }

  @override
  String mediaSetItemsSaved(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n fotos e vídeos salvos',
    );
    return '$_temp0';
  }

  @override
  String mediaSetSavedSome(String saved, String total) {
    return '$saved de $total salvos. Abra os outros no visualizador para salvá-los.';
  }

  @override
  String photoQualityAbout(String size) {
    return 'cerca de $size';
  }

  @override
  String get voiceHowTitle => 'Como funciona';

  @override
  String get voiceHowWhat => 'As mensagens de voz viram texto que você lê logo abaixo de cada uma.';

  @override
  String get voiceHowHere => 'Tudo acontece neste celular, até sem internet. Nada do que você ouve é enviado a lugar nenhum.';

  @override
  String get voiceHowHereDesk => 'Tudo acontece neste computador, até sem internet. Nada do que você ouve é enviado a lugar nenhum.';

  @override
  String voiceHowSize(String size) {
    return 'O modelo de voz, Whisper, tem cerca de $size. É isso que o faz entender muitos idiomas sem internet. Ele é baixado uma vez, só no Wi-Fi, a menos que você mude isso.';
  }

  @override
  String voiceHowDelete(String model) {
    return 'Para apagar, toque na lixeira ao lado de $model. As transcrições já feitas continuam.';
  }

  @override
  String deskCatchUpOne(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n mensagens novas',
      one: '$n mensagem nova',
    );
    return '$_temp0';
  }

  @override
  String deskCatchUpMany(int count, String m, String c) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$m mensagens novas em $c conversas',
    );
    return '$_temp0';
  }

  @override
  String get desktopCloseRow => 'Ao fechar a janela';

  @override
  String get desktopCloseKeep => 'Continuar rodando';

  @override
  String get desktopCloseQuit => 'Fechar o Kryfo';

  @override
  String get desktopCloseKeepLine => 'O Kryfo fica na bandeja e as mensagens continuam chegando.';

  @override
  String get desktopCloseQuitLine => 'O Kryfo fecha. As mensagens chegam quando você abrir de novo.';

  @override
  String get desktopStartRowWindows => 'Iniciar o Kryfo com o Windows';

  @override
  String get shareInChat => 'Enviar em uma conversa do Kryfo';

  @override
  String get shareInChatHint => 'Para um contato com a versão mais recente do Kryfo, que pode passar adiante';

  @override
  String get shareChatLimit => 'Os arquivos vão até 50 MB. Só o arquivo do app do Kryfo pode passar disso.';

  @override
  String shareChatAppTitle(String version) {
    return 'Kryfo $version para Android';
  }

  @override
  String get shareChatAppPlain => 'Kryfo para Android';

  @override
  String get shareChatNeedsLatest => 'Precisa da versão mais recente do Kryfo';

  @override
  String shareChatNeedsLatestLine(String name) {
    return '$name precisa da versão mais recente do Kryfo para receber. Depois da atualização, tente de novo.';
  }

  @override
  String get shareChatUnknown => 'O Kryfo vê a versão quando a pessoa escrever para você';

  @override
  String shareChatUnknownLine(String name) {
    return 'O Kryfo vê qual versão $name tem quando a pessoa escrever para você. Depois tente de novo.';
  }

  @override
  String get shareChatCantTake => 'O Kryfo dessa pessoa não pode receber arquivos do app';

  @override
  String get shareChatOnPhone => 'Abra no seu celular';

  @override
  String get shareChatNotSent => 'O Kryfo não conseguiu confirmar a assinatura desta cópia, então ela fica aqui.';

  @override
  String shareChatSending(int done, int total) {
    return 'Enviando · $done de $total MB';
  }

  @override
  String shareChatDownload(String size) {
    return 'Baixar · $size';
  }

  @override
  String shareChatProgress(int done, int total) {
    return '$done de $total MB';
  }

  @override
  String shareChatNoSpace(String need, String free) {
    return 'Sem espaço suficiente. Precisa de $need, há $free livres.';
  }

  @override
  String shareChatWords(String words) {
    return 'As 4 palavras: $words';
  }

  @override
  String get shareChatSave => 'Salvar';

  @override
  String get shareChatPass => 'Passar adiante';

  @override
  String get shareChatInstallLine => 'Arquivos salvos são instalados pelo app Arquivos.';

  @override
  String get shareChatRefused => 'Este arquivo não era assinado pelo Kryfo, então o Kryfo o apagou.';

  @override
  String get linkConfirmTitle => 'Confirme no seu celular';

  @override
  String get linkConfirmLine => 'Abra o Kryfo no seu celular. Assim que ele confirmar que este computador continua conectado, suas mensagens saem daqui.';

  @override
  String get devicesLinkOwnWarning => 'Conecte só um computador que seja seu e que esteja na sua frente. Quem você conectar pode ler e enviar todas as suas mensagens.';

  @override
  String get devicesNewComputerNotice => 'Novo computador conectado';

  @override
  String get devicesNewComputerShade => 'Ele pode ler e enviar suas mensagens. Se não for seu, abra o Kryfo e remova.';

  @override
  String get notesSyncedWithDevices => 'Sincronizado com seus aparelhos';

  @override
  String pcUpdateReadyTitle(String version) {
    return 'O Kryfo $version está pronto';
  }

  @override
  String get pcUpdateReadyLine => 'Baixado e verificado. O Kryfo reinicia para atualizar.';

  @override
  String get pcUpdateNow => 'Atualizar';

  @override
  String get pcUpdateLater => 'Depois';

  @override
  String get pcUpdateRefused => 'Este download não correspondia à versão assinada, por isso nada foi instalado. Baixe o Kryfo na página de download.';

  @override
  String get pcUpdateNoFolder => 'O Kryfo não consegue atualizar a própria pasta aqui. A página de download tem a nova versão.';

  @override
  String get pcUpdateCouldNotStart => 'Não foi possível iniciar a atualização. Tente de novo em instantes.';

  @override
  String get findNameRow => 'Encontrar por @name';

  @override
  String get findNameRowLine => 'Encontre alguém pelo nome público';

  @override
  String get findNameHint => 'name';

  @override
  String get findNameShort => 'Escreva pelo menos 3 letras ou números';

  @override
  String get settingsCantStop => 'O que o Kryfo não consegue impedir';

  @override
  String get cantStopLede => 'Cada recurso do Kryfo faz o que diz. Aqui está onde cada um termina.';

  @override
  String get cantStopShotsHead => 'O bloqueio de capturas em conversas, grupos e salas';

  @override
  String get cantStopShotsA11y => 'Apps que você autorizou a ler a tela (apps de acessibilidade) ainda podem ler a conversa.';

  @override
  String get cantStopShotsMod => 'Um celular com root ou modificado, ou uma cópia do Kryfo alterada para ignorar o bloqueio.';

  @override
  String get cantStopShotsDesk => 'Em computadores com Linux, as capturas não podem ser bloqueadas. No Windows, Bloquear IA e capturas de tela cuida disso.';

  @override
  String get cantStopAiHead => 'Bloquear IA e capturas de tela';

  @override
  String get cantStopAiA11y => 'No Android 8 a 13, apps a que você deu acesso à tela (acessibilidade) ainda podem ler o Kryfo. A partir do Android 14, só ferramentas de acessibilidade de verdade, como o TalkBack, podem.';

  @override
  String get cantStopAiGemini => 'A automação de tela mais nova do Gemini (Android 16, alguns celulares Pixel e Galaxy) só funciona nos apps que você escolhe, e o Kryfo não é um deles. Ainda não conseguimos testá-la.';

  @override
  String get cantStopAiKeyboard => 'O app do seu teclado vê o que você digita, no Kryfo como em qualquer app. Use um teclado em que você confia.';

  @override
  String get cantStopAiDesk => 'No Windows, o Recall e a captura de tela ficam bloqueados. O Linux não consegue bloqueá-los.';

  @override
  String get cantStopIconHead => 'Esconder o ícone do app';

  @override
  String get cantStopIconApps => 'Outros apps do seu celular ainda podem ver que o Kryfo está instalado.';

  @override
  String get cantStopIconAndroid => 'Os próprios diálogos e avisos do Android podem mostrar o nome dele.';

  @override
  String get cantStopDeviceHead => 'Remover um aparelho vinculado';

  @override
  String get cantStopDeviceKept => 'Um aparelho que alguém adulterou pode guardar as mensagens que já tem.';

  @override
  String get cantStopCleanHead => 'Limpar fotos e vídeos';

  @override
  String get cantStopCleanMarks => 'Marcas d’água invisíveis e a impressão própria do sensor da câmera continuam na imagem.';

  @override
  String get cantStopCleanShown => 'O que a imagem mostra (rostos, lugares, reflexos) também continua.';

  @override
  String get cantStopPassHead => 'A frase-senha em um computador';

  @override
  String get cantStopPassGuess => 'Quem copiar a pasta do Kryfo pode testar frases-senha no próprio computador. Quatro ou mais palavras aleatórias aguentam; uma frase-senha curta não.';

  @override
  String get cantStopOnSite => 'Ler no kryfo.app';

  @override
  String get trayVideoDeskLine => 'De um computador, os vídeos vão em qualidade total.';

  @override
  String get fileNeedsTor => 'Arquivos grandes vão pelo Tor. Toque nele para enviar assim que o Tor estiver conectado.';

  @override
  String get shareKryfoOlder => 'Kryfo para celulares antigos';

  @override
  String get sharePickFirst => 'Escolha o primeiro. Se não instalar, tente o outro.';

  @override
  String shareNameSize(String name, String size) {
    return '$name · $size';
  }

  @override
  String shareGetFirst(String size) {
    return 'Baixe primeiro · $size';
  }

  @override
  String get shareOlderHint => 'Para celulares em que o primeiro não instala';

  @override
  String get shareFetchSpacePhone => 'Não há espaço suficiente neste celular';

  @override
  String shareGetFirstAbout(String size) {
    return 'Baixe primeiro · cerca de $size';
  }

  @override
  String get nameOfferTitle => 'Pegue um @name';

  @override
  String get nameOfferLine => 'Para adicionarem você pelo nome';

  @override
  String get nameOfferYours => 'Seu @name';

  @override
  String handleRemoveLock(Object handle) {
    return 'Ninguém pode reservar @$handle por 30 dias.';
  }

  @override
  String handleRemoved(Object handle) {
    return '@$handle removido';
  }

  @override
  String get handleListOff => 'Desligado: ainda podem adicionar você digitando seu @name exato.';

  @override
  String get handleListOn => 'Ligado: seu @name aparece quando alguém digita parte dele na busca.';

  @override
  String get handleTakeBack => 'Você liberou há pouco. Só você pode pegar de volta.';

  @override
  String get contactWhoTheyAre => 'Quem é';

  @override
  String get contactWordsAreTheirs => 'As três palavras dessa pessoa. O número de segurança comprova que é ela.';
}
