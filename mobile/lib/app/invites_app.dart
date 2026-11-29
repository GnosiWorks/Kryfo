// SPDX-License-Identifier: GPL-3.0-or-later
// v4 invites in the app: the main invite kept and
// listened on, the link and qr handed out, a first contact made from a
// link's bundle, and an opener at one of my invites checked before it opens

part of '../main.dart';

const _b32 = 'abcdefghijklmnopqrstuvwxyz234567';

/// the 32-byte service key of v3 onion address [onion], null for anything
/// else: base32 of the key, two checksum bytes and version 3, and the
/// engine gives back the same address for the key
Uint8List? onionKeyOf(String onion) {
  final s = onion.endsWith('.onion')
      ? onion.substring(0, onion.length - 6)
      : onion;
  if (s.length != 56) return null;
  final out = <int>[];
  var acc = 0, bits = 0;
  for (final c in s.split('')) {
    final v = _b32.indexOf(c);
    if (v < 0) return null;
    acc = (acc << 5) | v;
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      out.add((acc >> bits) & 0xff);
    }
  }
  if (out.length != 35 || out[34] != 3) return null;
  final key = Uint8List.fromList(out.sublist(0, 32));
  try {
    if (engine.onionOfKey(_hexOf(key)) != '$s.onion') return null;
  } catch (_) {
    return null;
  }
  return key;
}

String _hexOf(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

Uint8List _bytesOfHex(String h) => Uint8List.fromList([
  for (var i = 0; i + 1 < h.length; i += 2)
    int.parse(h.substring(i, i + 2), radix: 16),
]);

/// a v4 opener at one of my invites, as its line came: the invite, the
/// identity it is of and the key the wrap's seal was signed with
class InviteArrival {
  const InviteArrival(this.ident, this.invite, this.sealPk);
  final int ident;
  final InviteRow invite;
  final String sealPk;
}

/// [arrival]'s opener checked before anything is decrypted: its
/// seal is the hello seal key of my identity and the key it names, and it
/// is on the invite's own prekeys. false drops it, and spends nothing
bool inviteOpenerHolds(
  KryfoSignal lib,
  InviteArrival arrival,
  Uint8List body, {
  required String Function(int ident, String senderX) helloSealPk,
}) {
  final LsPreKeyMessageInfo info;
  try {
    info = lib.preKeyMessageInfo(body);
  } catch (_) {
    return false;
  }
  if (info.version < 4 || info.identityKey.length != 33) return false;
  final want = helloSealPk(arrival.ident, _hexOf(info.identityKey.sublist(1)));
  if (want.startsWith('error') || want != arrival.sealPk.toLowerCase()) {
    return false;
  }
  final inv = arrival.invite;
  // a one-time invite's opener is on its ec prekey too, a main one's on
  // none
  return info.signedPreKeyId == inv.spkId &&
      info.kyberPreKeyId == inv.kyberId &&
      info.preKeyId == inv.ecId;
}

/// a v4 opener's envelope checked after it opened: it carries the
/// pair's seed, and a face signature over its own key and my invite's id
/// whenever it shows a face. the seed, or null to refuse it
Uint8List? inviteOpenerSeed(
  UnwrappedMessage env,
  List<int> sessionKey,
  String inviteId,
) {
  final s = env.addrSeed;
  if (env.protoGen != 4 || s == null || s.length != 64) return null;
  final Uint8List seed;
  try {
    seed = _bytesOfHex(s);
  } catch (_) {
    return null;
  }
  if (seed.length != 32) return null;
  final e = env.senderEdPub;
  if (e != null) {
    final fs = env.faceSig;
    if (fs == null || fs.length != 128 || e.length != 64) return null;
    try {
      final ok = ed.verify(
        ed.PublicKey(_bytesOfHex(e)),
        faceText(sessionKey, _bytesOfHex(inviteId)),
        _bytesOfHex(fs),
      );
      if (!ok) return null;
    } catch (_) {
      return null;
    }
  }
  return seed;
}

/// the pair of my [ident] with identity key [peerKeyHex] made again by a
/// v4 first contact: its addresses mix [seed] in from the first message.
/// in [t], the transaction its session is written in: the old row never
/// goes without the new one, nor the seed without the session
Future<void> seedPairIn(
  DatabaseExecutor t,
  int ident,
  String peerKeyHex,
  Uint8List seed,
) async {
  await t.delete(
    'pairs',
    where: 'ident = ? AND peer = ? AND their_device = 1 AND my_device = 1',
    whereArgs: [ident, peerKeyHex],
  );
  await putSeededPair(t, ident, peerKeyHex, seed);
}

// whether [cipher] is an opener on any of my v4 invites' keys (signed,
// kyber or ec): those open only at the invite's own address, after its
// checks
Future<bool> _onInviteKeys(String cipher) async {
  final Uint8List w;
  try {
    w = base64Decode(cipher);
  } catch (_) {
    return false;
  }
  if (w.isEmpty || w[0] != kLsPreKey) return false;
  final LsPreKeyMessageInfo info;
  try {
    info = signalSession.lib.preKeyMessageInfo(Uint8List.sublistView(w, 1));
  } catch (_) {
    return false;
  }
  // rows that do not read: the store the opener would open in is the same
  // file, so nothing opens on an invite's keys then either
  try {
    return onInviteKeys(await live.open(), signalSession.ident, info);
  } catch (_) {
    return false;
  }
}

/// whether an opener named by [info] is on any key of one of [ident]'s
/// invites: its signed prekey, its kyber prekey or its ec prekey
Future<bool> onInviteKeys(
  DatabaseExecutor db,
  int ident,
  LsPreKeyMessageInfo info,
) async {
  final rows = await db.query(
    'invites',
    columns: ['spk_id', 'kyber_id', 'ec_id'],
    where: 'ident = ?',
    whereArgs: [ident],
  );
  bool on(Object? id, int? used) => used != null && id == used;
  return rows.any(
    (r) =>
        on(r['spk_id'], info.signedPreKeyId) ||
        on(r['kyber_id'], info.kyberPreKeyId) ||
        on(r['ec_id'], info.preKeyId),
  );
}

/// the identity and invite id an invite address's lines are tagged with
/// (`f<ident>:<invite>`), null for any other tag
(int, String)? inviteTagOf(String tag) {
  final m = RegExp(r'^f(\d{1,4}):([0-9a-f]{32})$').firstMatch(tag);
  if (m == null) return null;
  return (int.parse(m.group(1)!), m.group(2)!);
}

/// a one-time invite something opened on: its keys, its address and my
/// hello row for it go, whatever becomes of the opener. none
/// that fails stops the opener: its filing spends it again
Future<void> spendOpenedInvite(InviteArrival a) async {
  if (!a.invite.oneTime) return;
  try {
    final db = await live.open();
    await spendOneTime(db, signalSession, a.invite);
    await db.delete(
      'hellos',
      where: 'ident = ? AND way = ? AND invite_id = ?',
      whereArgs: [a.ident, kHelloOut, a.invite.id],
    );
    await engine.unsubscribeFcKey(a.ident, a.invite.id);
  } catch (e) {
    dlog('invite: not spent (${e.runtimeType})');
  }
}

extension AppStateInvites on AppState {
  /// a line from one of my invites' first-contact addresses: the seal's
  /// key, a bar and what came. an opener is opened only when its seal and
  /// its keys are the invite's; one that fails a check is dropped and
  /// spends nothing; a one-time invite goes with its first opener
  Future<void> _receiveAtInvite(
    int ident,
    String inviteId,
    String line,
    String h,
    void Function() arrived, {
    Reached? reached,
  }) async {
    final bar = line.indexOf('|');
    final sealPk = bar == 64 ? line.substring(0, 64) : '';
    final cipher = bar == 64 ? line.substring(65) : '';
    final db = await live.open();
    final row = ident == signalSession.ident
        ? await inviteOf(db, ident, inviteId)
        : null;
    // a hello: "KHL1" and its proof of work
    if (row != null && cipher.startsWith(kHelloWireStart)) {
      final hw = helloOfWire(cipher);
      if (hw == null) {
        firstFails.note('wire');
        await live.markSeenLong(h);
        arrived();
        return;
      }
      await _receiveHello(ident, row, sealPk, hw.hello, hw.nonce, h, arrived);
      return;
    }
    final Uint8List w;
    try {
      w = base64Decode(cipher);
    } catch (_) {
      firstFails.note('wire');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    // a copy of one opened here and not filed yet is filed, though its
    // one-time invite went as it opened
    final opened =
        _firstOpened[sha256.convert(utf8.encode(cipher)).toString()] != null;
    if (row == null ||
        (!row.openAt(unixHours()) && !opened) ||
        w.isEmpty ||
        w[0] != kLsPreKey) {
      dlog('invite: a line dropped');
      firstFails.note(row == null ? 'invite' : 'line');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    final arrival = InviteArrival(ident, row, sealPk);
    if (!inviteOpenerHolds(
      signalSession.lib,
      arrival,
      Uint8List.sublistView(w, 1),
      helloSealPk: engine.helloSealPk,
    )) {
      firstFails.note('seal');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    // a pairing's invite before the person's add: nothing opens there and
    // nothing is spent. not acked either, so it comes again once the add
    // listens on the invite
    final held = await db.query(
      'hellos',
      columns: ['peer'],
      where: 'ident = ? AND way = ? AND invite_id = ?',
      whereArgs: [ident, kHelloPair, inviteId],
      limit: 1,
    );
    if (held.isNotEmpty) {
      firstFails.note('held');
      throw const _FirstWaits();
    }
    // my one-time invite inside a hello: only the owner it went to opens
    // on it, anyone else is dropped before decrypt and spends nothing
    final out = await db.query(
      'hellos',
      columns: ['peer'],
      where: 'ident = ? AND way = ? AND invite_id = ?',
      whereArgs: [ident, kHelloOut, inviteId],
      limit: 1,
    );
    if (out.isNotEmpty) {
      final info = signalSession.lib.preKeyMessageInfo(
        Uint8List.sublistView(w, 1),
      );
      if (_hexOf(info.identityKey) != out.first['peer']) {
        firstFails.note('owner');
        await live.markSeenLong(h);
        arrived();
        return;
      }
    }
    final (String, RouteTo)? paired;
    try {
      paired = await backPairFromCipher(cipher, reached: reached, v4: arrival);
    } on FirstRefused catch (e) {
      firstFails.note(e.why);
      await live.markSeenLong(h);
      arrived();
      return;
    }
    if (paired == null) {
      // opened and not filed, or not opened yet: it comes again
      throw StateError('invite: an opener not filed');
    }
    await spendOpenedInvite(arrival);
    await live.markSeen(h);
    if (AppState._shown(paired.$2)) arrived();
    // my hello's one-time invite: its owner holds what follows the opener
    // until I answer (3c), so the empty answer goes now
    if (out.isNotEmpty) {
      unawaited(_answerNewSession(paired.$1));
      unawaited(_helloAnswered(paired.$1));
    }
  }

  // my face on the main invite: the onion key, F and F's signature
  InviteFace? _mainInviteFace() {
    final onion = onionKeyOf(myOnion);
    final f = engine.myEdPubkey();
    if (onion == null || f.length != 64) return null;
    return InviteFace(
      onionKey: onion,
      face: _bytesOfHex(f),
      sign: (m) {
        final s = engine.faceSign(_hexOf(m));
        if (s.length != 128) throw StateError('no face signature');
        return _bytesOfHex(s);
      },
    );
  }

  String _fcPkOfKey(Uint8List sk) {
    try {
      return engine.fcKeyPk(_hexOf(sk));
    } catch (e) {
      return 'error: $e';
    }
  }

  /// the upkeep again once kInviteUpkeep has passed since the last, from
  /// the outbox's tick: an always-on phone lets an expired invite's keys
  /// and the v3 keys go on time, and makes the main one again at six
  /// months, without waiting for a start
  Future<void> keepMyInvitesDue({int? nowMs}) {
    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    final owed = _invitesFaceOwed && _mainInviteFace() != null;
    if (_invitesKeep != null ||
        (!owed &&
            (now - _invitesKeptAt).abs() < kInviteUpkeep.inMilliseconds)) {
      return Future.value();
    }
    return keepMyInvites(
      nowMs: nowMs,
    ).catchError((Object e) => dlog('invites: not kept (${e.runtimeType})'));
  }

  /// the main identity's invites kept (made, made again at six months,
  /// dropped a day after expiry, the developer's never) and each live one
  /// listened on. the everyday side only: a quiet session has none. one
  /// upkeep or reset at a time: a call while one runs joins it, as two at
  /// once would each make a main invite
  Future<void> keepMyInvites({int? nowMs}) => _invitesKeep ??= _keepMyInvites(
    nowMs: nowMs,
  ).whenComplete(() => _invitesKeep = null);

  Future<void> _keepMyInvites({int? nowMs}) async {
    if (sessionQuiet || !signalSession.ready) return;
    _invitesKeptAt = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    final face = _mainInviteFace();
    final db = await live.open();
    // the onion comes after the start's upkeep: the invites people hold
    // are listened on now, and made or dropped once it is there
    _invitesFaceOwed = face == null;
    if (face == null) {
      dlog('invites: no face yet, listened on and kept once it is there');
      // the ones an old key signed go already: the onion's first moments
      // hand out no invite of keys nobody holds
      if (!linkedRole) {
        await _invitesGone(db, await dropForeignInvites(db, signalSession));
        await _listenMyInvites(db, nowMs: nowMs);
      }
      return;
    }
    final up = await keepInvites(
      db,
      signalSession,
      fcPkOf: _fcPkOfKey,
      face: face,
      dev: devModeOf(myXPub),
      nowMs: nowMs,
    );
    if (up.made != null) dlog('invites: a main invite made');
    await _invitesGone(db, up.dropped);
    // a hello waiting for an accept past its invite's life and a day
    // builds on keys its sender let go
    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    await db.delete(
      'hellos',
      where: 'way = ? AND at < ?',
      whereArgs: [kHelloIn, now - (kOneTimeHours + kSkewHours) * 3600 * 1000],
    );
    await _dropPairsHeld(db, nowMs: nowMs);
    await _listenMyInvites(db, nowMs: nowMs);
    // my groups' admins hear a roster invite made, and the pairs it makes
    // are owed their hellos
    if (up.roster != null) await _tellRosterInviteAll();
    await _passRosterOwed();
    await _rosterHellos();
    unawaited(sendHellosOwed(nowMs: nowMs));
  }

  // invites whose keys and row went: their address is not listened on
  Future<void> _invitesGone(Database db, List<String> ids) async {
    for (final id in ids) {
      await engine.unsubscribeFcKey(kMainIdent, id);
      // a hello of mine whose one-time invite went waits for nothing more
      await db.delete(
        'hellos',
        where: 'ident = ? AND way = ? AND invite_id = ?',
        whereArgs: [kMainIdent, kHelloOut, id],
      );
    }
  }

  /// "reset my invite link" for the v4 link, qr and handle: the main
  /// invite handed out goes at once, keys, address and row, and a new one
  /// is made and listened on. a failure throws: nothing says it was reset.
  /// before signal is ready it waits for it, and throws if it does not come
  Future<void> resetMyInvite({int? nowMs}) async {
    if (sessionQuiet || devModeOf(myXPub)) return;
    await _signalReadyForReset();
    // an upkeep under way ends first, and one asked for meanwhile joins
    // this reset
    for (var busy = _invitesKeep; busy != null; busy = _invitesKeep) {
      try {
        await busy;
      } catch (_) {}
    }
    final run = _resetMyInvite(nowMs: nowMs);
    _invitesKeep = run
        .then<void>((_) {}, onError: (_) {})
        .whenComplete(() => _invitesKeep = null);
    await run;
  }

  /// signal ready for a reset: waited for while the start still boots it,
  /// a throw if it never came, so nothing says a link was reset
  Future<void> _signalReadyForReset() async {
    if (signalSession.ready) return;
    await _signalReady.future.timeout(signalWait, onTimeout: () {});
    if (!signalSession.ready) throw StateError('signal not ready');
  }

  Future<void> _resetMyInvite({int? nowMs}) async {
    final db = await live.open();
    final up = await resetMainInvite(
      db,
      signalSession,
      fcPkOf: _fcPkOfKey,
      face: _mainInviteFace(),
      nowMs: nowMs,
    );
    for (final id in up.dropped) {
      await engine.unsubscribeFcKey(kMainIdent, id);
    }
    dlog('invites: the main invite reset');
    await _listenMyInvites(db, nowMs: nowMs);
  }

  Future<void> _listenMyInvites(DatabaseExecutor db, {int? nowMs}) async {
    final h = unixHours(nowMs);
    final keys = await fcKeysOf(db, kMainIdent);
    // a pairing's invite held for the person's add is not listened on yet
    final held = {
      for (final r in await db.query(
        'hellos',
        columns: ['invite_id'],
        where: 'ident = ? AND way = ?',
        whereArgs: [kMainIdent, kHelloPair],
      ))
        r['invite_id'] as String,
    };
    for (final r in await invitesOf(db, kMainIdent)) {
      final sk = keys[r.id];
      if (sk == null || !r.openAt(h) || held.contains(r.id)) continue;
      final res = await engine.subscribeFcKey(kMainIdent, r.id, _hexOf(sk));
      if (res != 'ok') dlog('invites: not listened on ($res)');
    }
  }

  /// the hellos of [haloId]'s keys let go, as a delete, a block or "this
  /// isn't them" lets them go: one owed to them is not sent, mine out to
  /// them takes its one-time invite with it, a first contact waiting for
  /// their answer and their hello waiting for an accept go. [keys]: x keys
  /// known for them besides their row's and the one their words are bound
  /// to. read before their row goes
  Future<Set<String>> hellosKeysOf(
    String haloId, {
    Iterable<String> keys = const [],
  }) async {
    final row = await session.getContact(haloId);
    return {
      for (final x in [
        ...keys,
        (row?['xpub'] as String?) ?? '',
        if (!sessionQuiet && signalSession.ready)
          (await peerXPubOf(haloId)) ?? '',
      ])
        ?identityKeyHex(x.trim()),
    };
  }

  Future<void> dropHellos(Set<String> peers) async {
    if (peers.isEmpty || sessionQuiet || !signalSession.ready) return;
    try {
      final db = await live.open();
      for (final p in peers) {
        final out = await db.query(
          'hellos',
          columns: ['invite_id'],
          where: 'ident = ? AND way = ? AND peer = ?',
          whereArgs: [kMainIdent, kHelloOut, p],
        );
        for (final o in out) {
          final r = await inviteOf(db, kMainIdent, o['invite_id'] as String);
          if (r != null) {
            await spendOpenedInvite(InviteArrival(kMainIdent, r, ''));
          }
        }
        await db.delete(
          'hellos',
          where: 'ident = ? AND peer = ?',
          whereArgs: [kMainIdent, p],
        );
      }
    } catch (e) {
      dlog('hello: rows not let go (${e.runtimeType})');
    }
  }

  /// my v4 link (with the bundle) or, with [qr], its qr form; null before
  /// the main invite is made
  Future<String?> myV4Invite({bool qr = false}) async {
    final r = await currentMainInvite(await live.open(), kMainIdent);
    if (r == null) return null;
    final b = qr ? r.qr : r.link;
    return b == null ? null : inviteLink(b);
  }

  /// a v4 first contact to [peer] waits for its answer: every frame to them
  /// until then carries the pair's seed and my face signature for their
  /// invite. the frame as it goes
  Future<String> v4OpenerFields(String peer, String frame) async {
    if (!frame.startsWith(kEnvelopePrefix)) return frame;
    // rows that do not read add nothing: the far side refuses an opener
    // without its seed, so nothing goes on the wrong addresses
    final ({int ident, String key, String invite, Uint8List seed})? o;
    try {
      o = await _openHello(peer);
    } catch (e) {
      dlog('v4 opener: rows not read (${e.runtimeType})');
      return frame;
    }
    if (o == null) return frame;
    final j =
        jsonDecode(frame.substring(kEnvelopePrefix.length))
            as Map<String, dynamic>;
    j['pg'] = 4;
    j['as'] = _hexOf(o.seed);
    // the face signature only with the face: a frame with no words shows
    // none
    if (o.ident == kMainIdent && j['e'] != null) {
      final fs = engine.faceSign(
        _hexOf(faceText(signalSession.identity.public, _bytesOfHex(o.invite))),
      );
      if (fs.length != 128) throw const OtherIdentity('no face signature');
      j['fs'] = fs;
    }
    return '$kEnvelopePrefix${jsonEncode(j)}';
  }

  // whether a seal to [peer] that would be an opener waits for their
  // answer (SignalSession.holdOpener): a frame of this session went to
  // their one-time invite already, and they heard only that one (3c). a
  // frame that went a wrap's life ago may never have reached them: one
  // more goes, stamped here so the rest of a burst waits for it. a send of
  // it that fails takes the stamp back (sendFirstContactNoted), so the next
  // goes rather than waiting out another wrap's life. rows that do not
  // read say no: the frame goes, as before
  Future<bool> _onceOpenerWent(String peer) async {
    try {
      final db = await live.open();
      final c = await db.query(
        'contacts',
        columns: ['xpub', 'back_paired', 'ident'],
        where: 'halo_id = ?',
        whereArgs: [peer],
        limit: 1,
      );
      if (c.isEmpty || (c.first['back_paired'] as int? ?? 0) == 1) {
        return false;
      }
      final key = identityKeyHex(c.first['xpub'] as String?);
      if (key == null) return false;
      final ident = c.first['ident'] as int? ?? kMainIdent;
      final o = await db.query(
        'hellos',
        columns: ['went_at', 'fc'],
        where: 'ident = ? AND way = ? AND peer = ? AND once = ?',
        whereArgs: [ident, kHelloOpen, key, 1],
        limit: 1,
      );
      final went = o.isEmpty ? null : o.first['went_at'] as int?;
      if (went == null) return false;
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - went < kOnceHoldFor.inMilliseconds && went <= now) return true;
      await db.update(
        'hellos',
        {'went_at': now},
        where: 'ident = ? AND way = ? AND peer = ? AND once = ?',
        whereArgs: [ident, kHelloOpen, key, 1],
      );
      final fc = o.first['fc'] as String?;
      // the stamp is this seal's alone: handed to its own send by its cipher
      if (fc != null) _restampFor[peer] = (fc, now);
      dlog('v4 opener: one more to their one-time invite');
      return false;
    } catch (e) {
      dlog('v4 opener: rows not read (${e.runtimeType})');
      return false;
    }
  }

  // the seal the stale hold let through came out as [cipher], or nothing
  // came of it and its stamp goes now
  void _onceSealed(String peer, String? cipher) {
    final r = _restampFor.remove(peer);
    if (r == null) return;
    if (cipher == null) {
      unawaited(_onceNotWent(r.$1, r.$2));
      return;
    }
    // one parked and never sent is let go of in time
    if (_restampOf.length >= 64) _restampOf.remove(_restampOf.keys.first);
    _restampOf[cipher] = r;
  }

  // whether a v4 first contact to [peer] waits for its answer. rows that
  // do not read say no, as the opener's fields then go without its seed
  Future<bool> _v4OpenerWaits(String peer) async {
    try {
      return await _openHello(peer) != null;
    } catch (_) {
      return false;
    }
  }

  // the v4 first contact to [peer] that waits for its answer: my identity,
  // their key, their invite's id and the pair's seed. null with none, and
  // its row goes once they answered
  Future<({int ident, String key, String invite, Uint8List seed})?> _openHello(
    String peer,
  ) async {
    final db = await live.open();
    final c = await db.query(
      'contacts',
      columns: ['xpub', 'back_paired', 'ident'],
      where: 'halo_id = ?',
      whereArgs: [peer],
      limit: 1,
    );
    if (c.isEmpty) return null;
    final key = identityKeyHex(c.first['xpub'] as String?);
    if (key == null) return null;
    final ident = c.first['ident'] as int? ?? kMainIdent;
    final o = await db.query(
      'hellos',
      columns: ['invite_id'],
      where: 'ident = ? AND way = ? AND peer = ?',
      whereArgs: [ident, kHelloOpen, key],
      limit: 1,
    );
    if (o.isEmpty) return null;
    if ((c.first['back_paired'] as int? ?? 0) == 1) {
      await db.delete(
        'hellos',
        where: 'ident = ? AND way = ? AND peer = ?',
        whereArgs: [ident, kHelloOpen, key],
      );
      return null;
    }
    final p = await pairOf(db, ident, key);
    final seed = p.seed;
    if (p.conv != kConvSeeded || seed == null) return null;
    return (
      ident: ident,
      key: key,
      invite: o.first['invite_id'] as String,
      seed: seed,
    );
  }

  /// a hello to [owner], answering their invite [answers] (all zero: a v3
  /// link) at its first-contact key [fc]: kept until it
  /// went, and sent now when it can be
  Future<void> wantHello({
    required List<int> owner,
    required List<int> answers,
    required String fc,
  }) async {
    await live.oweHello(_hexOf(owner), _hexOf(answers), fc);
    unawaited(sendHellosOwed());
  }

  /// every hello owed sent, one pass at a time: at each start, after an
  /// add and, with [due], as the outbox drains, once in kHelloRetry. one
  /// that does not go is made again on the next pass
  Future<void> sendHellosOwed({int? nowMs, bool due = false}) {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (due && now - _helloPassAt < kHelloRetry.inMilliseconds) {
      return Future.value();
    }
    _helloPassAt = now;
    return _helloPass ??= _sendHellos(nowMs: nowMs).whenComplete(() {
      _helloPass = null;
    });
  }

  Future<void> _sendHellos({int? nowMs}) async {
    try {
      if (sessionQuiet || everydayHeld || !signalSession.ready) return;
      final db = await live.open();
      final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
      await db.delete(
        'hellos',
        where: 'way = ? AND at < ?',
        whereArgs: [kHelloWant, now - kHelloWantDays * 24 * 3600 * 1000],
      );
      // a v3 card's owner who has not answered is owed one again
      await _oweOldPeerHellos(db, now);
      final rows = await db.query(
        'hellos',
        where: 'ident = ? AND way = ?',
        whereArgs: [kMainIdent, kHelloWant],
      );
      for (final r in rows) {
        if (everydayHeld) return;
        if (!await _sendOneHello(db, r, nowMs: nowMs)) return;
      }
    } catch (e) {
      dlog('hello: not sent (${e.runtimeType})');
    }
  }

  // [r]'s hello made and sent: a fresh one-time invite of mine in a KHL1,
  // sealed with the hello seal key to the invite's first-contact address,
  // and that one-time invite listened on for their opener. one that did
  // not go takes its one-time invite with it. false stops the pass
  Future<bool> _sendOneHello(
    Database db,
    Map<String, Object?> r, {
    int? nowMs,
  }) async {
    final peer = r['peer'] as String;
    final answers = r['invite_id'] as String;
    final fc = r['fc'] as String? ?? '';
    Future<void> done() => db.delete(
      'hellos',
      where: 'ident = ? AND way = ? AND peer = ? AND invite_id = ?',
      whereArgs: [kMainIdent, kHelloWant, peer, answers],
    );
    // answered already: a session on their key needs no hello. one whose
    // row went or who is blocked since is owed none
    final c = await db.query(
      'contacts',
      columns: ['halo_id', 'blocked'],
      where: 'ikey = ?',
      whereArgs: [peer],
      limit: 1,
    );
    if (c.isEmpty ||
        (c.first['blocked'] as int? ?? 0) == 1 ||
        await _keyBlockedHere(peer.substring(2)) ||
        await hasSessionWith(c.first['halo_id'] as String)) {
      await done();
      return true;
    }
    final face = _mainInviteFace();
    if (face == null) {
      dlog('hello: no face yet, sent on a later pass');
      return false;
    }
    final (hello, once) = await makeHello(
      db,
      signalSession,
      answers: _bytesOfHex(answers),
      owner: _bytesOfHex(peer),
      fcPkOf: _fcPkOfKey,
      face: face,
      nowMs: nowMs,
    );
    final String wire;
    try {
      // a group member's roster invite takes one without the work
      wire = await _rosterHelloTo(db, answers)
          ? helloWireOf(hello, 0)
          : await helloWire(hello);
    } on ArgumentError {
      // too long to pad: never sent unpadded, and no later pass fits it
      dlog('hello: too long to pad, not sent');
      await spendOneTime(db, signalSession, once);
      await done();
      return true;
    }
    await db.insert('hellos', {
      'ident': kMainIdent,
      'way': kHelloOut,
      'peer': peer,
      'invite_id': once.id,
      'fc': fc,
      'at': nowMs ?? DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    final sk = (await fcKeysOf(db, kMainIdent))[once.id];
    if (sk != null) {
      await engine.subscribeFcKey(kMainIdent, once.id, _hexOf(sk));
    }
    final res = await engine.sendHello(kMainIdent, peer.substring(2), fc, wire);
    if (res == 'ok') {
      await done();
      return true;
    }
    dlog('hello: not sent ($res)');
    await spendOneTime(db, signalSession, once);
    await engine.unsubscribeFcKey(kMainIdent, once.id);
    await db.delete(
      'hellos',
      where: 'ident = ? AND way = ? AND invite_id = ?',
      whereArgs: [kMainIdent, kHelloOut, once.id],
    );
    // a failure of this row alone (its address cannot be sealed to) stays
    // owed and lets the rest go; only no relay stops the pass
    return helloFailsAlone(res);
  }

  /// a hello at invite [at] of mine (null: my v3 first-contact address),
  /// sealed with [sealPk], with [nonce] its proof of work: taken on the
  /// five rules of 3.3 and kept as a
  /// request until the person accepts it; dropped quietly otherwise, and a
  /// copy is taken once
  Future<void> _receiveHello(
    int ident,
    InviteRow? at,
    String sealPk,
    Uint8List bytes,
    int nonce,
    String h,
    void Function() arrived,
  ) async {
    // a roster invite takes hellos from the members of my groups alone,
    // who grind no proof of work for it. anywhere else the proof of
    // work comes first: one hash, before the shim reads anything
    final roster = at?.kind == kInviteRoster;
    if (!roster && !helloPowHolds(bytes, nonce)) {
      firstFails.note('pow');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    final db = await live.open();
    final hash = helloHash(bytes);
    final r = checkHello(
      signalSession.lib,
      bytes,
      at: at,
      mine: signalSession.identity.public,
      sealPk: sealPk,
      sealOf: (x) => engine.helloSealPk(ident, x),
      seen: await helloSeen(db, ident, hash),
    );
    final hl = r.hello;
    final fields = hl == null ? null : v4Parsed(hl.invite);
    var drop = hl == null || fields == null;
    final senderKey = hl == null ? '' : _hexOf(hl.invite.identity);
    if (!drop) {
      // crossed hellos: theirs is answered only when their key is the
      // smaller; mine then waits for their opener
      final out = await db.query(
        'hellos',
        where: 'ident = ? AND way IN (?, ?) AND peer = ?',
        whereArgs: [ident, kHelloOut, kHelloWant, senderKey],
        limit: 1,
      );
      drop =
          out.isNotEmpty &&
          !answerTheirs(signalSession.identity.public, hl.invite.identity);
    }
    if (drop) {
      if (r.fault != HelloFault.seen) firstFails.note('hello');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    // at a roster invite: a key no group of mine names as a member costs
    // one parse, and one taken in the last day is taken no more
    if (roster) {
      final fault = !await _rosterKeyIsMember(senderKey)
          ? 'roster'
          : await _rosterHelloAgain(db, senderKey)
          ? 'again'
          : null;
      if (fault != null) {
        firstFails.note(fault);
        await live.markSeenLong(h);
        arrived();
        return;
      }
    }
    await noteHelloSeen(db, ident, hash);
    final id = await _helloIdOf(hl!.invite.identity, fields!);
    if (id == null) {
      await live.markSeenLong(h);
      arrived();
      return;
    }
    // someone accepted here on this key whose hello was made before this
    // phone's restore: the hello seen went back with the file, and the
    // restore's own heal reaches them. a new person's is filed as ever
    final cut = await restoredAt();
    if (cut != null && hl.invite.issued < unixHours(cut)) {
      final was = await live.getContact(id);
      if (was != null &&
          (was['accepted'] as int? ?? 0) == 1 &&
          was['ikey'] == senderKey) {
        await live.markSeenLong(h);
        arrived();
        return;
      }
    }
    final group = roster ? await _rosterMemberOf(id, senderKey) : null;
    if (roster && group == null) {
      firstFails.note('roster');
      await live.markSeenLong(h);
      arrived();
      return;
    }
    if (roster) await _rosterHelloTaken(db, senderKey);
    // whether this hello makes a new request, read before its row makes
    // them one: one shown already rang, and one declined stays declined
    // (a hello sent again by their phone would bring it back on a timer)
    final was = await live.getContact(id);
    final newRequest =
        was == null ||
        ((was['accepted'] as int? ?? 0) == 0 &&
            (was['archived'] as int? ?? 0) == 0 &&
            !await live.askedBefore(id));
    await db.insert('hellos', {
      'ident': ident,
      'way': kHelloIn,
      'peer': senderKey,
      'invite_id': at?.id ?? '0' * 32,
      'hello': bytes,
      'at': DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    final have = await live.getContact(id);
    if (have == null) {
      await live.upsertContact(id, '', fields['xpub']!, accepted: 0);
    }
    await live.markSeen(h);
    // someone here already, on this key (a reinstall that kept it): no
    // request, their hello is answered as an accept would
    final known =
        have != null &&
        (have['accepted'] as int? ?? 0) == 1 &&
        (have['blocked'] as int? ?? 0) == 0 &&
        have['ikey'] == senderKey;
    if (known) {
      unawaited(afterAccept(id));
    } else if (group != null) {
      // a member of a group of mine: answered without a request, and they
      // stay a member, not a contact
      await _answerRosterHello(id, group, senderKey);
    } else if (newRequest) {
      await _ringHelloRequest(id);
    }
    await refreshContacts();
    notifyListeners();
    arrived();
  }

  // a new request from a hello rings as a stranger's first message does:
  // the requests channel, nothing of what they chose to say, the banner in
  // the app only with its switch on
  Future<void> _ringHelloRequest(String id) async {
    try {
      if (readingIn(id, live.container) || await live.isMuted(id)) return;
      final title = l10n.appNewRequest;
      // they wrote nothing yet: only that someone wants to reach them
      final body = l10n.home1PersonWantsTo(1);
      final shown = await _io.banner(
        BannerNote(chat: id, title: title, body: body),
        hidden: false,
        request: true,
      );
      await _io.notify(
        title: title,
        body: body,
        payload: id,
        on: live,
        silent: shown,
        request: true,
      );
    } catch (e) {
      dlog('hello: request not rung (${e.runtimeType})');
    }
  }

  // where a hello from [key] giving [fields] is filed, as a first contact
  // is (_openFirst): the words of their face, unless they are bound here to
  // another key, let go by "this isn't them" or the decoy's, then an id of
  // its own. null drops it: my own words, the developer's words or key, a
  // key blocked here or by a shut vault, someone blocked, and anyone a
  // vault keeps, shut or open, who is never filed on the everyday side
  Future<String?> _helloIdOf(List<int> key, Map<String, String> fields) async {
    final said = fields['id']!;
    if (devCardClaim(id: said, xPub: fields['xpub'])) {
      firstFails.note('claim');
      return null;
    }
    // this phone's own words only ever go out from here
    if (ownWords(said)) {
      firstFails.note('claim');
      return null;
    }
    if (await _keyBlockedHere(_keyHex(key))) {
      firstFails.note('hello');
      return null;
    }
    var id = said;
    final bound = await _boundIdentity(
      said,
      ss: signalSession,
      row: live.getContact,
    );
    if ((bound != null && !_eqBytes(bound, key)) ||
        (bound == null && await _tombedArriving(said)) ||
        _decoyWords(said)) {
      id = unboundIdOf(key);
      final held = await _boundIdentity(
        id,
        ss: signalSession,
        row: live.getContact,
      );
      if (held != null && !_eqBytes(held, key)) {
        firstFails.note('bound');
        return null;
      }
    }
    if (_routeOf(id, null) != RouteTo.everyday ||
        _removing.contains(id) ||
        await blockedAnywhere(id)) {
      firstFails.note('hello');
      return null;
    }
    return id;
  }

  @visibleForTesting
  Future<String?> helloIdOfForTest(List<int> key, Map<String, String> fields) =>
      _helloIdOf(key, fields);

  /// the person accepted [haloId]: a hello of theirs waiting here is
  /// answered, the session started from the one-time invite inside it and
  /// the first message sent to its first-contact address
  Future<void> answerHello(String haloId) async {
    final db = await live.open();
    final c = await db.query(
      'contacts',
      columns: ['ikey', 'ident'],
      where: 'halo_id = ?',
      whereArgs: [haloId],
      limit: 1,
    );
    final key = c.isEmpty ? null : c.first['ikey'] as String?;
    if (key == null) return;
    final ident = c.first['ident'] as int? ?? kMainIdent;
    final rows = await db.query(
      'hellos',
      where: 'ident = ? AND way = ? AND peer = ?',
      whereArgs: [ident, kHelloIn, key],
      limit: 1,
    );
    if (rows.isEmpty) return;
    final hl = signalSession.lib.parseHello(rows.first['hello'] as List<int>);
    await startFromInvite(haloId, hl.invite);
    // their words come once this answer reaches them
    noteAcceptWait(haloId);
    await rememberPeerFc(haloId, _hexOf(hl.invite.firstContact));
    // theirs answered: one of mine still owed to them goes nowhere
    await db.delete(
      'hellos',
      where: 'ident = ? AND way IN (?, ?) AND peer = ?',
      whereArgs: [ident, kHelloIn, kHelloWant, key],
    );
  }

  /// whether a hello from identity key [key] waits here for an accept
  Future<bool> helloWaitsFrom(List<int> key) async {
    if (sessionQuiet || !signalSession.ready) return false;
    try {
      final db = await live.open();
      return (await db.query(
        'hellos',
        columns: ['peer'],
        where: 'ident = ? AND way = ? AND peer = ?',
        whereArgs: [kMainIdent, kHelloIn, _hexOf(key)],
        limit: 1,
      )).isNotEmpty;
    } catch (e) {
      dlog('hello: rows not read (${e.runtimeType})');
      return false;
    }
  }

  /// a contact added from a v4 invite [inv]: the session from its bundle
  /// and the pair seeded afresh, so the first message goes to the invite's
  /// first-contact address sealed with the hello seal key and carries the
  /// seed (the caller keeps the address once the contact is written)
  // [id] answered me once: back-paired, asked first or wrote
  Future<void> _hintOffIfAnswered(String id) async {
    try {
      if (await live.isBackPaired(id) ||
          await live.theyAsked(id) ||
          await live.countMessagesFrom(id) > 0) {
        await live.setHintOff(id);
      }
    } catch (e) {
      dlog('hint: not set off (${e.runtimeType})');
    }
  }

  Future<void> startFromInvite(String id, LsInvite inv) async {
    final bundle = inv.block!.bundle;
    final key = _hexOf(inv.identity);
    final x = key.substring(2);
    final db = await live.open();
    final r = Random.secure();
    final seed = Uint8List.fromList(List.generate(32, (_) => r.nextInt(256)));
    // the session and its pair's seed in one transaction
    await signalSession.processBundle(
      id,
      bundle,
      also: (t) => seedPairIn(t, kMainIdent, key, seed),
    );
    // what says they answered goes with the reset below: my @name stays
    // off their frames for good first
    await _hintOffIfAnswered(id);
    // a pair made again: its frames carry the seed until they answer
    await db.update(
      'contacts',
      {'back_paired': 0},
      where: 'halo_id = ?',
      whereArgs: [id],
    );
    // one first contact waits for their answer: a session made again
    // replaces the one before, and its seed with it
    await db.delete(
      'hellos',
      where: 'ident = ? AND way = ? AND peer = ?',
      whereArgs: [kMainIdent, kHelloOpen, key],
    );
    await db.insert('hellos', {
      'ident': kMainIdent,
      'way': kHelloOpen,
      'peer': key,
      'invite_id': _hexOf(inv.id),
      'fc': _hexOf(inv.firstContact),
      'at': DateTime.now().millisecondsSinceEpoch,
      // a one-time invite hears only the first opener (3c)
      'once': inv.oneTime ? 1 : 0,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    dlog('pair: v4 invite, seeded pair');
    // the engine takes the seed with every call from now on
    final res = await engine.pairSeed(kMainIdent, x, _hexOf(seed));
    if (res != 'ok') dlog('pair: seed not taken ($res)');
  }
}

/// how long frames after an opener to a one-time invite wait for the answer
/// (3c): a wrap's life. one that went longer ago may have expired unread
const kOnceHoldFor = Duration(days: 15);

/// a first contact sent to [fc]; once a relay took it, an open hello row
/// whose one-time invite that address is says a frame went there: the next
/// waits for their answer (3c)
Future<String> sendFirstContactNoted(
  int ident,
  String xPub,
  String fc,
  String cipher,
) async {
  final r = await engine.sendFirstContact(ident, xPub, fc, cipher);
  // only this cipher's own stamp: another send to the same fc that ends
  // first never takes it
  final stamp = _restampOf.remove(cipher);
  if (r == 'ok') {
    await noteOnceWent(fc);
  } else if (stamp != null) {
    await _onceNotWent(stamp.$1, stamp.$2);
  }
  return r;
}

// the stamp a stale hold put on the one-time invite at an fc (fc, when),
// by the peer until its seal is done, then by that seal's cipher until its
// send says how it went
final _restampFor = <String, (String, int)>{};
final _restampOf = <String, (String, int)>{};

// that opener did not go: its stamp goes, and the next seal is not held.
// a stamp a later seal put there stays
Future<void> _onceNotWent(String fc, int stamp) async {
  try {
    final db = await live.open();
    await db.update(
      'hellos',
      {'went_at': null},
      where: 'way = ? AND fc = ? AND once = ? AND went_at = ?',
      whereArgs: [kHelloOpen, fc, 1, stamp],
    );
  } catch (e) {
    dlog('v4 opener: stamp not taken back (${e.runtimeType})');
  }
}

/// the open hello rows on the one-time invite at [fc], marked as reached
Future<void> noteOnceWent(String fc, {int? nowMs}) async {
  try {
    final db = await live.open();
    await db.update(
      'hellos',
      {'went_at': nowMs ?? DateTime.now().millisecondsSinceEpoch},
      where: 'way = ? AND fc = ? AND once = ? AND went_at IS NULL',
      whereArgs: [kHelloOpen, fc, 1],
    );
  } catch (e) {
    dlog('v4 opener: not marked (${e.runtimeType})');
  }
}

/// a hellos row: a v4 first contact I sent, waiting for its answer; a
/// hello of mine out, waiting for the opener to my one-time invite in it;
/// a hello in, waiting for the person's accept
const kHelloOpen = 'open';
const kHelloOut = 'out';
const kHelloIn = 'in';

/// a hellos row: a hello owed, made and sent once it can be
const kHelloWant = 'want';

/// how long a hello owed is tried before it is let go
const kHelloWantDays = 7;

// the one pass sending hellos owed, and when the last began
Future<void>? _helloPass;
var _helloPassAt = 0;

/// how often a running app keeps its invites
const kInviteUpkeep = Duration(hours: 1);

/// how often the outbox's drain tries the hellos owed again
const kHelloRetry = Duration(minutes: 5);

int _helloGrind(String seed) => grindPow(seed, powBits);

/// [hello] as it goes on the wire, with its proof of work: ground
/// off the ui's isolate. one too long to pad throws, before the grind if
/// it can
Future<String> helloWire(Uint8List hello) async {
  helloWireOf(hello, 0);
  return helloWireOf(hello, await compute(_helloGrind, helloPowSeed(hello)));
}

/// an engine answer to a hello that only that hello's own address earns
/// (a first-contact key that is not one), so the pass goes on past it
bool helloFailsAlone(String res) =>
    res.startsWith('error: bad ') || res.startsWith('error: wrap: ');
