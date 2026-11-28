// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: screen protection and screenshot blocking

part of '../main.dart';

// the app-wide block's switch in the secure store, one for the phone
const kBlockAssistKey = 'kryfo.blockassist.on';

extension AppStateScreen on AppState {
  // the lock read, set, up, and the vault open move the flag and the
  // recents picture. only a pin set or not changes what settings show
  (bool, bool, bool, bool) get _lockNow =>
      (lockState.loaded, lockState.lockOn, lockState.locked, lockState.inVault);

  void _lockMoved() {
    final now = _lockNow;
    final was = _lockWas;
    if (was == now) return;
    _lockWas = now;
    unawaited(_applyScreenSecure());
    if (was?.$2 != now.$2) notifyListeners();
  }

  Future<void> loadScreenSecure() async {
    // first, before the lock can move the window: until it is read the
    // window keeps what the last run left. a store that will not say keeps
    // it covered. never touched: the platform's default, never written, so
    // a later choice wins and a computer moved to windows 11 picks it up
    String? kept;
    var read = false;
    try {
      kept = await secureStore.read(key: kBlockAssistKey);
      read = true;
    } catch (e) {
      dlog('assist block: not read (${e.runtimeType})');
      _blockAssist = true;
    }
    if (read) {
      _blockAssist = kept == null ? await blockAssistDefaultHere() : kept == 'true';
    }
    _noRecentsSwitch = await _oldAndroid();
    if (_lockWas == null) {
      _lockWas = _lockNow;
      lockState.addListener(_lockMoved);
    }
    pinShieldHold = (on) => unawaited(forceSecure(on));
    try {
      _shotsCardWaits = (await secureStore.read(key: kOldShotsKey)) == 'true';
      if (_shotsCardWaits) await _readShotsCard();
    } catch (e) {
      dlog('shots card: not read (${e.runtimeType})');
    }
    await _applyScreenSecure();
    notifyListeners();
  }

  // android 12 and older, from the process engine, which answers in a
  // process with no screen too. one that will not say is taken for old there
  Future<bool> _oldAndroid() async {
    final android = AppState.androidForTest ?? Platform.isAndroid;
    try {
      final sdk = await AppState._phoneChannel.invokeMethod<int>('sdk') ?? 0;
      if (sdk <= 0) return android;
      return sdk < 33;
    } catch (e) {
      return android;
    }
  }

  bool get shotsCardDue =>
      _shotsCardWaits && !sessionQuiet && !lockState.inVault;
  // a chat whose phone knows the block, for the card's yes
  bool get shotsCardCan => _shotsCardCan;
  // the whole window stays covered until the card is answered
  bool get shotsCardCovers => _shotsCardWaits;

  Future<void> _readShotsCard() async {
    final can = (await live.shotsCanTurnOn()).isNotEmpty;
    if (can == _shotsCardCan) return;
    _shotsCardCan = can;
    notifyListeners();
  }

  /// the card's answer: [on] blocks in every everyday chat that can, and
  /// with none that can yet the card stays. how many chats it turned on
  Future<int> answerShotsCard({required bool on}) async {
    if (sessionQuiet) return 0;
    final peers = on ? await live.shotsCanTurnOn() : const <String>[];
    if (on && peers.isEmpty) {
      await _readShotsCard();
      return 0;
    }
    for (final peer in peers) {
      await _turnShots(peer, true, live);
    }
    _shotsCardWaits = false;
    await secureStore.delete(key: kOldShotsKey);
    await _applyScreenSecure();
    notifyListeners();
    return peers.length;
  }

  /// the chat's switch: both phones block, or neither does. only once their
  /// phone knows the block; in a decoy it stays on this phone
  Future<void> setChatShots(String peer, bool on) async {
    final db = session.peerDb(peer);
    final s = await db.shotsOf(peer);
    if (!s.peerCan || s.blocked || s.on == on) return;
    await _turnShots(peer, on, db);
  }

  Future<void> _turnShots(String peer, bool on, HaloDb db) async {
    final was = (await db.shotsOf(peer)).blocking;
    final at = await db.turnShots(peer, on: on);
    if (at == null) return;
    final now = (await db.shotsOf(peer)).blocking;
    // blocking from now: what the shade still shows of the chat goes
    if (!was && now) unawaited(_io.unnotify(peer));
    _photoShotsMoved(peer, blocking: now);
    // queued first: a route that is down carries it later
    await db.queueFrame(shotsUid(peer), kFrameShots, peer, '$at');
    _bumpChatRev(peer);
    notifyListeners();
    try {
      await refreshContacts();
    } catch (e) {
      dlog('shots: list not read again (${e.runtimeType})');
    }
    if (await blockedAnywhere(peer)) return;
    await _frameNow(peer, shotsUid(peer), kFrameShots, '$at');
  }

  void _shotsHeard(String peer, ShotsWord w) {
    final was = _shotsWords[peer];
    if (was == null || shotsWins(w, on: was.on, at: was.at)) {
      _shotsWords[peer] = w;
    }
  }

  // what a 1:1 envelope says of the chat's block, and of their phone
  Future<void> _takeShots(
    String peer,
    UnwrappedMessage env,
    HaloDb db, {
    required bool fromDevice,
  }) async {
    if (env.groupId != null || isDevId(peer)) return;
    // written in the developer chat, whose frames never carry the word: it
    // says nothing of their phone, and must not undo what their chat said
    if (env.supportMarker != null) return;
    // a device's copy: a contact's computer never carries the word, so
    // none says nothing of their phone. only a phone's own frames move
    // what it can, a downgrade's too. one that carries it (their phone's,
    // passed on to my computer) still sets the block
    if (fromDevice && env.shots == null) return;
    try {
      final was = (await db.shotsOf(peer)).blocking;
      final changed = await db.takeShots(
        peer,
        env.shots,
        counts: AppState._dataFrame(env) && env.msgUid != null,
        written: env.writtenAt,
        fromDevice: fromDevice,
      );
      if (!changed) return;
      final now = (await db.shotsOf(peer)).blocking;
      _photoShotsMoved(peer, blocking: now);
      _bumpChatRev(peer);
      notifyListeners();
      // blocking from now: what the shade still shows of the chat goes,
      // once, and never what rang since
      if (!was && now) unawaited(_io.unnotify(peer));
      await refreshContacts();
      if (_shotsCardWaits && identical(db, live)) await _readShotsCard();
    } catch (e) {
      dlog('shots: not taken (${e.runtimeType})');
    }
  }

  /// [wrapped] as it goes to [peer]: with the chat's block on it, from the
  /// container that holds the chat
  Future<String> shotsOnWire(String peer, String wrapped) async {
    if (isDevId(peer)) return wrapped;
    final body = shotsBodyOf(wrapped);
    if (body == null) return wrapped;
    ShotsWord? word;
    try {
      final s = await _ownerOf(peer).shotsOf(peer);
      if (s.known) word = s.word;
    } catch (e) {
      dlog('shots: not read for the wire (${e.runtimeType})');
    }
    // no row here: a chat shut away in the vault says what its card kept
    // at the close, or a newer word since, as an open one would
    if (word == null) {
      word = _router.cardOf(peer)?.shots ?? const ShotsWord(on: false, at: 0);
      final heard = _shotsWords[peer];
      if (heard != null && shotsWins(heard, on: word.on, at: word.at)) {
        word = heard;
      }
    }
    _shotsHeard(peer, word);
    // and what this phone understands, on every 1:1 frame (typing.dart)
    capsPut(body);
    _toldCaps(peer);
    // an app that cannot block says nothing of the block: the other phone
    // then claims it for neither
    if (!shotsHonouredHere) return shotsLeft(body);
    return shotsPut(body, word);
  }

  // the chat blocks screenshots on this phone, as its rows say. one that
  // will not read rings as it did before the block
  Future<bool> _shotsBlock(HaloDb db, String peer) async {
    try {
      return (await db.shotsOf(peer)).blocking;
    } catch (e) {
      dlog('shots: not read for the shade (${e.runtimeType})');
      return false;
    }
  }

  /// the chat blocks screenshots on this phone, as the list knows it: read
  /// at once, before a screen opens on it
  bool shotsBlocksChat(String peer) =>
      contacts.any((c) => c.haloId == peer && c.shotsBlocking);

  /// a room, which always blocks, or a group that does, as the list knows
  /// it: read at once, before a screen opens on it
  bool shotsBlocksGroup(String groupId) => groups.any(
    (g) => g.groupId == groupId && (g.expiresAt != null || g.shotsBlocking),
  );
  bool get secureForced => _secureHolds > 0;

  /// the window refuses screenshots now: the app-wide block, a chat or
  /// room that blocks them, a viewer's or a pin screen's hold, the lock
  /// screen, the hidden chats, a pin on android 12 and older or the old
  /// switch's card
  bool get windowSecure =>
      _blockAssist ||
      secureForced ||
      lockState.locked ||
      lockState.inVault ||
      pinBlocksShots ||
      _shotsCardWaits;

  /// a pin set on android 12 and older, which has no switch for the
  /// recents picture: screenshots stay blocked the whole time, as before
  bool get pinBlocksShots => _noRecentsSwitch && lockState.lockOn;

  /// a pin is set: recents shows no picture of the app. a lock turned off
  /// in the decoy is off here too, as anywhere
  bool get recentsHidden => lockState.lockOn || lockState.locked;

  /// the app-wide block: screenshots, the recents picture and what
  /// assistants read of the window, on every session alike
  bool get blockAssistOn => _blockAssist;

  /// kept before the window moves, so a restart finds it. false when the
  /// store refused it and nothing changed
  Future<bool> setBlockAssist(bool on) async {
    if (on == _blockAssist) return true;
    try {
      await secureStore.write(key: kBlockAssistKey, value: on ? 'true' : 'false');
    } catch (e) {
      dlog('assist block: not kept (${e.runtimeType})');
      return false;
    }
    _blockAssist = on;
    notifyListeners();
    await _applyScreenSecure();
    return true;
  }

  Future<void> forceSecure(bool on) async {
    _secureHolds = on ? _secureHolds + 1 : max(0, _secureHolds - 1);
    await _applyScreenSecure();
  }

  /// a new screen came onto the engine: its window and surface hold
  /// nothing of what was sent, and a step refused at its start left this
  /// side believing it. both go again as they are. before the first load
  /// has read the android version, that load sends them
  Future<void> windowAttached() async {
    _secureSent = null;
    _recentsSent = null;
    _blockAssistSent = null;
    if (_lockWas == null) return;
    await _applyScreenSecure();
  }

  Future<void> _applyScreenSecure() async {
    // until the lock is read the cover hides the app, and what the last
    // run left stays
    if (!lockState.loaded) return;
    // a step the window refused is asked for once more, then again at the
    // next change: never taken as done
    final on = windowSecure;
    if (on != _secureSent) {
      _secureSent = on;
      var ok = false;
      for (var tries = 0; tries < 2; tries++) {
        try {
          await AppState._platformChannel.invokeMethod('setSecure', {'on': on});
          ok = true;
          break;
        } catch (e) {
          dlog('setSecure: $e');
          // a newer call took over
          if (_secureSent != on) break;
        }
      }
      if (!ok && _secureSent == on) _secureSent = null;
    }
    await _sendBlockAssist();
    final hide = recentsHidden;
    if (hide == _recentsSent) return;
    _recentsSent = hide;
    var told = false;
    for (var tries = 0; tries < 2; tries++) {
      try {
        await AppState._platformChannel.invokeMethod('setRecentsHidden', {
          'on': hide,
        });
        told = true;
        break;
      } catch (e) {
        dlog('setRecentsHidden: $e');
        if (_recentsSent != hide) break;
      }
    }
    if (!told && _recentsSent == hide) _recentsSent = null;
  }

  // what assistants may read past the flag: after the flag, so the window
  // is covered before anything else moves
  Future<void> _sendBlockAssist() async {
    final on = _blockAssist;
    if (on == _blockAssistSent) return;
    _blockAssistSent = on;
    var told = false;
    for (var tries = 0; tries < 2; tries++) {
      try {
        await AppState._platformChannel.invokeMethod('setBlockAssist', {'on': on});
        told = true;
        break;
      } catch (e) {
        dlog('setBlockAssist: $e');
        if (_blockAssistSent != on) break;
      }
    }
    if (!told && _blockAssistSent == on) _blockAssistSent = null;
  }
}
