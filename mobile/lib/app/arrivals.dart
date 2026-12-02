// SPDX-License-Identifier: GPL-3.0-or-later
// what receiving asks of signal and the engine, and what it holds

part of '../main.dart';

// the json stored for a shipped preview, or null when there is none or
// the sender is not someone accepted. only the url and a one-line title
// survive; anything else the sender put in the map is dropped here
String? shippedPreview(Map<String, String>? pv, {required bool accepted}) {
  if (pv == null || !accepted) return null;
  final url = pv['url'];
  final title = pv['title'];
  if (url == null || title == null || title.trim().isEmpty) return null;
  final clean = title.replaceAll(RegExp(r'\s+'), ' ').trim();
  return jsonEncode({
    'url': url,
    'title': clean.length > 120 ? clean.substring(0, 120) : clean,
    'by': 'sender',
  });
}

/// what a notification says for a message with no text: what kind of
/// file it is, never the name a voice note or a camera clip was saved under
String notifMediaLine(String? fileName, String? mediaPath) {
  if (isVoiceName(fileName)) return l10n.appVoiceMessage;
  if (fileName != null) return mediaWordOf(fileName);
  return mediaPath != null ? l10n.appPhoto : '';
}

/// a video or a picture by its kind, a gif as one, a document by its name
String mediaWordOf(String fileName) {
  if (nameSaysVideo(fileName)) return l10n.chatVideo;
  if (!nameSaysPicture(fileName)) return fileName;
  return extOf(fileName) == 'gif' ? l10n.gifBadge : l10n.appPhoto;
}

// what receiving and reaching someone ask of signal, the engine and
// android, in one place so the paths through them can run on stand-ins
class AppIo {
  const AppIo();

  Future<String?> decrypt(
    String peer,
    String cipher, {
    bool flagKeyChange = false,
  }) => signalDecrypt(peer, cipher, flagKeyChange: flagKeyChange);

  // as decrypt, but an open [keep] turns down throws ShelfFull and spends
  // no key: the same cipher opens again later
  Future<String?> decryptIf(
    String peer,
    String cipher,
    bool Function(String plain) keep, {
    bool flagKeyChange = false,
  }) => signalDecrypt(peer, cipher, flagKeyChange: flagKeyChange, keep: keep);

  // what a full shelf left on the relay for [xPub]: "mark", "free" or
  // "drop" (HaloNostrLetHeld)
  // every call below that reaches the relays names the identity it runs
  // on: [ident] is the one the contact knows (AppState.identOf)
  Future<String> letHeld(int ident, String xPub, String how) =>
      engine.nostrLetHeld(ident, xPub, how);

  // "mark" for each of [peers] where anything is held: nothing restarts
  Future<String> markHeld(List<(int, String)> peers) =>
      engine.nostrMarkHeld(peers);

  // the pinned chats, live on the public relays first from the next start
  // or route switch on. the engine keeps them in memory only
  Future<String> pinFirst(List<(int, String)> peers) =>
      engine.nostrPinned(peers);

  // the chats on top of the list, the most recent first: the batch that
  // holds them asks first at the start. in memory only
  Future<String> firstChats(List<(int, String)> peers) =>
      engine.nostrFirstChats(peers);

  Future<List<String>> sessionAddresses() =>
      signalSession.sessionStore.allSessionAddresses();

  Future<void> dropSession(String peer) =>
      signalSession.sessionStore.delete(peer);

  // the x key [peer]'s session runs on, as hex
  Future<String?> sessionXPub(String peer) async {
    final raw = await (await signalFor(peer))?.sessionIdentity(peer);
    if (raw == null) return null;
    final pub = raw.length == 33 ? raw.sublist(1) : raw;
    return pub.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  // a first message from someone with no session yet: opened under a
  // placeholder, the sender's claim checked against their key, and the
  // session moved to them. a name bound here to another key keeps it: the
  // sender then gets an id of their own (unboundIdOf). null when any of it
  // fails in a way that may pass later, FirstRefused when it never opens
  Future<({String haloId, String plain, UnwrappedMessage env})?>
  openFirstContact(String cipher) => _openFirst(cipher);

  Future<bool> hasSession(String peer) => hasSessionWith(peer);

  Future<String> encrypt(String peer, String plain) =>
      signalEncrypt(peer, plain);

  // as encrypt, with the identity the door sealed on: the relay call that
  // carries it takes that one
  Future<({int ident, String cipher})> seal(String peer, String plain) =>
      signalSeal(peer, plain);

  void listen(int ident, String xPub, {bool fresh = false}) =>
      engine.nostrSubscribeBg(ident, xPub, fresh: fresh);

  // a hidden chat's key: its address keeps a relay socket of its own
  void listenHidden(int ident, String xPub, {bool fresh = false}) =>
      engine.nostrSubscribeHiddenBg(ident, xPub, fresh: fresh);

  void unlisten(int ident, String xPub) =>
      engine.nostrUnsubscribeBg(ident, xPub);

  String edPub() => engine.myEdPubkey();

  String xPub() => engine.myXPubkey();

  // a linked computer that is not confirmed as linked sends nothing, here
  // too
  Future<String> relaySend(int ident, String xPub, String cipher) async =>
      linkSendsHeld ? 'error: held' : engine.nostrSend(ident, xPub, cipher);

  // [rest]: no message, so it waits behind messages for a dial
  Future<String> onionSend(
    String onion,
    String cipher, {
    bool rest = false,
  }) async =>
      linkSendsHeld ? 'error: held' : engine.sendTo(onion, cipher, rest: rest);

  // a typing frame: sealed only on a session past its opener, and sent
  // straight to the peer's door, never anywhere else (typing.dart)
  Future<String> typingSeal(String peer, String plain) =>
      signalEncrypt(peer, plain, onlySettled: true);

  Future<String> typingSend(String onion, String cipher) async =>
      linkSendsHeld ? 'error: held' : engine.sendTyping(onion, cipher);

  Future<String> firstContactSend(
    int ident,
    String xPub,
    String fc,
    String cipher,
  ) async => linkSendsHeld
      ? 'error: held'
      : sendFirstContactNoted(ident, xPub, fc, cipher);

  // [payload] names the chat here only: android gets the tag [on] keeps
  // for it
  Future<void> notify({
    required String title,
    required String body,
    required String payload,
    required HaloDb on,
    String? msgUid,
    int? burnAt,
    // no sound, no buzz, no heads-up: still in the shade
    bool silent = false,
    bool request = false,
  }) async {
    // a wipe under way: its last word may wait on the network a while
    if (haloWiping) return;
    if (await quietNow()) return;
    // a linked computer not confirmed yet: what came lands in its chat,
    // nothing pops up for it
    if (linkSendsHeld) return;
    // a computer catching up at its start: counted, said once after
    if (deskCatchUp.hold(payload, on, msgUid)) return;
    final id = await showMessageNotification(
      request: request,
      title: title,
      body: body,
      chat: payload,
      tag: await on.notifTag(payload),
      msgUid: msgUid,
      burnAt: burnAt,
      hidden: on.container.wrapped,
      silent: silent,
    );
    // a folded one keeps the ring of the first message it holds
    // the shared one opens the chat list, on no message
    if (id == null || msgUid == null || id == sharedNotifId) return;
    if (!ringIsFirst(payload)) return;
    try {
      await on.noteRing(id, payload, msgUid);
      desk_trace.trace('toast ring kept');
    } catch (e) {
      dlog('ring: not kept (${e.runtimeType})');
    }
  }

  // a banner in the app for a message to another chat, when one fits
  // (bannerFits). true when it showed: the shade's copy then goes quietly.
  // with previews off it names no one and says nothing of the message
  Future<bool> banner(
    BannerNote note, {
    required bool hidden,
    bool request = false,
  }) async {
    if (haloWiping) return false;
    // a message request pops up only with its switch on, here too
    if (request && !await loadRequestPopups()) return false;
    if (linkSendsHeld || deskCatchUp.holding) return false;
    final fits = bannerFits(
      inFront:
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed,
      locked: lockState.locked,
      quiet: await quietNow(),
      reading: false,
      muted: false,
      inVault: lockState.inVault,
      hiddenChat: hidden,
    );
    if (!fits) return false;
    final plain = await loadNotifPlain() || await loadHideNotifContent();
    // the lock or a decoy may have come up while that was read
    if (lockState.locked || await quietNow()) return false;
    showInAppBanner(
      plain
          ? BannerNote(
              chat: note.chat,
              title: l10n.notificationsNewMessage,
              body: '',
            )
          : note,
    );
    return true;
  }

  // a stranger's @name hint, one read at the registry
  // (requestRegistryRead). the app binds what it gives to the key
  Future<RegistryAnswer> requestRegistry(String hint) =>
      requestRegistryRead(hint);

  // a request up in the shade, named once its @name checked out
  Future<void> retitleRequest(String payload, String title, String body) =>
      retitleRequestFold(payload, title, body);

  // what this process showed for a chat leaves the shade
  Future<void> unnotify(String payload) {
    deskCatchUp.read(payload);
    return clearNotificationsFor(payload);
  }

  // the same for a chat whose rows went, by the tags read before
  Future<void> unnotifyGone(String payload, Set<String> tags) =>
      clearNotificationsFor(payload, tags: tags);

  // one message's notification leaves the shade
  Future<void> unnotifyMessage(String msgUid) {
    deskCatchUp.gone(msgUid);
    return clearMessageNotification(msgUid);
  }
}

/// a computer's start: what came while it was off rings once, as a count
final deskCatchUp = DeskCatchUp(
  unreadOf: (on, chat) => (on as HaloDb).unreadIn(chat),
  show: showCatchUpToast,
);

// the engine's sealing for the router
class EngineSeal implements VaultSeal {
  const EngineSeal();

  // a failure is one arrival not kept, never the rest of the batch
  @override
  String? seal(String pub, String b64) {
    try {
      final r = engine.vaultSeal(pub, b64);
      return r.isEmpty || r.startsWith('error') ? null : r;
    } catch (e) {
      dlog('seal: $e');
      return null;
    }
  }

  // a call that fails as a whole throws, so no row goes unopened
  @override
  List<String?> openMany(String priv, List<String> b64s) =>
      engine.vaultOpenMany(priv, b64s);
}

// a message the stranger cap held, kept as it opened: signal has spent the
// keys for it, so it is let in from here once they are accepted. a held
// cipher from before this was kept as it came
const _kHeldWire = 'wire:';
String heldWire(String wire) => '$_kHeldWire$wire';
String? heldWireOf(String held) =>
    held.startsWith(_kHeldWire) ? held.substring(_kHeldWire.length) : null;

// what was opened and not filed yet, by its hash, the oldest going first
// past [max] chars
class _Kept<V> {
  _Kept(this.max, this.size);
  final int max;
  final int Function(V) size;
  final _m = <String, V>{};
  var _chars = 0;

  V? operator [](String k) => _m[k];

  V? take(String k) {
    final v = _m.remove(k);
    if (v != null) _chars -= size(v);
    return v;
  }

  void put(String k, V v) {
    take(k);
    _m[k] = v;
    _chars += size(v);
    while (_chars > max && _m.length > 1) {
      take(_m.keys.first);
    }
  }

  void clear() {
    _m.clear();
    _chars = 0;
  }
}

// a first contact signal opened, and how far its filing got: a try after
// one that failed goes on from there
class _FirstOpen {
  _FirstOpen(this.haloId, this.plain, this.env);
  String haloId;
  final String plain;
  final UnwrappedMessage env;
  // moved off a hidden chat's name already
  bool refiled = false;
  // whether its row was new on the first try
  bool? fresh;
  // who its address was heard as before it, once read
  bool heard = false;
  String? heardAs;
}

// a frame that came before the message it names, as it came
typedef _Early = ({
  String uid,
  HaloDb db,
  HaloDb? into,
  String sender,
  String wire,
  int? arrivedAt,
  int? wrappedAt,
  Reached? reached,
  int at,
});

// a stranger's cap held a message back, in the container it was going to
class _HeldIn extends CapHeld {
  const _HeldIn(this.into);
  final HaloDb into;
}

// a first contact without its proof of work: nothing of it is kept
class _NoProof implements Exception {
  const _NoProof();
}

/// a first message from someone with no session yet, as
/// AppIo.openFirstContact. [v4]: an opener at one of my v4 invites, checked
/// already for its seal and its keys (inviteOpenerHolds): it must carry the
/// pair's seed and, with a face, the face signature for that invite, and
/// its pair is seeded before anything is sent. without it, an opener on a
/// v4 invite's keys is refused: those open only at the invite's address
Future<({String haloId, String plain, UnwrappedMessage env})?> _openFirst(
  String cipher, {
  InviteArrival? v4,
}) async {
  {
    const tempPeer = '_pending_back_pair_';
    try {
      if (v4 == null && await _onInviteKeys(cipher)) {
        dlog('back-pair: an invite opener off its address, dropped');
        throw const FirstRefused('invite');
      }
      // always start clean: a leftover temp session or parked identity from
      // a prior pairing would poison this prekey decrypt.
      await signalSession.sessionStore.delete(tempPeer);
      await signalSession.identityStore.removePeerIdentity(tempPeer);
      final plain = await signalDecrypt(tempPeer, cipher);
      if (plain == null) {
        await signalSession.sessionStore.delete(tempPeer);
        firstFails.note('decrypt');
        return null;
      }
      // a one-time invite is spent once anything opened on its keys, filed
      // or refused below
      if (v4 != null) await spendOpenedInvite(v4);
      final env = unwrapMessage(plain);
      final h = env.senderHaloId;
      final e = env.senderEdPub;
      if (h == null || e == null) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: envelope missing identity fields');
        throw const FirstRefused('shape');
      }
      final derived = engine.idFromEdPub(e);
      if (derived != h) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: HaloID mismatch');
        throw const FirstRefused('id');
      }
      // this phone's own words and key only ever go out from here
      if (_receiving.ownWords(h, e)) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: gives my own words, dropped');
        throw const FirstRefused('claim');
      }
      // nobody starts a chat as the developer: his three words are only 33
      // bits and his keys are pinned. no session is kept under them
      if (devCardClaim(id: h, xPub: env.senderXPub)) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: claims the developer, dropped');
        throw const FirstRefused('claim');
      }
      final record = await signalSession.sessionStore.load(tempPeer);
      final key = record == null
          ? null
          : signalSession.lib.sessionInfo(record).remoteIdentity;
      // the x key it gives for itself is the one its session runs on
      final x = env.senderXPub;
      if (record == null ||
          key == null ||
          (x != null &&
              x.isNotEmpty &&
              !_eqBytes(_xIdentity(x.toLowerCase()) ?? const [], key))) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: key mismatch');
        firstFails.note('key');
        return null;
      }
      // a key "this isn't them" blocked opens nothing, under any name
      final kx = _keyHex(key);
      if (await _receiving._keyBlockedHere(kx)) {
        await signalSession.sessionStore.delete(tempPeer);
        dlog('back-pair: dropped');
        // what the debug list says names no block the screen does not show
        throw FirstRefused(await live.keyBlocked(kx) ? 'blocked' : 'decrypt');
      }
      // a name stays with the key first seen for it
      var at = h;
      final bound = await _boundIdentity(
        h,
        ss: signalSession,
        row: live.getContact,
      );
      // unless the name came with a request, an introduction or a group,
      // nobody checked it and its chat was deleted: then it is free
      if (bound != null &&
          !_eqBytes(bound, key) &&
          _firstWouldPass(env) &&
          await appState._nameFree(h, await live.getContact(h))) {
        await appState.releaseName(h);
        dlog('back-pair: a deleted name let go');
      } else if ((bound != null && !_eqBytes(bound, key)) ||
          (bound == null && await _receiving._tombedArriving(h)) ||
          _receiving._decoyWords(h)) {
        // bound to another key, let go by "this isn't them", or the
        // decoy's: the words go to no one who writes first
        at = unboundIdOf(key);
        final held = await _boundIdentity(
          at,
          ss: signalSession,
          row: live.getContact,
        );
        if (held != null && !_eqBytes(held, key)) {
          await signalSession.sessionStore.delete(tempPeer);
          firstFails.note('bound');
          return null;
        }
        dlog('back-pair: a name bound to another key, filed on its own');
      }
      // a v4 opener carries its pair's seed, and its face signs for the
      // invite it came to
      Uint8List? seed;
      if (v4 != null) {
        seed = inviteOpenerSeed(env, key, v4.invite.id);
        if (seed == null) {
          await signalSession.sessionStore.delete(tempPeer);
          dlog('back-pair: a v4 opener without its seed or face, dropped');
          throw const FirstRefused('seed');
        }
      }
      // move session from temp to where it is filed, and a v4 pair's seed
      // with it in one transaction: on its v4 addresses before anything
      // goes to them
      // the pair is named by the whole identity key, 0x05 first, as
      // pairOf reads it; the engine takes the x key
      final peerKey = _hexOf(key);
      await keepOpenedSession(
        at,
        record,
        also: v4 == null || seed == null
            ? null
            : (t) => seedPairIn(t, v4.ident, peerKey, seed!),
      );
      await signalSession.sessionStore.delete(tempPeer);
      if (v4 != null && seed != null) {
        final res = await engine.pairSeed(
          v4.ident,
          peerKey.substring(2),
          _hexOf(seed),
        );
        if (res != 'ok') dlog('back-pair: seed not taken ($res)');
      }
      return (haloId: at, plain: plain, env: env);
    } on FirstRefused {
      rethrow;
    } catch (e) {
      dlog('back-pair error: $e');
      firstFails.note('open');
      try {
        await signalSession.sessionStore.delete(tempPeer);
      } catch (_) {
        // the next first contact clears the placeholder before it starts
      }
      return null;
    }
  }
}
